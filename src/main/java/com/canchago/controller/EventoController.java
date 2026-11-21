package com.canchago.controller;

import com.canchago.model.Evento;
import com.canchago.service.EventoService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;

@Controller
@RequestMapping("/admin/eventos")
public class EventoController {

    private final EventoService eventoService;

    public EventoController(EventoService eventoService) {
        this.eventoService = eventoService;
    }

    @GetMapping
    public String listarEventos(Model model) {
        model.addAttribute("eventos", eventoService.listarTodos());
        return "admin/eventos";
    }

    @GetMapping("/nuevo")
    public String mostrarFormularioNuevoEvento(Model model) {
        model.addAttribute("evento", new Evento());
        return "admin/form-evento";
    }

    @PostMapping("/guardar")
    public String guardarEvento(@RequestParam("titulo") String titulo,
            @RequestParam("descripcion") String descripcion,
            @RequestParam("fechaEvento") String fechaEventoStr,
            @RequestParam("horaInicio") String horaInicioStr,
            @RequestParam("horaFin") String horaFinStr,
            @RequestParam("ubicacion") String ubicacion,
            @RequestParam("capacidad") Integer capacidad,
            @RequestParam(value = "imagenUrl", required = false) String imagenUrl,
            @RequestParam("estado") String estado,
            RedirectAttributes redirectAttributes) {
        try {
            System.out.println("=== RECIBIENDO DATOS DEL EVENTO ===");
            System.out.println("Título: " + titulo);
            System.out.println("Fecha: " + fechaEventoStr);
            System.out.println("Hora Inicio: " + horaInicioStr);
            System.out.println("Hora Fin: " + horaFinStr);

            Evento evento = new Evento();
            evento.setTitulo(titulo);
            evento.setDescripcion(descripcion);
            evento.setFechaEvento(LocalDate.parse(fechaEventoStr));
            evento.setHoraInicio(LocalTime.parse(horaInicioStr));
            evento.setHoraFin(LocalTime.parse(horaFinStr));
            evento.setUbicacion(ubicacion);
            evento.setCapacidad(capacidad);
            evento.setImagenUrl(imagenUrl);
            evento.setEstado(Evento.EstadoEvento.valueOf(estado));

            Evento guardado = eventoService.guardarEvento(evento);
            System.out.println("✅ Evento guardado con ID: " + guardado.getId());

            redirectAttributes.addFlashAttribute("success", "Evento guardado exitosamente");

        } catch (Exception e) {
            System.err.println("❌ ERROR: " + e.getMessage());
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("error", "Error al guardar el evento: " + e.getMessage());
        }
        return "redirect:/admin/eventos";
    }

    @GetMapping("/editar/{id}")
    public String mostrarFormularioEditarEvento(@PathVariable Long id, Model model) {
        Evento evento = eventoService.buscarPorId(id)
                .orElseThrow(() -> new RuntimeException("Evento no encontrado"));
        model.addAttribute("evento", evento);
        return "admin/form-evento";
    }

    @PostMapping("/actualizar")
    public String actualizarEvento(@RequestParam("id") Long id,
            @RequestParam("titulo") String titulo,
            @RequestParam("descripcion") String descripcion,
            @RequestParam("fechaEvento") String fechaEventoStr,
            @RequestParam("horaInicio") String horaInicioStr,
            @RequestParam("horaFin") String horaFinStr,
            @RequestParam("ubicacion") String ubicacion,
            @RequestParam("capacidad") Integer capacidad,
            @RequestParam(value = "imagenUrl", required = false) String imagenUrl,
            @RequestParam("estado") String estado,
            RedirectAttributes redirectAttributes) {
        try {
            Evento evento = eventoService.buscarPorId(id)
                    .orElseThrow(() -> new RuntimeException("Evento no encontrado"));

            evento.setTitulo(titulo);
            evento.setDescripcion(descripcion);
            evento.setFechaEvento(LocalDate.parse(fechaEventoStr));
            evento.setHoraInicio(LocalTime.parse(horaInicioStr));
            evento.setHoraFin(LocalTime.parse(horaFinStr));
            evento.setUbicacion(ubicacion);
            evento.setCapacidad(capacidad);
            evento.setImagenUrl(imagenUrl);
            evento.setEstado(Evento.EstadoEvento.valueOf(estado));

            eventoService.guardarEvento(evento);
            redirectAttributes.addFlashAttribute("success", "Evento actualizado exitosamente");

        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("error", "Error al actualizar el evento: " + e.getMessage());
        }
        return "redirect:/admin/eventos";
    }

    @GetMapping("/eliminar/{id}")
    public String eliminarEvento(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            eventoService.eliminarEvento(id);
            redirectAttributes.addFlashAttribute("success", "Evento eliminado exitosamente");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error al eliminar el evento");
        }
        return "redirect:/admin/eventos";
    }
}