package com.canchago.controller;

import com.canchago.dto.ReservaDTO;
import com.canchago.model.Usuario;
import com.canchago.model.Reserva;
import com.canchago.service.*;
import jakarta.servlet.http.HttpSession;
import org.springframework.dao.ConcurrencyFailureException;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.method.annotation.MethodArgumentTypeMismatchException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDate;
import java.time.LocalTime;

@Controller
@RequestMapping("/admin/agenda")
public class AgendaCajaController {
    private final AgendaCajaService agenda;
    private final ReservaService reservas;
    private final CanchaService canchas;
    private final UsuarioService usuarios;

    public AgendaCajaController(AgendaCajaService agenda, ReservaService reservas, CanchaService canchas, UsuarioService usuarios) {
        this.agenda = agenda; this.reservas = reservas; this.canchas = canchas; this.usuarios = usuarios;
    }

    @GetMapping
    public String mostrar(@RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fecha,
                          @RequestParam(required = false) Long canchaId,
                          @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.TIME) LocalTime inicio,
                          @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.TIME) LocalTime fin,
                          Model modelo, HttpSession sesion) {
        var operador = operador(sesion);
        if (operador == null) return "redirect:/login";
        boolean esCaja = operador.getRol() == Usuario.RolUsuario.CAJERO;
        var visibles = canchas.listarTodas().stream().filter(c -> operador.puedeOperarCancha(c.getId())).toList();
        if (esCaja) canchaId = visibles.isEmpty() ? null : visibles.get(0).getId();
        LocalDate dia = fecha == null ? LocalDate.now(CobroService.LIMA) : fecha;
        modelo.addAttribute("fecha", dia.toString());
        modelo.addAttribute("inicioSugerido", inicio);
        modelo.addAttribute("finSugerido", fin);
        modelo.addAttribute("canchaId", canchaId);
        modelo.addAttribute("canchas", visibles);
        modelo.addAttribute("esCaja", esCaja);
        modelo.addAttribute("sinAsignacion", esCaja && visibles.isEmpty());
        modelo.addAttribute("jornadas", visibles.isEmpty() ? java.util.List.of() : agenda.consultar(dia, canchaId));
        return "admin/agenda-caja";
    }

    @PostMapping("/reservar")
    public String reservar(@RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fecha,
                           @RequestParam Long canchaId,
                           @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.TIME) LocalTime inicio,
                           @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.TIME) LocalTime fin,
                           @RequestParam String nombre, @RequestParam String telefono,
                           HttpSession sesion, RedirectAttributes flash) {
        Long operador = (Long) sesion.getAttribute("usuarioId");
        if (operador == null) return "redirect:/login";
        flash.addAttribute("fecha", fecha.toString());
        flash.addAttribute("canchaId", canchaId);
        try {
            ReservaDTO datos = new ReservaDTO();
            datos.setFechaReserva(fecha);
            datos.setCanchaId(canchaId);
            datos.setHoraInicio(inicio);
            datos.setHoraFin(fin);
            var r = reservas.crearReservaPresencial(operador, datos, nombre, telefono);
            flash.addFlashAttribute("mensajeAgenda", "Reserva presencial #" + r.getId() + " registrada. Quedó pendiente de cobro.");
        } catch (ConcurrencyFailureException e) {
            flash.addFlashAttribute("errorAgenda", "No se pudo separar el horario. Revisa la disponibilidad y vuelve a intentar.");
        } catch (IllegalArgumentException | IllegalStateException e) {
            flash.addFlashAttribute("errorAgenda", e.getMessage());
        }
        return "redirect:/admin/agenda";
    }

    @ExceptionHandler({MethodArgumentTypeMismatchException.class, org.springframework.web.bind.MissingServletRequestParameterException.class})
    public String parametrosInvalidos(RedirectAttributes flash) {
        flash.addFlashAttribute("errorAgenda", "Selecciona una fecha y un horario válidos para continuar.");
        return "redirect:/admin/agenda";
    }

    @GetMapping("/reservas/{id}/editar")
    public String editar(@PathVariable Long id, Model modelo, RedirectAttributes flash, HttpSession sesion) {
        var operador = operador(sesion);
        if (operador == null) return "redirect:/login";
        var r = reservas.buscarPorId(id).orElse(null);
        if (r == null || !operador.puedeOperarCancha(r.getCancha().getId()) || !r.isGestionableEnAgenda()) {
            flash.addFlashAttribute("errorAgenda", "La reserva no está disponible para edición en tu agenda.");
            return "redirect:/admin/agenda";
        }
        modelo.addAttribute("reserva", r);
        modelo.addAttribute("canchas", canchas.listarTodas().stream()
                .filter(c -> operador.puedeOperarCancha(c.getId())).toList());
        return "admin/editar-reserva-agenda";
    }

    @PostMapping("/reservas/{id}/editar")
    public String actualizar(@PathVariable Long id,
                             @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fecha,
                             @RequestParam Long canchaId,
                             @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.TIME) LocalTime inicio,
                             @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.TIME) LocalTime fin,
                             @RequestParam(required = false) String nombre, @RequestParam(required = false) String telefono,
                             HttpSession sesion, RedirectAttributes flash) {
        if (!(sesion.getAttribute("usuarioId") instanceof Long operador)) return "redirect:/login";
        try {
            ReservaDTO datos = new ReservaDTO();
            datos.setFechaReserva(fecha);
            datos.setCanchaId(canchaId);
            datos.setHoraInicio(inicio);
            datos.setHoraFin(fin);
            var reserva = reservas.modificarEnAgenda(id, operador, datos, nombre, telefono);
            flash.addAttribute("fecha", reserva.getFechaReserva().toString());
            flash.addAttribute("canchaId", reserva.getCancha().getId());
            flash.addFlashAttribute("mensajeAgenda", "Reserva #" + id + " actualizada.");
            return "redirect:/admin/agenda";
        } catch (ConcurrencyFailureException e) {
            flash.addFlashAttribute("errorAgenda", "La agenda cambió mientras guardabas. Revisa el horario e inténtalo nuevamente.");
        } catch (IllegalArgumentException e) {
            flash.addFlashAttribute("errorAgenda", e.getMessage());
        }
        return "redirect:/admin/agenda/reservas/" + id + "/editar";
    }

    @PostMapping("/reservas/{id}/anular")
    public String anular(@PathVariable Long id,
                         @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fecha,
                         @RequestParam(required = false) Long canchaId,
                         @RequestParam(required = false) String motivo,
                         @RequestParam(defaultValue = "false") boolean listado,
                         HttpSession sesion, RedirectAttributes flash) {
        if (!(sesion.getAttribute("usuarioId") instanceof Long operador)) return "redirect:/login";
        flash.addAttribute("fecha", fecha.toString());
        if (canchaId != null) flash.addAttribute("canchaId", canchaId);
        try {
            reservas.anularEnAgenda(id, operador, motivo);
            flash.addFlashAttribute("mensajeAgenda", "Reserva #" + id + " anulada. El horario quedó liberado.");
        } catch (ConcurrencyFailureException e) {
            flash.addFlashAttribute("errorAgenda", "La reserva cambió mientras intentabas anularla. Consulta su estado antes de reintentar.");
        } catch (IllegalArgumentException e) {
            flash.addFlashAttribute("errorAgenda", e.getMessage());
        }
        return listado ? "redirect:/admin/reservas" : "redirect:/admin/agenda";
    }

    @PostMapping("/reservas/{id}/asistencia")
    public String asistencia(@PathVariable Long id, @RequestParam Reserva.Asistencia asistencia,
                             @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fecha,
                             HttpSession sesion, RedirectAttributes flash) {
        if (!(sesion.getAttribute("usuarioId") instanceof Long operador)) return "redirect:/login";
        try {
            reservas.marcarAsistencia(id, operador, asistencia);
            flash.addFlashAttribute("mensajeAgenda", "Asistencia registrada.");
        } catch (IllegalArgumentException e) {
            flash.addFlashAttribute("errorAgenda", e.getMessage());
        }
        flash.addAttribute("fecha", fecha.toString());
        return "redirect:/admin/reservas";
    }

    @GetMapping("/canchas")
    public String estadoCanchas(Model modelo, HttpSession sesion) {
        var operador = operador(sesion);
        if (operador == null) return "redirect:/login";
        var ahora = Reserva.ahora();
        var dia = ahora.toLocalDate();
        var tarjetas = agenda.consultar(dia, null).stream().filter(j -> operador.puedeOperarCancha(j.getCancha().getId())).map(j -> {
            var hora = ahora.toLocalTime();
            var actual = j.getFranjas().stream().filter(f -> !hora.isBefore(f.getInicio()) && hora.isBefore(f.getFin())).findFirst();
            var libre = j.getFranjas().stream().filter(f -> "Libre".equals(f.getEstado()) && f.getFin().isAfter(hora)).findFirst();
            return new Tarjeta(j.getCancha(), actual.map(AgendaCajaService.Franja::getEstado).orElse("Fuera de horario"), libre.orElse(null));
        }).toList();
        modelo.addAttribute("tarjetas", tarjetas);
        modelo.addAttribute("fecha", dia.toString());
        return "admin/estado-canchas";
    }

    public record Tarjeta(com.canchago.model.Cancha cancha, String estado, AgendaCajaService.Franja siguiente) {
        public com.canchago.model.Cancha getCancha() { return cancha; }
        public String getEstado() { return estado; }
        public AgendaCajaService.Franja getSiguiente() { return siguiente; }
    }

    private Usuario operador(HttpSession sesion) {
        if (!(sesion.getAttribute("usuarioId") instanceof Long id)) return null;
        return usuarios.buscarPorId(id).filter(u -> Boolean.TRUE.equals(u.getActivo())
                && (u.getRol() == Usuario.RolUsuario.ADMIN || u.getRol() == Usuario.RolUsuario.CAJERO)).orElse(null);
    }
}
