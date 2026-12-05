package com.canchago.service;

import com.canchago.model.*;
import com.canchago.repository.*;
import org.junit.jupiter.api.Test;
import org.mockito.ArgumentCaptor;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.*;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

class CierreCajaServiceTest {
    @Test void guardaUnaConciliacionPorMetodoYNoDuplicaElConsumo() {
        var pagos = mock(PagoRepository.class);
        var ventas = mock(VentaRepository.class);
        var usuarios = mock(UsuarioRepository.class);
        var cierres = mock(CierreCajaRepository.class);
        var servicio = new CierreCajaService(pagos, ventas, usuarios, cierres);
        var dia = LocalDate.now(CobroService.LIMA).minusDays(1);
        var desde = dia.atStartOfDay();
        var hasta = dia.plusDays(1).atStartOfDay();
        var cajero = new Usuario(); cajero.setId(8L); cajero.setRol(Usuario.RolUsuario.CAJERO);
        var pago = new Pago(); pago.setOperador(cajero); pago.setMonto(new BigDecimal("85.00")); pago.setMetodoPago("YAPE_PLIN");
        var consumo = new Venta(); consumo.setOperador(cajero); consumo.setTotal(new BigDecimal("5.00"));
        consumo.setEstado(Venta.EstadoVenta.PAGADA); consumo.setModalidad(Venta.ModalidadVenta.CARGADA_A_CANCHA); consumo.setPago(pago);
        var directa = new Venta(); directa.setOperador(cajero); directa.setTotal(new BigDecimal("5.00"));
        directa.setModalidad(Venta.ModalidadVenta.DIRECTA); directa.setEstado(Venta.EstadoVenta.PAGADA); directa.setMetodoCaja(MetodoCaja.EFECTIVO);
        when(pagos.findByEstadoAndFechaPagoGreaterThanEqualAndFechaPagoLessThan(Pago.EstadoPago.COMPLETADO, desde, hasta)).thenReturn(List.of(pago));
        when(ventas.findByFechaCobroGreaterThanEqualAndFechaCobroLessThan(desde, hasta)).thenReturn(List.of(consumo, directa));
        when(usuarios.findById(8L)).thenReturn(Optional.of(cajero));
        servicio.guardar(8L, dia, Map.of(MetodoCaja.EFECTIVO, new BigDecimal("4.00"), MetodoCaja.YAPE_PLIN, new BigDecimal("85.00"),
                MetodoCaja.TARJETA, BigDecimal.ZERO, MetodoCaja.TRANSFERENCIA, BigDecimal.ZERO));
        var captura = ArgumentCaptor.forClass(CierreCaja.class);
        verify(cierres).saveAndFlush(captura.capture());
        var guardado = captura.getValue();
        assertEquals(new BigDecimal("85.00"), guardado.getDetalles().stream().filter(d -> d.getMetodo() == MetodoCaja.YAPE_PLIN)
                .findFirst().orElseThrow().getRegistrado());
        assertEquals(new BigDecimal("-1.00"), guardado.getDetalles().stream().filter(d -> d.getMetodo() == MetodoCaja.EFECTIVO)
                .findFirst().orElseThrow().getDiferencia());
        when(cierres.existsByOperadorIdAndFechaTurno(8L, dia)).thenReturn(true);
        assertThrows(IllegalArgumentException.class, () -> servicio.guardar(8L, dia, Map.of()));
    }
}
