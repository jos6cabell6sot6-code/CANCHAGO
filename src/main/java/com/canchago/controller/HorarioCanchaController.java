
package com.canchago.controller;

import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.canchago.model.Cancha;
import com.canchago.service.CanchaService;
import com.canchago.service.HorarioCanchaService;

@Controller
@RequestMapping("/admin/horarios")
public class HorarioCanchaController {

    private final HorarioCanchaService horarioService;
    private final CanchaService canchaService;

    public HorarioCanchaController(
            HorarioCanchaService horarioService,
            CanchaService canchaService) {

        this.horarioService = horarioService;
        this.canchaService = canchaService;
    }

    // ==========================================
    // MOSTRAR ADMINISTRACIÓN DE HORARIOS
    // ==========================================

    @GetMapping
    public String listarHorarios(
            @RequestParam(required = false) Long canchaId,
            Model model) {

        List<Cancha> canchas = canchaService.listarTodas();

        model.addAttribute("canchas", canchas);

        if (canchaId != null) {
            model.addAttribute(
                    "horarios",
                    horarioService.listarPorCancha(canchaId)
            );

            model.addAttribute("canchaSeleccionada", canchaId);

        } else {
            model.addAttribute(
                    "horarios",
                    horarioService.listarTodos()
            );
        }

        model.addAttribute("fechaMinima", LocalDate.now());

        return "admin/horarios";
    }

    // ==========================================
    // REGISTRAR HORARIO REGULAR
    // ==========================================

    @PostMapping("/guardar")
    public String guardarHorario(
            @RequestParam Long canchaId,
            @RequestParam DayOfWeek diaSemana,
            @RequestParam
            @DateTimeFormat(iso = DateTimeFormat.ISO.TIME)
            LocalTime horaInicio,
            @RequestParam
            @DateTimeFormat(iso = DateTimeFormat.ISO.TIME)
            LocalTime horaFin,
            RedirectAttributes redirectAttributes) {

        try {

            horarioService.registrarHorarioRegular(
                    canchaId,
                    diaSemana,
                    horaInicio,
                    horaFin
            );

            redirectAttributes.addFlashAttribute(
                    "success",
                    "Horario registrado correctamente."
            );

        } catch (Exception e) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    e.getMessage()
            );
        }

        return "redirect:/admin/horarios?canchaId=" + canchaId;
    }

    // ==========================================
    // REGISTRAR BLOQUEO DE HORARIO
    // ==========================================

    @PostMapping("/bloquear")
    public String bloquearHorario(
            @RequestParam Long canchaId,
            @RequestParam
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE)
            LocalDate fecha,
            @RequestParam
            @DateTimeFormat(iso = DateTimeFormat.ISO.TIME)
            LocalTime horaInicio,
            @RequestParam
            @DateTimeFormat(iso = DateTimeFormat.ISO.TIME)
            LocalTime horaFin,
            RedirectAttributes redirectAttributes) {

        try {

            horarioService.registrarBloqueo(
                    canchaId,
                    fecha,
                    horaInicio,
                    horaFin
            );

            redirectAttributes.addFlashAttribute(
                    "success",
                    "Horario bloqueado correctamente."
            );

        } catch (Exception e) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    e.getMessage()
            );
        }

        return "redirect:/admin/horarios?canchaId=" + canchaId;
    }

    // ==========================================
    // HABILITAR O DESHABILITAR HORARIO
    // ==========================================

    @PostMapping("/estado/{id}")
    public String cambiarEstado(
            @PathVariable Long id,
            @RequestParam boolean activo,
            RedirectAttributes redirectAttributes) {

        Long canchaId = null;

        try {

            canchaId = horarioService.buscarPorId(id)
                    .getCancha()
                    .getId();

            horarioService.cambiarEstado(id, activo);

            redirectAttributes.addFlashAttribute(
                    "success",
                    activo
                            ? "Horario habilitado correctamente."
                            : "Horario deshabilitado correctamente."
            );

        } catch (Exception e) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    e.getMessage()
            );
        }

        if (canchaId != null) {
            return "redirect:/admin/horarios?canchaId=" + canchaId;
        }

        return "redirect:/admin/horarios";
    }

    // ==========================================
    // ELIMINAR HORARIO
    // ==========================================

    @PostMapping("/eliminar/{id}")
    public String eliminarHorario(
            @PathVariable Long id,
            RedirectAttributes redirectAttributes) {

        Long canchaId = null;

        try {

            canchaId = horarioService.buscarPorId(id)
                    .getCancha()
                    .getId();

            horarioService.eliminarHorario(id);

            redirectAttributes.addFlashAttribute(
                    "success",
                    "Horario eliminado correctamente."
            );

        } catch (Exception e) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    e.getMessage()
            );
        }

        if (canchaId != null) {
            return "redirect:/admin/horarios?canchaId=" + canchaId;
        }

        return "redirect:/admin/horarios";
    }
}
