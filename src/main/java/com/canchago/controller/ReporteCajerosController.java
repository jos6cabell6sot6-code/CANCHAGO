package com.canchago.controller;

import com.canchago.service.CobroService;
import com.canchago.service.ReporteCajerosService;
import com.canchago.service.CierreCajaService;
import com.canchago.model.Usuario;
import jakarta.servlet.http.HttpSession;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.method.annotation.MethodArgumentTypeMismatchException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDate;

@Controller
@RequestMapping("/admin")
public class ReporteCajerosController {
    private final ReporteCajerosService reportes;
    private final CierreCajaService cierres;

    public ReporteCajerosController(ReporteCajerosService reportes, CierreCajaService cierres) {
        this.reportes = reportes; this.cierres = cierres;
    }

    @GetMapping("/mi-turno")
    public String miTurno(@RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fecha,
                          HttpSession sesion, Model modelo) {
        if (!(sesion.getAttribute("usuarioId") instanceof Long operadorId)) return "redirect:/login";
        var dia = resolverFecha(fecha);
        modelo.addAttribute("fecha", dia.toString());
        modelo.addAttribute("totales", reportes.reportar(dia).de(operadorId));
        return "admin/mi-turno";
    }

    @GetMapping("/cajeros")
    public String cajeros(@RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fecha,
                          @RequestParam(required = false) Long cancha, Model modelo) {
        var dia = resolverFecha(fecha);
        var reporte = reportes.reportar(dia);
        modelo.addAttribute("fecha", dia.toString());
        modelo.addAttribute("canchaFiltro", cancha);
        modelo.addAttribute("canchas", reportes.listarCanchas());
        modelo.addAttribute("filas", reportes.listarCajeros().stream()
                .filter(u -> cancha == null || (cancha == 0 ? u.getCanchaAsignada() == null :
                        u.getCanchaAsignada() != null && cancha.equals(u.getCanchaAsignada().getId())))
                .map(u -> new Fila(u, reporte.de(u.getId()))).sorted(java.util.Comparator
                        .comparing(Fila::getCanchaNombre)
                        .thenComparing(Fila::getCanchaId, java.util.Comparator.nullsLast(java.util.Comparator.naturalOrder()))
                        .thenComparing(Fila::getNombre)).toList());
        modelo.addAttribute("sinOperador", reporte.getSinOperador());
        return "admin/reporte-cajeros";
    }

    @PostMapping("/cajeros/{id}/cancha")
    public String asignar(@PathVariable Long id, @RequestParam(required = false) Long canchaId,
                        @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fecha,
                        RedirectAttributes flash) {
        try {
            reportes.asignar(id, canchaId);
            flash.addFlashAttribute("avisoFecha", "Asignación actualizada.");
        } catch (IllegalArgumentException e) {
            flash.addFlashAttribute("avisoFecha", e.getMessage());
        }
        flash.addAttribute("fecha", fecha.toString());
        return "redirect:/admin/cajeros";
    }

    @GetMapping("/cajeros/{id}/cierre")
    public String verCierre(@PathVariable Long id,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fecha,
            Model modelo) {
        var dia = resolverFecha(fecha);
        var cajero = reportes.listarCajeros().stream().filter(u -> id.equals(u.getId())).findFirst()
                .orElseThrow(() -> new org.springframework.web.server.ResponseStatusException(org.springframework.http.HttpStatus.NOT_FOUND));
        modelo.addAttribute("cajero", cajero.getNombreCompleto());
        modelo.addAttribute("supervision", true);
        modelo.addAttribute("fecha", dia.toString());
        modelo.addAttribute("resumen", cierres.resumen(id, dia));
        return "admin/cierre-caja";
    }

    @ExceptionHandler(MethodArgumentTypeMismatchException.class)
    public String fechaInvalida(jakarta.servlet.http.HttpServletRequest request, RedirectAttributes flash) {
        flash.addFlashAttribute("avisoFecha", "No se pudo interpretar la fecha. Selecciónala en el calendario.");
        return "redirect:" + (request.getServletPath().startsWith("/admin/cajeros") ? "/admin/cajeros" : "/admin/mi-turno");
    }

    private static LocalDate resolverFecha(LocalDate fecha) {
        return fecha == null ? LocalDate.now(CobroService.LIMA) : fecha;
    }

    public record Fila(Usuario usuario, ReporteCajerosService.Totales totales) {
        public Long getId() { return usuario.getId(); }
        public Long getCanchaId() { return usuario.getCanchaAsignada() == null ? null : usuario.getCanchaAsignada().getId(); }
        public String getCanchaNombre() { return usuario.getCanchaAsignada() == null ? "Sin asignar" : usuario.getCanchaAsignada().getNombre(); }
        public String getNombre() { return usuario.getNombreCompleto(); }
        public ReporteCajerosService.Totales getTotales() { return totales; }
    }
}
