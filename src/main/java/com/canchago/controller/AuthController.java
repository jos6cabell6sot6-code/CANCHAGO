package com.canchago.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.canchago.dto.DniResponseDTO;
import com.canchago.dto.UsuarioDTO;
import com.canchago.service.DniService;
import com.canchago.service.UsuarioService;

import jakarta.validation.Valid;

@Controller
public class AuthController {

    // ==========================================
    // SERVICIOS DEL SISTEMA CANCHA LA 10
    // ==========================================

    private final UsuarioService usuarioService;
    private final DniService dniService;


    // ==========================================
    // CONSTRUCTOR
    // ==========================================

    public AuthController(
            UsuarioService usuarioService,
            DniService dniService) {

        this.usuarioService = usuarioService;
        this.dniService = dniService;
    }


    // ==========================================
    // REGISTRO DE USUARIO
    // ==========================================

    @GetMapping("/registro")
    public String mostrarFormularioRegistro(Model model) {

        model.addAttribute("usuarioDTO", new UsuarioDTO());

        return "registro";
    }


    // ==========================================
    // GUARDAR NUEVO USUARIO
    // ==========================================

    @PostMapping("/registrar")
    public String registrarUsuario(
            @Valid @ModelAttribute("usuarioDTO") UsuarioDTO usuarioDTO,
            BindingResult result,
            RedirectAttributes redirectAttributes,
            jakarta.servlet.http.HttpSession session) {

        // Verificar errores de validación
        if (result.hasErrors()) {
            return "registro";
        }

        try {

            // Registrar usuario
            usuarioService.registrarUsuario(usuarioDTO);

            // Obtener rol del usuario
            String rol = (String) session.getAttribute("usuarioRol");


            // Si el usuario es administrador
            if ("ADMIN".equals(rol)) {

                redirectAttributes.addFlashAttribute(
                        "success",
                        "Usuario registrado exitosamente."
                );

                return "redirect:/admin/usuarios";

            } else {

                redirectAttributes.addFlashAttribute(
                        "success",
                        "Registro exitoso en CANCHA LA 10. Ahora puedes iniciar sesión."
                );

                return "redirect:/login";
            }

        } catch (RuntimeException e) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    e.getMessage()
            );

            return "redirect:/registro";
        }
    }


    // ==========================================
    // CONSULTAR DNI
    // ==========================================

    @PostMapping("/api/consultar-dni")
    @ResponseBody
    public DniResponseDTO consultarDni(
            @RequestParam String dni) {

        return dniService.consultarDni(dni);
    }


}