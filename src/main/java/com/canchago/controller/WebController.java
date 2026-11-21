package com.canchago.controller;

import com.canchago.model.Cancha;
import com.canchago.model.Evento;
import com.canchago.model.Resena;
import com.canchago.model.Usuario;
import com.canchago.service.CanchaService;
import com.canchago.service.EventoService;
import com.canchago.service.ResenaService;
import com.canchago.service.UsuarioService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpSession;
import java.time.LocalDate;
import java.util.List;

@Controller
public class WebController {

    private final CanchaService canchaService;
    private final EventoService eventoService;
    private final ResenaService resenaService;
    private final UsuarioService usuarioService; // ✅ Agregar esto

    public WebController(CanchaService canchaService,
            EventoService eventoService,
            ResenaService resenaService,
            UsuarioService usuarioService) { // ✅ Agregar esto
        this.canchaService = canchaService;
        this.eventoService = eventoService;
        this.resenaService = resenaService;
        this.usuarioService = usuarioService; // ✅ Agregar esto
    }

    @GetMapping("/")
    public String index(Model model) {
        List<Cancha> canchasDestacadas = canchaService.listarTodas().stream().limit(4).toList();
        List<Evento> eventosProximos = eventoService.listarProximos();
        List<Resena> ultimasResenas = resenaService.listarTodas().stream().limit(3).toList();

        model.addAttribute("canchasDestacadas", canchasDestacadas);
        model.addAttribute("eventosProximos", eventosProximos);
        model.addAttribute("ultimasResenas", ultimasResenas);
        return "index";
    }

    @GetMapping("/canchas")
    public String canchas(Model model) {
        model.addAttribute("canchas", canchaService.listarTodas());
        return "canchas";
    }

    @GetMapping("/eventos")
    public String eventos(Model model) {
        model.addAttribute("eventos", eventoService.listarTodos());
        return "eventos";
    }

    @GetMapping("/galeria")
    public String galeria(Model model) {
        model.addAttribute("canchas", canchaService.listarTodas());
        model.addAttribute("eventos", eventoService.listarTodos());
        return "galeria";
    }

    @GetMapping("/precios")
    public String precios(Model model) {
        model.addAttribute("canchas", canchaService.listarTodas());
        return "precios";
    }

    @GetMapping("/contacto")
    public String contacto() {
        return "contacto";
    }

    @GetMapping("/recuperar-password")
    public String recuperarPassword() {
        return "recuperar-password";
    }

    @GetMapping("/acceso-denegado")
    public String accesoDenegado() {
        return "acceso-denegado";
    }

    // MÉTODO CORREGIDO - Carga los datos del usuario
    @GetMapping("/perfil")
    public String perfil(HttpSession session, Model model) {
        Long usuarioId = (Long) session.getAttribute("usuarioId");
        if (usuarioId == null) {
            return "redirect:/login";
        }

        // Cargar el usuario desde la base de datos
        Usuario usuario = usuarioService.buscarPorId(usuarioId)
                .orElse(null);

        if (usuario == null) {
            return "redirect:/login";
        }

        model.addAttribute("usuario", usuario);
        return "perfil";
    }

    // MÉTODO CORREGIDO - Actualiza los datos del usuario
    @PostMapping("/perfil/actualizar")
    public String actualizarPerfil(@RequestParam("nombres") String nombres,
            @RequestParam("apellidos") String apellidos,
            @RequestParam("email") String email,
            @RequestParam(value = "telefono", required = false) String telefono,
            @RequestParam(value = "fechaNacimiento", required = false) String fechaNacimientoStr,
            @RequestParam(value = "password", required = false) String password,
            HttpSession session,
            RedirectAttributes redirectAttributes) {
        try {
            Long usuarioId = (Long) session.getAttribute("usuarioId");
            if (usuarioId == null) {
                return "redirect:/login";
            }

            Usuario usuario = usuarioService.buscarPorId(usuarioId)
                    .orElseThrow(() -> new RuntimeException("Usuario no encontrado"));

            System.out.println("=== ACTUALIZANDO PERFIL ===");
            System.out.println("ID: " + usuario.getId());
            System.out.println("DNI: " + usuario.getDni());
            System.out.println("Nuevos nombres: " + nombres);
            System.out.println("Nuevos apellidos: " + apellidos);
            System.out.println("Nuevo email: " + email);

            // Actualizar campos
            usuario.setNombres(nombres.toUpperCase());
            usuario.setApellidos(apellidos.toUpperCase());
            usuario.setEmail(email);
            usuario.setTelefono(telefono);

            if (fechaNacimientoStr != null && !fechaNacimientoStr.isEmpty()) {
                usuario.setFechaNacimiento(LocalDate.parse(fechaNacimientoStr));
            }

            // Cambiar contraseña si se proporcionó una nueva
            if (password != null && !password.isEmpty()) {
                if (password.length() >= 6) {
                    usuario.setPassword(password); // Sin encriptar por ahora
                    System.out.println("Contraseña actualizada");
                } else {
                    redirectAttributes.addFlashAttribute("error", "La contraseña debe tener al menos 6 caracteres");
                    return "redirect:/perfil";
                }
            }

            usuarioService.actualizarUsuario(usuario.getId(), usuario);

            System.out.println(" Perfil actualizado exitosamente");
            redirectAttributes.addFlashAttribute("success", "Perfil actualizado exitosamente");

        } catch (Exception e) {
            System.err.println(" Error: " + e.getMessage());
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("error", "Error al actualizar: " + e.getMessage());
        }

        return "redirect:/perfil";
    }
}