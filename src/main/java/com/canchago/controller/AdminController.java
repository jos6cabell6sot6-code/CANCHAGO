package com.canchago.controller;

import com.canchago.model.Reserva;
import com.canchago.model.Usuario;
import com.canchago.service.ReservaService;
import com.canchago.service.UsuarioService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/admin")
public class AdminController {
    
    private final UsuarioService usuarioService;
    private final ReservaService reservaService;
    
    public AdminController(UsuarioService usuarioService, ReservaService reservaService) {
        this.usuarioService = usuarioService;
        this.reservaService = reservaService;
    }
    
    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        model.addAttribute("totalUsuarios", usuarioService.listarTodos().size());
        model.addAttribute("totalReservas", reservaService.listarTodas().size());
        model.addAttribute("reservasPendientes", 
            reservaService.listarTodas().stream()
                .filter(r -> r.getEstado() == Reserva.EstadoReserva.PENDIENTE)
                .count());
        return "admin/dashboard";
    }
    
    @GetMapping("/usuarios")
    public String listarUsuarios(Model model) {
        model.addAttribute("usuarios", usuarioService.listarTodos());
        return "admin/usuarios";
    }
    
    @GetMapping("/usuarios/desactivar/{id}")
    public String desactivarUsuario(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            usuarioService.desactivarUsuario(id);
            redirectAttributes.addFlashAttribute("success", "Usuario desactivado exitosamente");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error al desactivar el usuario");
        }
        return "redirect:/admin/usuarios";
    }
    
    @GetMapping("/reservas")
    public String listarReservas(Model model) {
        model.addAttribute("reservas", reservaService.listarTodas());
        return "admin/reservas";
    }
    
    @PostMapping("/reservas/estado/{id}")
    public String actualizarEstadoReserva(@PathVariable Long id, 
                                          @RequestParam Reserva.EstadoReserva estado,
                                          RedirectAttributes redirectAttributes) {
        try {
            reservaService.actualizarEstado(id, estado);
            redirectAttributes.addFlashAttribute("success", "Estado actualizado exitosamente");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error al actualizar el estado");
        }
        return "redirect:/admin/reservas";
    }
}