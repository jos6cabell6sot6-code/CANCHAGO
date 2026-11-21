
package com.canchago.controller;

import java.time.LocalDate;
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

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;

@Controller
public class ReservaController {

    private final ReservaService reservaService;
    private final CanchaService canchaService;
    private final SedeService sedeService;

    public ReservaController(
            ReservaService reservaService,
            CanchaService canchaService,
            SedeService sedeService) {

        this.reservaService = reservaService;
        this.canchaService = canchaService;
        this.sedeService = sedeService;
    }

    // ==========================================
    // MOSTRAR FORMULARIO DE RESERVAS
    // ==========================================

    @GetMapping("/reservas")
    public String mostrarFormularioReserva(
            @RequestParam(required = false) Long sedeId,
            Model model,
            HttpSession session) {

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

        model.addAttribute(
                "reservaDTO",
                new ReservaDTO()
        );

        model.addAttribute(
                "fechaMinima",
                LocalDate.now()
        );

        return "reservas";
    }

    // ==========================================
    // CONSULTAR HORARIOS RESERVADOS
    // ==========================================

    @GetMapping("/reservas/horarios")
    @ResponseBody
    public List<HorarioReservado> consultarHorarios(

            @RequestParam Long canchaId,

            @RequestParam
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE)
            LocalDate fecha) {

        return reservaService
                .listarPorCanchaYFecha(canchaId, fecha)
                .stream()
                .filter(r ->
                        r.getEstado() != Reserva.EstadoReserva.ANULADA
                )
                .map(r -> new HorarioReservado(
                        r.getHoraInicio().toString(),
                        r.getHoraFin().toString()
                ))
                .toList();
    }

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

            reservaService.crearReserva(
                    usuarioId,
                    reservaDTO
            );

            redirectAttributes.addFlashAttribute(
                    "success",
                    "¡Reserva creada exitosamente!"
            );

            return "redirect:/mis-reservas";

        } catch (RuntimeException e) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    e.getMessage()
            );

            redirectAttributes.addFlashAttribute(
                    "reservaDTO",
                    reservaDTO
            );

            return "redirect:/reservas";
        }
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
                reservaService.listarPorUsuario(usuarioId)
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

    public record HorarioReservado(
            String horaInicio,
            String horaFin
    ) {}

}
