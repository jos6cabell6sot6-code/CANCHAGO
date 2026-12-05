package com.canchago.controller;

import com.canchago.model.MetodoCaja;
import com.canchago.service.*;
import jakarta.servlet.http.HttpSession;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.method.annotation.MethodArgumentTypeMismatchException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.Map;

@Controller
@RequestMapping("/admin/cierre-caja")
public class CierreCajaController {
    private final CierreCajaService cierres;
    public CierreCajaController(CierreCajaService cierres) { this.cierres = cierres; }

    @GetMapping
    public String mostrar(@RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fecha,
                          HttpSession sesion, Model modelo) {
        if (!(sesion.getAttribute("usuarioId") instanceof Long operador)) return "redirect:/login";
        var hoy = LocalDate.now(CobroService.LIMA);
        var dia = fecha == null ? hoy : fecha;
        modelo.addAttribute("fecha", dia.toString());
        modelo.addAttribute("fechaFutura", dia.isAfter(hoy));
        modelo.addAttribute("resumen", cierres.resumen(operador, dia));
        return "admin/cierre-caja";
    }

    @PostMapping("/guardar")
    public String guardar(@RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fecha,
                          @RequestParam BigDecimal EFECTIVO, @RequestParam BigDecimal YAPE_PLIN,
                          @RequestParam BigDecimal TRANSFERENCIA, @RequestParam BigDecimal TARJETA,
                          HttpSession sesion, RedirectAttributes flash) {
        if (!(sesion.getAttribute("usuarioId") instanceof Long operador)) return "redirect:/login";
        flash.addAttribute("fecha", fecha.toString());
        try {
            cierres.guardar(operador, fecha, Map.of(MetodoCaja.EFECTIVO, EFECTIVO, MetodoCaja.YAPE_PLIN, YAPE_PLIN,
                    MetodoCaja.TRANSFERENCIA, TRANSFERENCIA, MetodoCaja.TARJETA, TARJETA));
            flash.addFlashAttribute("avisoCierre", "Cierre de caja guardado.");
        } catch (IllegalArgumentException e) {
            flash.addFlashAttribute("errorCierre", e.getMessage());
        } catch (DataIntegrityViolationException e) {
            flash.addFlashAttribute("errorCierre", "No se pudo guardar. Verifica si ya se registró un cierre para esa fecha.");
        }
        return "redirect:/admin/cierre-caja";
    }

    @ExceptionHandler({MethodArgumentTypeMismatchException.class, org.springframework.web.bind.MissingServletRequestParameterException.class})
    public String parametrosInvalidos(RedirectAttributes flash) {
        flash.addFlashAttribute("errorCierre", "Confirma la fecha y completa los cuatro importes.");
        return "redirect:/admin/cierre-caja";
    }
}
