
package com.canchago.controller;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.canchago.dto.ReservaDTO;
import com.canchago.model.Reserva;
import com.canchago.model.Sede;
import com.canchago.service.CanchaService;
import com.canchago.service.ReservaService;
import com.canchago.service.SedeService;
import com.canchago.service.AgendaCajaService;

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;

@Controller
public class ReservaController {

    private final ReservaService reservaService;
    private final CanchaService canchaService;
    private final SedeService sedeService;
    private final AgendaCajaService agenda;

    public ReservaController(
            ReservaService reservaService,
            CanchaService canchaService,
            SedeService sedeService, AgendaCajaService agenda) {

        this.reservaService = reservaService;
        this.canchaService = canchaService;
        this.sedeService = sedeService;
        this.agenda = agenda;
    }

    // ==========================================
    // MOSTRAR FORMULARIO DE RESERVAS
    // ==========================================

    @GetMapping("/reservas")
    public String mostrarFormularioReserva(
            @RequestParam(required = false) Long sedeId,
            @RequestParam(required = false) Long canchaId,
            Model model,
            HttpSession session) {

        var canchaSolicitada = canchaId == null ? null : canchaService.buscarPorId(canchaId).orElse(null);
        if (sedeId == null && canchaSolicitada != null && canchaSolicitada.getSede() != null) {
            sedeId = canchaSolicitada.getSede().getId();
        }
        // Cargar únicamente las sedes activas
        model.addAttribute(
                "sedes",
                sedeService.listarActivas()
        );

        // Inicialmente no se muestran canchas
        model.addAttribute("canchas", List.of());

        // Si el cliente seleccionó una sede
        if (sedeId != null) {

            try {
                Sede sede = sedeService.buscarPorId(sedeId);

                if (sede.getEstado() == Sede.EstadoSede.ACTIVA) {

                    model.addAttribute(
                            "sedeSeleccionada",
                            sede
                    );

                    model.addAttribute(
                            "canchas",
                            canchaService.listarDisponiblesPorSede(sedeId)
                    );

                } else {
                    model.addAttribute(
                            "error",
                            "La sede seleccionada no está activa."
                    );
                }

            } catch (RuntimeException e) {

                model.addAttribute(
                        "error",
                        "No se encontró la sede seleccionada."
                );
            }
        }

        var formulario = model.asMap().get("reservaDTO") instanceof ReservaDTO anterior ? anterior : new ReservaDTO();
        if (formulario.getCanchaId() == null && canchaSolicitada != null && canchaSolicitada.getSede() != null && sedeId != null
                && sedeId.equals(canchaSolicitada.getSede().getId())) formulario.setCanchaId(canchaSolicitada.getId());
        model.addAttribute("reservaDTO", formulario);

        model.addAttribute(
                "fechaMinima",
                LocalDate.now(com.canchago.service.CobroService.LIMA)
        );

        return "reservas";
    }

    // ==========================================
    // CONSULTAR HORARIOS RESERVADOS
    // ==========================================

    @GetMapping("/reservas/horarios")
    @ResponseBody
    public List<FranjaCliente> consultarHorarios(

            @RequestParam Long canchaId,

            @RequestParam
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE)
            LocalDate fecha, @RequestParam(required = false) Long editarId, HttpSession sesion) {
        if (editarId != null) reservaEditable(editarId, (Long) sesion.getAttribute("usuarioId"));
        var minimo = Reserva.ahora().plusHours(6).truncatedTo(java.time.temporal.ChronoUnit.MINUTES).plusMinutes(1);
        var formato = java.time.format.DateTimeFormatter.ofPattern("HH:mm");
        return agenda.consultar(fecha, canchaId, editarId).stream().flatMap(j -> j.getFranjas().stream())
                .map(f -> {
                    boolean libre = "Libre".equals(f.getEstado());
                    var inicio = fecha.atTime(f.getInicio());
                    var fin = fecha.atTime(f.getFin());
                    if (libre && !fin.isAfter(minimo)) return new FranjaCliente(f.getInicio().format(formato), f.getFin().format(formato), "Fuera de plazo web");
                    return new FranjaCliente(libre && inicio.isBefore(minimo) ? minimo.toLocalTime().format(formato) : f.getInicio().format(formato),
                            f.getFin().format(formato), f.getEstado());
                }).toList();
    }
    public record FranjaCliente(String inicio, String fin, String estado) {}

    // ==========================================
    // CREAR RESERVA
    // ==========================================

    @PostMapping("/reservas/crear")
    public String crearReserva(

            @Valid @ModelAttribute ReservaDTO reservaDTO,

            HttpSession session,

            RedirectAttributes redirectAttributes) {

        Long usuarioId =
                (Long) session.getAttribute("usuarioId");

        if (usuarioId == null) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    "Debes iniciar sesión para realizar una reserva."
            );

            return "redirect:/login";
        }

        try {

            var reserva = reservaService.crearReserva(
                    usuarioId,
                    reservaDTO
            );

            redirectAttributes.addFlashAttribute(
                    "success",
                    "Turno bloqueado temporalmente. Queda confirmado al registrar el adelanto."
            );

            return "redirect:/pago/" + reserva.getId();

        } catch (IllegalArgumentException | org.springframework.dao.ConcurrencyFailureException e) {
            redirectAttributes.addFlashAttribute("error", e instanceof org.springframework.dao.ConcurrencyFailureException
                    ? "El turno cambió mientras lo solicitabas. Consulta la disponibilidad e inténtalo de nuevo."
                    : e.getMessage());

            redirectAttributes.addFlashAttribute(
                    "reservaDTO",
                    reservaDTO
            );
            redirectAttributes.addAttribute("canchaId", reservaDTO.getCanchaId());

            return "redirect:/reservas";
        }
    }

    @GetMapping("/reservas/{id}/editar")
    public String editar(@PathVariable Long id, @RequestParam(required = false) Long sedeId, HttpSession sesion, Model modelo) {
        if (!(sesion.getAttribute("usuarioId") instanceof Long cliente)) return "redirect:/login";
        var reserva = reservaEditable(id, cliente);
        if (reserva.isConAbono() && reserva.getCancha().getSede() != null) sedeId = reserva.getCancha().getSede().getId();
        mostrarFormularioReserva(sedeId, reserva.getCancha().getId(), modelo, sesion);
        var formulario = (ReservaDTO) modelo.asMap().get("reservaDTO");
        if (formulario.getFechaReserva() == null) {
            formulario.setFechaReserva(reserva.getFechaReserva());
            formulario.setHoraInicio(reserva.getHoraInicio());
            formulario.setHoraFin(reserva.getHoraFin());
        }
        if (reserva.isConAbono()) {
            modelo.addAttribute("canchas", List.of(reserva.getCancha()));
            formulario.setCanchaId(reserva.getCancha().getId());
        }
        modelo.addAttribute("reservaEdicion", reserva);
        return "reservas";
    }

    @PostMapping("/reservas/{id}/editar")
    public String editar(@PathVariable Long id, @ModelAttribute ReservaDTO datos,
            HttpSession sesion, RedirectAttributes flash) {
        if (!(sesion.getAttribute("usuarioId") instanceof Long cliente)) return "redirect:/login";
        reservaEditable(id, cliente);
        try {
            reservaService.modificarDeCliente(id, cliente, datos);
            flash.addFlashAttribute("success", "Reserva reprogramada.");
            return "redirect:/mis-reservas";
        } catch (org.springframework.dao.ConcurrencyFailureException e) {
            flash.addFlashAttribute("error", "La disponibilidad cambió. Inténtalo de nuevo.");
        } catch (IllegalArgumentException e) {
            flash.addFlashAttribute("error", e.getMessage());
        }
        flash.addFlashAttribute("reservaDTO", datos);
        if (datos.getCanchaId() != null) canchaService.buscarPorId(datos.getCanchaId()).filter(c -> c.getSede() != null)
                .ifPresent(c -> flash.addAttribute("sedeId", c.getSede().getId()));
        return "redirect:/reservas/" + id + "/editar";
    }

    private Reserva reservaEditable(Long id, Long cliente) {
        return reservaService.buscarPorId(id).filter(r -> cliente != null && !r.isPresencial()
                && cliente.equals(r.getUsuario().getId()) && r.isCambiosCliente())
                .orElseThrow(() -> new org.springframework.web.server.ResponseStatusException(org.springframework.http.HttpStatus.NOT_FOUND));
    }

    // ==========================================
    // LISTAR MIS RESERVAS
    // ==========================================

    @GetMapping("/mis-reservas")
    public String listarMisReservas(
            HttpSession session,
            Model model) {

        Long usuarioId =
                (Long) session.getAttribute("usuarioId");

        if (usuarioId == null) {
            return "redirect:/login";
        }

        model.addAttribute(
                "reservas",
                reservaService.listarPorUsuario(usuarioId).stream().sorted(java.util.Comparator
                    .comparing(Reserva::getFechaReserva).thenComparing(Reserva::getHoraInicio).reversed()).toList()
        );

        return "mis-reservas";
    }

    // ==========================================
    // CANCELAR RESERVA
    // ==========================================

    @PostMapping("/reservas/cancelar/{id}")
    public String cancelarReserva(

            @PathVariable Long id,

            HttpSession session,

            RedirectAttributes redirectAttributes) {

        Long usuarioId =
                (Long) session.getAttribute("usuarioId");

        if (usuarioId == null) {
            return "redirect:/login";
        }

        try {

            reservaService.anularReservaDeUsuario(
                    id,
                    usuarioId
            );

            redirectAttributes.addFlashAttribute(
                    "success",
                    "Reserva anulada exitosamente."
            );

        } catch (RuntimeException e) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    e.getMessage()
            );
        }

        return "redirect:/mis-reservas";
    }

    // ==========================================
    // RESPUESTA DE DISPONIBILIDAD
    // ==========================================

}
