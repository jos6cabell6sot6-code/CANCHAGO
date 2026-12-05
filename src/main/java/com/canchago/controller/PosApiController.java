package com.canchago.controller;

import com.canchago.dto.CarritoDTO;
import com.canchago.model.Venta;
import com.canchago.service.VentaService;
import com.canchago.repository.UsuarioRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/pos")
public class PosApiController {

    private final VentaService ventaService;
    private final UsuarioRepository usuarios;

    public PosApiController(VentaService ventaService, UsuarioRepository usuarios) {
        this.ventaService = ventaService;
        this.usuarios = usuarios;
    }

    @PostMapping("/checkout")
    public ResponseEntity<?> procesarCheckout(@RequestBody CarritoDTO carrito, HttpSession sesion) {
        if (!(sesion.getAttribute("usuarioId") instanceof Long operadorId)) {
            return ResponseEntity.status(401).body(Map.of("success", false, "message", "Vuelve a iniciar sesión"));
        }
        try {
            if (carrito.getItems() == null || carrito.getItems().isEmpty()) {
                return ResponseEntity.badRequest().body(Map.of("success", false, "message", "El carrito está vacío"));
            }
            
            Venta venta = ventaService.procesarVenta(carrito, usuarios.getReferenceById(operadorId));
            
            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("message", "Venta procesada con éxito");
            response.put("ventaId", venta.getId());
            
            return ResponseEntity.ok(response);
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest().body(Map.of("success", false, "message", e.getMessage() == null ?
                    "Revisa los datos del carrito o la reserva." : e.getMessage()));
        } catch (Exception e) {
            return ResponseEntity.status(409).body(Map.of("success", false, "message",
                    "No se pudo cerrar la operación. Revisa el historial, el stock y el estado de la reserva antes de reintentar."));
        }
    }
}
