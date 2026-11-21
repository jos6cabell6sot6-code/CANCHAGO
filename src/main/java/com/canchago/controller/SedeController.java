
package com.canchago.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.canchago.model.Sede;
import com.canchago.service.SedeService;

@Controller
@RequestMapping("/admin/sedes")
public class SedeController {

    private final SedeService sedeService;

    public SedeController(SedeService sedeService) {
        this.sedeService = sedeService;
    }

    // Mostrar listado de sedes
    @GetMapping
    public String listarSedes(Model model) {
        model.addAttribute("sedes", sedeService.listarTodas());
        return "admin/sedes";
    }

    // Mostrar formulario para registrar una sede
    @GetMapping("/nueva")
    public String nuevaSede(Model model) {
        model.addAttribute("sede", new Sede());
        model.addAttribute("titulo", "Registrar nueva sede");
        return "admin/form-sede";
    }

    // Guardar una nueva sede
    @PostMapping("/guardar")
    public String guardarSede(
            @ModelAttribute("sede") Sede sede,
            RedirectAttributes redirectAttributes) {

        try {
            sedeService.guardarSede(sede);

            redirectAttributes.addFlashAttribute(
                    "mensaje", "La sede se registró correctamente");

            redirectAttributes.addFlashAttribute(
                    "tipoMensaje", "success");

            return "redirect:/admin/sedes";

        } catch (RuntimeException e) {

            redirectAttributes.addFlashAttribute(
                    "error", e.getMessage());

            return "redirect:/admin/sedes/nueva";
        }
    }

    // Mostrar formulario para editar una sede
    @GetMapping("/editar/{id}")
    public String editarSede(
            @PathVariable Long id,
            Model model,
            RedirectAttributes redirectAttributes) {

        try {
            Sede sede = sedeService.buscarPorId(id);

            model.addAttribute("sede", sede);
            model.addAttribute("titulo", "Editar sede");

            return "admin/form-sede";

        } catch (RuntimeException e) {

            redirectAttributes.addFlashAttribute(
                    "error", e.getMessage());

            return "redirect:/admin/sedes";
        }
    }

    // Actualizar una sede
    @PostMapping("/actualizar/{id}")
    public String actualizarSede(
            @PathVariable Long id,
            @ModelAttribute("sede") Sede sede,
            RedirectAttributes redirectAttributes) {

        try {
            sedeService.actualizarSede(id, sede);

            redirectAttributes.addFlashAttribute(
                    "mensaje", "La sede se actualizó correctamente");

            redirectAttributes.addFlashAttribute(
                    "tipoMensaje", "success");

            return "redirect:/admin/sedes";

        } catch (RuntimeException e) {

            redirectAttributes.addFlashAttribute(
                    "error", e.getMessage());

            return "redirect:/admin/sedes/editar/" + id;
        }
    }

    // Activar o desactivar una sede
    @PostMapping("/cambiar-estado/{id}")
    public String cambiarEstado(
            @PathVariable Long id,
            @RequestParam("estado") Sede.EstadoSede estado,
            RedirectAttributes redirectAttributes) {

        try {
            sedeService.cambiarEstado(id, estado);

            redirectAttributes.addFlashAttribute(
                    "mensaje", "El estado de la sede se actualizó correctamente");

            redirectAttributes.addFlashAttribute(
                    "tipoMensaje", "success");

        } catch (RuntimeException e) {

            redirectAttributes.addFlashAttribute(
                    "error", e.getMessage());
        }

        return "redirect:/admin/sedes";
    }

    // Eliminar una sede
    @PostMapping("/eliminar/{id}")
    public String eliminarSede(
            @PathVariable Long id,
            RedirectAttributes redirectAttributes) {

        try {
            sedeService.eliminarSede(id);

            redirectAttributes.addFlashAttribute(
                    "mensaje", "La sede se eliminó correctamente");

            redirectAttributes.addFlashAttribute(
                    "tipoMensaje", "success");

        } catch (RuntimeException e) {

            redirectAttributes.addFlashAttribute(
                    "error", e.getMessage());
        }

        return "redirect:/admin/sedes";
    }
}
