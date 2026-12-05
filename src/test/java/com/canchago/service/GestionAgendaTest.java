package com.canchago.service;

import com.canchago.dto.ReservaDTO;
import com.canchago.model.*;
import com.canchago.repository.*;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import java.math.BigDecimal;
import java.time.*;
import java.util.Optional;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

class GestionAgendaTest {
    private final ReservaRepository reservas = mock(ReservaRepository.class);
    private final HorarioCanchaRepository horarios = mock(HorarioCanchaRepository.class);
    private final UsuarioService usuarios = mock(UsuarioService.class);
    private final VentaRepository ventas = mock(VentaRepository.class);
    private final ReservaService servicio = new ReservaService(reservas, horarios, mock(CanchaService.class), usuarios, ventas);
    private final LocalDate fecha = LocalDate.now(CobroService.LIMA).plusDays(2);
    private final Reserva reserva = new Reserva();

    @BeforeEach void configurar() {
        var operador = new Usuario(); operador.setRol(Usuario.RolUsuario.CAJERO); operador.setActivo(true);
        when(usuarios.buscarPorId(8L)).thenReturn(Optional.of(operador));
        var cancha = new Cancha(); cancha.setId(3L); cancha.setPrecioHora(new BigDecimal("90.00"));
        operador.setCanchaAsignada(cancha);
        reserva.setId(11L); reserva.setCancha(cancha); reserva.setFechaReserva(fecha);
        reserva.setHoraInicio(LocalTime.of(14, 0)); reserva.setHoraFin(LocalTime.of(15, 0));
        reserva.setTarifaHora(new BigDecimal("80.00")); reserva.setMontoTotal(new BigDecimal("80.00"));
        when(reservas.bloquear(11L)).thenReturn(Optional.of(reserva));
        when(reservas.save(reserva)).thenReturn(reserva);
    }

    @Test void unCajeroNoPuedeAnularNiMoverReservasDeOtraCancha() {
        var ajena = new Cancha(); ajena.setId(9L);
        reserva.setCancha(ajena);
        assertThrows(IllegalArgumentException.class, () -> servicio.anularEnAgenda(11L, 8L, null));
        assertThrows(IllegalArgumentException.class, () -> servicio.modificarEnAgenda(11L, 8L, new ReservaDTO(), null, null));
        verify(reservas, never()).save(any());
    }

    @Test void anulaSinBorrarLaReserva() {
        assertEquals(Reserva.EstadoReserva.ANULADA, servicio.anularEnAgenda(11L, 8L, null).getEstado());
        verify(reservas).save(reserva);
        verify(reservas, never()).deleteById(11L);
    }

    @Test void soloAdministradorFuerzaLaAnulacionConMotivoYNoBorraElPago() {
        var inicio = Reserva.ahora().plusMinutes(30).withSecond(0).withNano(0);
        var fin = inicio.plusMinutes(10);
        if (!inicio.toLocalDate().equals(fin.toLocalDate())) { inicio = inicio.toLocalDate().plusDays(1).atStartOfDay(); fin = inicio.plusMinutes(10); }
        reserva.setFechaReserva(inicio.toLocalDate()); reserva.setHoraInicio(inicio.toLocalTime()); reserva.setHoraFin(fin.toLocalTime());
        var pago = new Pago(); pago.setEstado(Pago.EstadoPago.COMPLETADO); pago.setMonto(new BigDecimal("40.00")); reserva.getPagos().add(pago);
        assertThrows(IllegalArgumentException.class, () -> servicio.anularEnAgenda(11L, 8L, "Cierre de cancha"));
        var admin = new Usuario(); admin.setRol(Usuario.RolUsuario.ADMIN); admin.setActivo(true);
        when(usuarios.buscarPorId(9L)).thenReturn(Optional.of(admin));
        assertThrows(IllegalArgumentException.class, () -> servicio.anularEnAgenda(11L, 9L, null));
        reserva.setEstado(Reserva.EstadoReserva.CONFIRMADA);
        assertTrue(servicio.anularEnAgenda(11L, 9L, "Cierre de cancha").isAnulacionForzada());
        assertEquals(new BigDecimal("40.00"), reserva.getAbonado());
    }

    @Test void reprogramaUnaReservaCobradaSinCambiarSuCobroYRechazaCruces() {
        var pago = new Pago(); pago.setEstado(Pago.EstadoPago.COMPLETADO); pago.setMonto(new BigDecimal("80.00")); reserva.getPagos().add(pago);
        var datos = new ReservaDTO(); datos.setCanchaId(3L); datos.setFechaReserva(fecha);
        datos.setHoraInicio(LocalTime.of(16, 0)); datos.setHoraFin(LocalTime.of(18, 0));
        assertThrows(IllegalArgumentException.class, () -> servicio.modificarEnAgenda(11L, 8L, datos, null, null));
        datos.setHoraFin(LocalTime.of(17, 0));
        when(horarios.existeHorarioQueCubre(3L, fecha.getDayOfWeek(), datos.getHoraInicio(), datos.getHoraFin(),
                HorarioCancha.TipoHorario.REGULAR)).thenReturn(true);
        when(reservas.existsOverlappingReservaExcludingId(3L, fecha, datos.getHoraInicio(), datos.getHoraFin(), 11L,
                Reserva.EstadoReserva.ANULADA)).thenReturn(true, false);
        assertThrows(IllegalArgumentException.class, () -> servicio.modificarEnAgenda(11L, 8L, datos, null, null));
        var editada = servicio.modificarEnAgenda(11L, 8L, datos, null, null);
        assertEquals(datos.getHoraInicio(), editada.getHoraInicio());
        assertEquals(new BigDecimal("80.00"), editada.getMontoTotal());
        assertSame(pago, editada.getPagos().get(0));
    }
}
