package com.canchago.service;

import com.canchago.model.*;
import com.canchago.repository.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.*;

@Service
public class ReporteCajerosService {
    private final ReservaRepository reservas;
    private final VentaRepository ventas;
    private final PagoRepository pagos;
    private final UsuarioRepository usuarios;
    private final CanchaRepository canchas;

    public ReporteCajerosService(ReservaRepository reservas, VentaRepository ventas, PagoRepository pagos,
                                UsuarioRepository usuarios, CanchaRepository canchas) {
        this.reservas = reservas; this.ventas = ventas; this.pagos = pagos; this.usuarios = usuarios;
        this.canchas = canchas;
    }

    @Transactional(readOnly = true)
    public Reporte reportar(LocalDate fecha) {
        var desde = fecha.atStartOfDay();
        var hasta = fecha.plusDays(1).atStartOfDay();
        Map<Long, Totales> porUsuario = new HashMap<>();
        Totales sinOperador = new Totales();
        for (var r : reservas.findByClientePresencialIsNotNullAndFechaCreacionGreaterThanEqualAndFechaCreacionLessThan(desde, hasta)) {
            Totales t = ficha(porUsuario, sinOperador, r.getUsuario());
            if (r.getEstado() == Reserva.EstadoReserva.ANULADA) {
                t.anuladas++;
            } else {
                t.reservas++;
                t.importeReservado = t.importeReservado.add(r.getMontoTotal());
            }
        }
        for (var v : ventas.findByFechaVentaGreaterThanEqualAndFechaVentaLessThanOrderByFechaVentaDesc(desde, hasta)) {
            Totales t = ficha(porUsuario, sinOperador, v.getOperador());
            t.ventas++;
            t.importeVentas = t.importeVentas.add(v.getTotal());
        }
        for (var p : pagos.findByEstadoAndFechaPagoGreaterThanEqualAndFechaPagoLessThan(Pago.EstadoPago.COMPLETADO, desde, hasta)) {
            Totales t = ficha(porUsuario, sinOperador, p.getOperador());
            t.cobrosReservas++;
            t.importeCobros = t.importeCobros.add(p.getMonto());
        }
        for (var v : ventas.findByFechaCobroGreaterThanEqualAndFechaCobroLessThan(desde, hasta)) {
            if (v.getModalidad() == Venta.ModalidadVenta.DIRECTA && v.getEstado() == Venta.EstadoVenta.PAGADA && v.getPago() == null) {
                Totales t = ficha(porUsuario, sinOperador, v.getOperador());
                t.importeCobros = t.importeCobros.add(v.getTotal());
            }
        }
        return new Reporte(porUsuario, sinOperador);
    }

    @Transactional(readOnly = true)
    public List<Usuario> listarCajeros() {
        return usuarios.findByRolOrderByNombresAsc(Usuario.RolUsuario.CAJERO);
    }

    @Transactional(readOnly = true)
    public List<Cancha> listarCanchas() {
        return canchas.findAll(org.springframework.data.domain.Sort.by("nombre"));
    }

    @Transactional
    public void asignar(Long usuarioId, Long canchaId) {
        var usuario = usuarios.findById(usuarioId).filter(u -> u.getRol() == Usuario.RolUsuario.CAJERO)
                .orElseThrow(() -> new IllegalArgumentException("No se encontró la cuenta de cajero."));
        usuario.setCanchaAsignada(canchaId == null ? null : canchas.findById(canchaId)
                .orElseThrow(() -> new IllegalArgumentException("No se encontró la cancha seleccionada.")));
    }

    private static Totales ficha(Map<Long, Totales> porUsuario, Totales sinOperador, Usuario u) {
        return u == null ? sinOperador : porUsuario.computeIfAbsent(u.getId(), k -> new Totales());
    }

    public record Reporte(Map<Long, Totales> porUsuario, Totales sinOperador) {
        public Totales de(Long id) { return porUsuario.getOrDefault(id, new Totales()); }
        public Totales getSinOperador() { return sinOperador; }
    }

    public static class Totales {
        private int reservas;
        private int anuladas;
        private int ventas;
        private int cobrosReservas;
        private BigDecimal importeReservado = BigDecimal.ZERO;
        private BigDecimal importeVentas = BigDecimal.ZERO;
        private BigDecimal importeCobros = BigDecimal.ZERO;
        public int getReservas() { return reservas; }
        public int getAnuladas() { return anuladas; }
        public int getVentas() { return ventas; }
        public int getCobrosReservas() { return cobrosReservas; }
        public BigDecimal getImporteReservado() { return importeReservado; }
        public BigDecimal getImporteVentas() { return importeVentas; }
        public BigDecimal getImporteCobros() { return importeCobros; }
    }
}
