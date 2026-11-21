package com.canchago.controller;

import com.canchago.dto.CarritoDTO;
import com.canchago.model.Venta;
import com.canchago.service.VentaService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/pos")
public class PosApiController {

    private final VentaService ventaService;

    public PosApiController(VentaService ventaService) {
        this.ventaService = ventaService;
    }

    @PostMapping("/checkout")
    public ResponseEntity<?> procesarCheckout(@RequestBody CarritoDTO carrito) {
        try {
            if (carrito.getItems() == null || carrito.getItems().isEmpty()) {
                return ResponseEntity.badRequest().body(Map.of("success", false, "message", "El carrito está vacío"));
            }
            
            Venta venta = ventaService.procesarVenta(carrito);
            
            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("message", "Venta procesada con éxito");
            response.put("ventaId", venta.getId());
            
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(Map.of("success", false, "message", e.getMessage()));
        }
    }
}
