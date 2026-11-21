
package com.canchago.controller;

import com.canchago.model.Cancha;
import com.canchago.model.Sede;
import com.canchago.service.CanchaService;
import com.canchago.service.SedeService;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/admin/canchas")
public class CanchaController {

    private final CanchaService canchaService;
    private final SedeService sedeService;

    public CanchaController(
            CanchaService canchaService,
            SedeService sedeService) {

        this.canchaService = canchaService;
        this.sedeService = sedeService;
    }

    // ==========================================
    // LISTAR CANCHAS
    // ==========================================

    @GetMapping
    public String listarCanchas(Model model) {

        model.addAttribute(
                "canchas",
                canchaService.listarTodas()
        );

        return "admin/canchas";
    }

    // ==========================================
    // MOSTRAR FORMULARIO NUEVA CANCHA
    // ==========================================

    @GetMapping("/nueva")
    public String mostrarFormularioNuevaCancha(Model model) {

        model.addAttribute("cancha", new Cancha());

        model.addAttribute(
                "sedes",
                sedeService.listarActivas()
        );

        return "admin/form-cancha";
    }

    // ==========================================
    // GUARDAR CANCHA
    // ==========================================

    @PostMapping("/guardar")
    public String guardarCancha(

            @ModelAttribute Cancha cancha,

            @RequestParam Long sedeId,

            RedirectAttributes redirectAttributes) {

        try {

            System.out.println("=== INTENTANDO GUARDAR CANCHA ===");

            System.out.println("Nombre: " + cancha.getNombre());
            System.out.println("Tipo: " + cancha.getTipo());
            System.out.println("Precio: " + cancha.getPrecioHora());
            System.out.println("Sede ID: " + sedeId);

            // Buscar y validar la sede
            Sede sede = obtenerSedeActiva(sedeId);

            // Asociar cancha con sede
            cancha.setSede(sede);

            canchaService.guardarCancha(cancha);

            System.out.println("Cancha guardada exitosamente");

            redirectAttributes.addFlashAttribute(
                    "success",
                    "Cancha registrada exitosamente."
            );

        } catch (Exception e) {

            System.err.println(
                    "ERROR al guardar cancha: " + e.getMessage()
            );

            e.printStackTrace();

            redirectAttributes.addFlashAttribute(
                    "error",
                    "Error al guardar la cancha: " + e.getMessage()
            );
        }

        return "redirect:/admin/canchas";
    }

    // ==========================================
    // MOSTRAR FORMULARIO EDITAR CANCHA
    // ==========================================

    @GetMapping("/editar/{id}")
    public String mostrarFormularioEditarCancha(

            @PathVariable Long id,

            Model model) {

        Cancha cancha = canchaService.buscarPorId(id)
                .orElseThrow(() ->
                        new RuntimeException("Cancha no encontrada"));

        model.addAttribute("cancha", cancha);

        model.addAttribute(
                "sedes",
                sedeService.listarActivas()
        );

        return "admin/form-cancha";
    }

    // ==========================================
    // ACTUALIZAR CANCHA
    // ==========================================

    @PostMapping("/actualizar")
    public String actualizarCancha(

            @ModelAttribute Cancha cancha,

            @RequestParam Long sedeId,

            RedirectAttributes redirectAttributes) {

        Long id = cancha.getId();

        try {

            // Comprobar que exista la cancha
            if (id == null) {
                throw new RuntimeException(
                        "No se recibió el ID de la cancha."
                );
            }

            // Buscar y validar la sede
            Sede sede = obtenerSedeActiva(sedeId);

            // Asociar la nueva sede
            cancha.setSede(sede);

            canchaService.actualizarCancha(id, cancha);

            redirectAttributes.addFlashAttribute(
                    "success",
                    "Cancha actualizada exitosamente."
            );

        } catch (Exception e) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    "Error al actualizar la cancha: " + e.getMessage()
            );
        }

        return "redirect:/admin/canchas";
    }

    // ==========================================
    // ELIMINAR CANCHA
    // ==========================================

    @GetMapping("/eliminar/{id}")
    public String eliminarCancha(

            @PathVariable Long id,

            RedirectAttributes redirectAttributes) {

        try {

            canchaService.eliminarCancha(id);

            redirectAttributes.addFlashAttribute(
                    "success",
                    "Cancha eliminada exitosamente."
            );

        } catch (Exception e) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    "Error al eliminar la cancha: " + e.getMessage()
            );
        }

        return "redirect:/admin/canchas";
    }

    // ==========================================
    // VALIDAR Y OBTENER SEDE ACTIVA
    // ==========================================

    private Sede obtenerSedeActiva(Long sedeId) {

        if (sedeId == null) {
            throw new RuntimeException(
                    "Debes seleccionar una sede."
            );
        }

        Sede sede = sedeService.buscarPorId(sedeId);

        if (sede.getEstado() != Sede.EstadoSede.ACTIVA) {
            throw new RuntimeException(
                    "No puedes asignar una cancha a una sede inactiva."
            );
        }

        return sede;
    }
}
