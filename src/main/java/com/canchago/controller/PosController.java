package com.canchago.controller;

import com.canchago.model.Reserva;
import com.canchago.service.ProductoService;
import com.canchago.service.ReservaService;
import com.canchago.repository.UsuarioRepository;
import jakarta.servlet.http.HttpSession;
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
    private final UsuarioRepository usuarios;

    public PosController(ProductoService productoService, ReservaService reservaService, UsuarioRepository usuarios) {
        this.productoService = productoService;
        this.reservaService = reservaService;
        this.usuarios = usuarios;
    }

    @GetMapping
    public String mostrarPos(Model model, HttpSession sesion) {
        if (!(sesion.getAttribute("usuarioId") instanceof Long id)) return "redirect:/login";
        var operador = usuarios.findById(id).orElse(null);
        if (operador == null) return "redirect:/login";
        boolean habilitado = operador.puedeOperarCancha(operador.getCanchaAsignada() == null ? null : operador.getCanchaAsignada().getId());
        model.addAttribute("sinAsignacion", !habilitado);
        model.addAttribute("productos", habilitado ? productoService.listarActivos() : List.of());
        
        // Cargar reservas pendientes o confirmadas (activas en la cancha)
        List<Reserva> reservasActivas = reservaService.listarTodas().stream()
                .filter(r -> operador.puedeOperarCancha(r.getCancha().getId()))
                .filter(r -> !r.getFechaReserva().isBefore(java.time.LocalDate.now(com.canchago.service.CobroService.LIMA)))
                .filter(r -> r.getEstado() == Reserva.EstadoReserva.CONFIRMADA || r.getEstado() == Reserva.EstadoReserva.PENDIENTE)
                .filter(r -> r.getVenceEn() == null && r.isActiva() && !r.isCobrada() && r.getAsistencia() != Reserva.Asistencia.NO_ASISTIO)
                .collect(Collectors.toList());
        
        model.addAttribute("reservas", reservasActivas);
        
        return "admin/pos";
    }
}
