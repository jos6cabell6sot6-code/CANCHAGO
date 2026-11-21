package com.canchago.controller;

import com.canchago.model.Pago;
import com.canchago.model.Reserva;
import com.canchago.repository.PagoRepository;
import com.canchago.service.ReservaService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class PagoController {
    
    private final ReservaService reservaService;
    private final PagoRepository pagoRepository;
    
    public PagoController(ReservaService reservaService, PagoRepository pagoRepository) {
        this.reservaService = reservaService;
        this.pagoRepository = pagoRepository;
    }
    
    @GetMapping("/pago/{reservaId}")
    public String mostrarPago(@PathVariable Long reservaId, Model model) {
        Reserva reserva = reservaService.buscarPorId(reservaId)
                .orElseThrow(() -> new RuntimeException("Reserva no encontrada"));
        model.addAttribute("reserva", reserva);
        return "pago";
    }
    
    @PostMapping("/pago/procesar")
    public String procesarPago(@RequestParam Long reservaId,
                               @RequestParam String metodoPago,
                               RedirectAttributes redirectAttributes) {
        try {
            Reserva reserva = reservaService.buscarPorId(reservaId)
                    .orElseThrow(() -> new RuntimeException("Reserva no encontrada"));
            
            Pago pago = new Pago();
            pago.setReserva(reserva);
            pago.setMetodoPago(metodoPago);
            pago.setMonto(reserva.getMontoTotal());
            pago.setEstado(Pago.EstadoPago.COMPLETADO);
            
            pagoRepository.save(pago);
            
            reservaService.actualizarEstado(reservaId, Reserva.EstadoReserva.CONFIRMADA);
            
            redirectAttributes.addFlashAttribute("success", "Pago procesado exitosamente");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error al procesar el pago");
        }
        return "redirect:/mis-reservas";
    }
}