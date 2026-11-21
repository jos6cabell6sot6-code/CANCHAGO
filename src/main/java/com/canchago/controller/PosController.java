package com.canchago.controller;

import com.canchago.model.Reserva;
import com.canchago.service.ProductoService;
import com.canchago.service.ReservaService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.List;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/admin/pos")
public class PosController {

    private final ProductoService productoService;
    private final ReservaService reservaService;

    public PosController(ProductoService productoService, ReservaService reservaService) {
        this.productoService = productoService;
        this.reservaService = reservaService;
    }

    @GetMapping
    public String mostrarPos(Model model) {
        model.addAttribute("productos", productoService.listarActivos());
        
        // Cargar reservas pendientes o confirmadas (activas en la cancha)
        List<Reserva> reservasActivas = reservaService.listarTodas().stream()
                .filter(r -> r.getEstado() == Reserva.EstadoReserva.CONFIRMADA || r.getEstado() == Reserva.EstadoReserva.PENDIENTE)
                .collect(Collectors.toList());
        
        model.addAttribute("reservas", reservasActivas);
        
        return "admin/pos";
    }
}
