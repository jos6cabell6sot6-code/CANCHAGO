package com.canchago.service;

import com.canchago.dto.CarritoDTO;
import com.canchago.dto.ItemCarritoDTO;
import com.canchago.model.*;
import com.canchago.repository.*;
import org.junit.jupiter.api.Test;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.*;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

class FlujosCajaTest {
    private static BigDecimal soles(String importe) { return new BigDecimal(importe); }

    @Test void elCobroDeCanchaIncluyeConsumosYSeRegistraUnaVez() {
        ReservaRepository reservas = mock(ReservaRepository.class);
        VentaRepository ventas = mock(VentaRepository.class);
        PagoRepository pagos = mock(PagoRepository.class);
        Reserva r = new Reserva(); r.setId(7L); r.setMontoTotal(soles("100.00"));
        Usuario titular = new Usuario(); titular.setId(4L); r.setUsuario(titular);
        Venta consumo = new Venta();
        consumo.setTotal(soles("25.00")); consumo.setEstado(Venta.EstadoVenta.PENDIENTE_PAGO);
        when(reservas.bloquear(7L)).thenReturn(Optional.of(r));
        when(ventas.findByReservaId(7L)).thenReturn(List.of(consumo));
        CobroService servicio = new CobroService(reservas, ventas, pagos);
        assertThrows(IllegalArgumentException.class, () -> servicio.registrar(7L, 5L, "DEMO"));
        assertTrue(servicio.registrar(7L, 4L, "DEMO"));
        assertEquals(soles("125.00"), consumo.getPago().getMonto());
        assertEquals(Reserva.EstadoReserva.CONFIRMADA, r.getEstado());
        assertFalse(servicio.registrar(7L, 4L, "DEMO"));
        verify(pagos).save(any(Pago.class));
    }

    @Test void abonaPorWebYLiquidaEnCajaSinDuplicar() {
        var reservas = mock(ReservaRepository.class);
        var ventas = mock(VentaRepository.class);
        var pagos = mock(PagoRepository.class);
        var r = new Reserva(); r.setId(7L); r.setMontoTotal(soles("101.01")); r.setVenceEn(Reserva.ahora().plusMinutes(10));
        var cancha = new Cancha(); cancha.setId(3L); r.setCancha(cancha);
        var cliente = new Usuario(); cliente.setId(4L); r.setUsuario(cliente);
        var cajero = new Usuario(); cajero.setId(6L); cajero.setRol(Usuario.RolUsuario.CAJERO); cajero.setCanchaAsignada(cancha);
        when(reservas.bloquear(7L)).thenReturn(Optional.of(r));
        var servicio = new CobroService(reservas, ventas, pagos);
        var operacion = UUID.randomUUID().toString();
        assertTrue(servicio.registrar(7L, 4L, "DEMO", null, soles("101.01"), true, operacion));
        assertEquals(soles("50.51"), r.getAbonado());
        assertEquals(soles("50.50"), r.getSaldoAlquiler());
        assertNull(r.getVenceEn());
        when(pagos.findByClaveCobro(operacion)).thenReturn(Optional.of(r.getPagos().get(0)));
        assertFalse(servicio.registrar(7L, 4L, "DEMO", null, soles("101.01"), true, operacion));
        assertTrue(servicio.registrar(7L, null, "EFECTIVO", cajero, soles("50.50"), false, UUID.randomUUID().toString()));
        assertTrue(r.isCobrada());
        assertEquals(2, r.getPagos().size());
        verify(pagos, times(2)).save(any());
    }

    @Test void elDashboardNoDuplicaElConsumoDentroDelPago() {
        PagoRepository pagos = mock(PagoRepository.class);
        VentaRepository ventas = mock(VentaRepository.class);
        ReservaRepository reservas = mock(ReservaRepository.class);
        LocalDate fecha = LocalDate.of(2026, 12, 3);
        Pago pago = new Pago(); pago.setMonto(soles("125.00"));
        Venta cargada = new Venta(); cargada.setPago(pago); cargada.setTotal(soles("25.00")); cargada.setEstado(Venta.EstadoVenta.PAGADA);
        Venta directa = new Venta(); directa.setTotal(soles("8.00")); directa.setEstado(Venta.EstadoVenta.PAGADA);
        when(pagos.findByEstadoAndFechaPagoGreaterThanEqualAndFechaPagoLessThan(
                Pago.EstadoPago.COMPLETADO, fecha.atStartOfDay(), fecha.plusDays(1).atStartOfDay())).thenReturn(List.of(pago));
        when(ventas.findByFechaCobroGreaterThanEqualAndFechaCobroLessThan(
                fecha.atStartOfDay(), fecha.plusDays(1).atStartOfDay())).thenReturn(List.of(cargada, directa));
        ResumenCaja resumen = new CajaService(pagos, ventas, reservas).resumen(fecha);
        assertEquals(soles("133.00"), resumen.getCobrado());
        assertEquals(soles("100.00"), resumen.getReservasCobradas());
        assertEquals(soles("33.00"), resumen.getVentasCobradas());
    }

    @Test void elCheckoutRechazaStockInsuficienteYNoDescuenta() {
        VentaRepository ventas = mock(VentaRepository.class);
        ProductoRepository productos = mock(ProductoRepository.class);
        Producto agua = new Producto(); agua.setStock(1); agua.setNombre("Agua"); agua.setEstado(true);
        when(productos.findById(3L)).thenReturn(Optional.of(agua));
        CarritoDTO carrito = new CarritoDTO();
        carrito.setClaveOperacion(UUID.randomUUID().toString()); carrito.setModalidad("DIRECTA");
        ItemCarritoDTO item = new ItemCarritoDTO(); item.setProductoId(3L); item.setCantidad(2);
        carrito.setItems(List.of(item));
        VentaService servicio = new VentaService(ventas, productos, mock(ReservaRepository.class));
        assertThrows(RuntimeException.class, () -> servicio.procesarVenta(carrito));
        assertEquals(1, agua.getStock());
        verify(ventas, never()).save(any());
    }
}
