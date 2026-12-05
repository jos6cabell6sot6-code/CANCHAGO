package com.canchago.controller;

import com.canchago.model.Reserva;
import com.canchago.model.Usuario;
import com.canchago.service.ReservaService;
import com.canchago.service.CanchaService;
import com.canchago.service.UsuarioService;
import com.canchago.service.CajaService;
import com.canchago.service.CobroService;
import java.time.LocalDate;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/admin")
public class AdminController {
    
    private final UsuarioService usuarioService;
    private final ReservaService reservaService;
    private final CanchaService canchaService;
    private final CajaService caja;
    
    public AdminController(UsuarioService usuarioService, ReservaService reservaService, CanchaService canchaService, CajaService caja) {
        this.usuarioService = usuarioService;
        this.reservaService = reservaService;
        this.canchaService = canchaService;
        this.caja = caja;
    }
    
    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        model.addAttribute("caja", caja.resumen(LocalDate.now(CobroService.LIMA)));
        model.addAttribute("totalCanchas", canchaService.listarTodas().size());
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
    
    @PostMapping("/usuarios/{id}/estado")
    public String estadoUsuario(@PathVariable Long id, @RequestParam boolean activo, RedirectAttributes redirectAttributes) {
        try {
            var usuario = usuarioService.buscarPorId(id).orElseThrow();
            if (usuario.getRol() == Usuario.RolUsuario.ADMIN) throw new IllegalArgumentException("No se puede desactivar un administrador");
            if (activo) usuarioService.activarUsuario(id); else usuarioService.desactivarUsuario(id);
            redirectAttributes.addFlashAttribute("success", "Estado de usuario actualizado");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", "No se pudo actualizar el estado del usuario");
        }
        return "redirect:/admin/usuarios";
    }

    @GetMapping("/usuarios/{id}/editar")
    public String editarUsuario(@PathVariable Long id, Model model) {
        model.addAttribute("editado", usuarioService.buscarPorId(id).orElseThrow(
                () -> new org.springframework.web.server.ResponseStatusException(org.springframework.http.HttpStatus.NOT_FOUND)));
        return "admin/editar-usuario";
    }

    @PostMapping("/usuarios/{id}/editar")
    public String actualizarUsuario(@PathVariable Long id, @RequestParam String nombres, @RequestParam String apellidos,
                                    @RequestParam String email, @RequestParam(required=false) String telefono,
                                    RedirectAttributes flash) {
        try {
            if (nombres.isBlank() || apellidos.isBlank() || email.isBlank() || !email.contains("@"))
                throw new IllegalArgumentException("Datos inválidos");
            Usuario cambios = new Usuario();
            cambios.setNombres(nombres.trim()); cambios.setApellidos(apellidos.trim());
            cambios.setEmail(email.trim()); cambios.setTelefono(telefono);
            cambios.setFechaNacimiento(usuarioService.buscarPorId(id).orElseThrow().getFechaNacimiento());
            usuarioService.actualizarUsuario(id, cambios);
            flash.addFlashAttribute("success", "Datos actualizados");
        } catch (RuntimeException e) {
            flash.addFlashAttribute("error", "No se pudo editar. Revisa los datos o si el correo ya existe.");
        }
        return "redirect:/admin/usuarios";
    }

    @PostMapping("/usuarios/{id}/eliminar")
    public String eliminarUsuario(@PathVariable Long id, RedirectAttributes flash) {
        try {
            usuarioService.eliminarSinHistorial(id);
            flash.addFlashAttribute("success", "Cuenta eliminada");
        } catch (RuntimeException e) {
            flash.addFlashAttribute("error", "La cuenta tiene historial, no existe o es administradora. Si corresponde, desactívala.");
        }
        return "redirect:/admin/usuarios";
    }
    @GetMapping("/reservas")
    public String listarReservas(@RequestParam(required = false) @org.springframework.format.annotation.DateTimeFormat(iso = org.springframework.format.annotation.DateTimeFormat.ISO.DATE) LocalDate fecha,
                                Model model, jakarta.servlet.http.HttpSession sesion) {
        if (!(sesion.getAttribute("usuarioId") instanceof Long id)) return "redirect:/login";
        var operador = usuarioService.buscarPorId(id).orElse(null);
        if (operador == null) return "redirect:/login";
        var dia = fecha == null ? LocalDate.now(CobroService.LIMA) : fecha;
        model.addAttribute("fecha", dia);
        model.addAttribute("reservas", reservaService.listarTodas().stream()
                .filter(r -> dia.equals(r.getFechaReserva()) && operador.puedeOperarCancha(r.getCancha().getId()))
                .sorted(java.util.Comparator.comparing(Reserva::getHoraInicio)).toList());
        return "admin/reservas";
    }
}
