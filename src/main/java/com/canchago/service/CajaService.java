package com.canchago.service;

import com.canchago.model.*;
import com.canchago.repository.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

@Service
public class CajaService {
    private final PagoRepository pagos;
    private final VentaRepository ventas;
    private final ReservaRepository reservas;

    public CajaService(PagoRepository pagos, VentaRepository ventas, ReservaRepository reservas) {
        this.pagos = pagos; this.ventas = ventas; this.reservas = reservas;
    }

    @Transactional(readOnly = true)
    public ResumenCaja resumen(LocalDate dia) {
        return resumen(dia, null);
    }

    @Transactional(readOnly = true)
    public ResumenCaja resumen(LocalDate dia, Usuario operador) {
        var desde = dia.atStartOfDay();
        var hasta = dia.plusDays(1).atStartOfDay();
        var pagosDia = pagos.findByEstadoAndFechaPagoGreaterThanEqualAndFechaPagoLessThan(Pago.EstadoPago.COMPLETADO, desde, hasta)
                .stream().filter(p -> operador == null || operador.puedeOperarCancha(p.getReserva().getCancha().getId())).toList();
        var ventasDia = ventas.findByFechaCobroGreaterThanEqualAndFechaCobroLessThan(desde, hasta)
                .stream().filter(v -> visible(v, operador)).toList();
        BigDecimal cobrosNoOperativos = pagosDia.stream().filter(p -> p.getReserva() != null && (p.getReserva().isAnulada()
                || p.getReserva().getAsistencia() == Reserva.Asistencia.NO_ASISTIO))
                .map(Pago::getMonto).reduce(BigDecimal.ZERO, BigDecimal::add);
        BigDecimal cobrosReservaYConsumos = pagosDia.stream().map(Pago::getMonto).reduce(BigDecimal.ZERO, BigDecimal::add).subtract(cobrosNoOperativos);
        BigDecimal consumoIntegrado = ventasDia.stream().filter(v -> v.getPago() != null && !excluirReserva(v))
                .map(Venta::getTotal).reduce(BigDecimal.ZERO, BigDecimal::add);
        BigDecimal cobradas = ventasDia.stream().filter(v -> v.getEstado() == Venta.EstadoVenta.PAGADA && !excluirReserva(v))
                .map(Venta::getTotal).reduce(BigDecimal.ZERO, BigDecimal::add);
        BigDecimal pendientesReservas = reservas.findAll().stream()
                .filter(r -> operador == null || operador.puedeOperarCancha(r.getCancha().getId()))
                .filter(r -> r.isActiva() && r.getAsistencia() != Reserva.Asistencia.NO_ASISTIO)
                .map(Reserva::getSaldoAlquiler).reduce(BigDecimal.ZERO, BigDecimal::add);
        BigDecimal pendientesVentas = ventas.findByEstado(Venta.EstadoVenta.PENDIENTE_PAGO).stream()
                .filter(v -> visible(v, operador))
                .map(Venta::getTotal).reduce(BigDecimal.ZERO, BigDecimal::add);
        return new ResumenCaja(cobrosReservaYConsumos.subtract(consumoIntegrado), cobradas, pendientesReservas, pendientesVentas, cobrosNoOperativos);
    }

    private boolean excluirReserva(Venta venta) {
        return venta.getReserva() != null && (venta.getReserva().isAnulada() || venta.getReserva().getAsistencia() == Reserva.Asistencia.NO_ASISTIO);
    }

    @Transactional(readOnly = true)
    public List<Venta> listar(LocalDate dia, Usuario operador) {
        return ventas.findByFechaVentaGreaterThanEqualAndFechaVentaLessThanOrderByFechaVentaDesc(
                dia.atStartOfDay(), dia.plusDays(1).atStartOfDay()).stream().filter(v -> visible(v, operador)).toList();
    }

    public boolean visible(Venta venta, Usuario operador) {
        if (operador == null) return true;
        if (venta.getReserva() != null) return operador.puedeOperarCancha(venta.getReserva().getCancha().getId());
        return operador.puedeOperarCancha(null) || (Boolean.TRUE.equals(operador.getActivo())
                && operador.getRol() == Usuario.RolUsuario.CAJERO && venta.getOperador() != null
                && operador.getId().equals(venta.getOperador().getId()));
    }
}
