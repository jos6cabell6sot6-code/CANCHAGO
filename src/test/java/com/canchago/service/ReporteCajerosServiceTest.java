package com.canchago.service;

import com.canchago.model.*;
import com.canchago.repository.*;
import org.junit.jupiter.api.Test;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.Mockito.*;

class ReporteCajerosServiceTest {
    @Test void atribuyeReservaVentaYCobroASusOperadoresSinDuplicarConsumos() {
        var reservas = mock(ReservaRepository.class);
        var ventas = mock(VentaRepository.class);
        var pagos = mock(PagoRepository.class);
        var servicio = new ReporteCajerosService(reservas, ventas, pagos, mock(UsuarioRepository.class), mock(CanchaRepository.class));
        var dia = LocalDate.of(2026, 12, 3);
        var desde = dia.atStartOfDay();
        var hasta = dia.plusDays(1).atStartOfDay();
        var primero = new Usuario(); primero.setId(1L);
        var segundo = new Usuario(); segundo.setId(2L);
        var r = new Reserva(); r.setUsuario(primero); r.setMontoTotal(new BigDecimal("80.00"));
        var p = new Pago(); p.setReserva(r); p.setOperador(segundo); p.setMonto(new BigDecimal("90.00"));
        var consumo = new Venta(); consumo.setOperador(primero); consumo.setTotal(new BigDecimal("10.00"));
        consumo.setModalidad(Venta.ModalidadVenta.CARGADA_A_CANCHA); consumo.setEstado(Venta.EstadoVenta.PAGADA); consumo.setPago(p);
        var directa = new Venta(); directa.setOperador(primero); directa.setTotal(new BigDecimal("5.00"));
        directa.setModalidad(Venta.ModalidadVenta.DIRECTA); directa.setEstado(Venta.EstadoVenta.PAGADA);
        var antigua = new Venta(); antigua.setTotal(new BigDecimal("7.00"));
        when(reservas.findByClientePresencialIsNotNullAndFechaCreacionGreaterThanEqualAndFechaCreacionLessThan(desde, hasta)).thenReturn(List.of(r));
        when(ventas.findByFechaVentaGreaterThanEqualAndFechaVentaLessThanOrderByFechaVentaDesc(desde, hasta)).thenReturn(List.of(consumo, directa, antigua));
        when(ventas.findByFechaCobroGreaterThanEqualAndFechaCobroLessThan(desde, hasta)).thenReturn(List.of(consumo, directa));
        when(pagos.findByEstadoAndFechaPagoGreaterThanEqualAndFechaPagoLessThan(Pago.EstadoPago.COMPLETADO, desde, hasta)).thenReturn(List.of(p));

        var reporte = servicio.reportar(dia);
        assertEquals(1, reporte.de(1L).getReservas());
        assertEquals(2, reporte.de(1L).getVentas());
        assertEquals(new BigDecimal("15.00"), reporte.de(1L).getImporteVentas());
        assertEquals(new BigDecimal("5.00"), reporte.de(1L).getImporteCobros());
        assertEquals(1, reporte.de(2L).getCobrosReservas());
        assertEquals(new BigDecimal("90.00"), reporte.de(2L).getImporteCobros());
        assertEquals(1, reporte.getSinOperador().getVentas());
    }
}
