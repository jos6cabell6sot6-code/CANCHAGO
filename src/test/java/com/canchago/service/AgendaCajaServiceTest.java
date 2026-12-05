package com.canchago.service;

import com.canchago.dto.ReservaDTO;
import com.canchago.model.*;
import com.canchago.repository.*;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.time.*;
import java.util.*;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.*;

class AgendaCajaServiceTest {
    private static LocalTime h(String texto) { return LocalTime.parse(texto); }

    @Test void separaTurnosAlCruzarUnaReservaYUnBloqueo() {
        HorarioCancha regular = new HorarioCancha();
        regular.setHoraInicio(h("08:00")); regular.setHoraFin(h("11:00"));
        HorarioCancha bloqueo = new HorarioCancha();
        bloqueo.setHoraInicio(h("10:20")); bloqueo.setHoraFin(h("10:40"));
        Reserva reserva = new Reserva();
        reserva.setHoraInicio(h("08:30")); reserva.setHoraFin(h("09:30"));
        LocalDate dia = LocalDate.of(2030, 1, 2);
        var turnos = AgendaCajaService.calcular(List.of(regular), List.of(bloqueo), List.of(reserva), true, dia, dia.atTime(8, 15));
        assertTrue(turnos.contains(new AgendaCajaService.Franja(h("08:00"), h("08:15"), "Pasado")));
        assertTrue(turnos.contains(new AgendaCajaService.Franja(h("08:30"), h("09:00"), "Ocupado")));
        assertTrue(turnos.contains(new AgendaCajaService.Franja(h("10:20"), h("10:40"), "Bloqueado")));
        assertTrue(turnos.contains(new AgendaCajaService.Franja(h("10:40"), h("11:00"), "Libre")));
    }

    @Test void validaContactoYRegistraLaReservaSinCrearUnCliente() {
        var repo = mock(ReservaRepository.class);
        var horarios = mock(HorarioCanchaRepository.class);
        var canchas = mock(CanchaService.class);
        var usuarios = mock(UsuarioService.class);
        var servicio = new ReservaService(repo, horarios, canchas, usuarios, mock(VentaRepository.class));
        assertThrows(IllegalArgumentException.class, () -> servicio.crearReservaPresencial(8L, new ReservaDTO(), "Ana", ""));
        assertThrows(IllegalArgumentException.class, () -> servicio.crearReservaPresencial(8L, new ReservaDTO(), " ", "999888777"));
        verifyNoInteractions(usuarios);

        Cancha cancha = new Cancha(); cancha.setId(3L); cancha.setPrecioHora(new BigDecimal("90.00"));
        Usuario cajero = new Usuario(); cajero.setId(8L); cajero.setRol(Usuario.RolUsuario.CAJERO);
        cajero.setCanchaAsignada(cancha);
        LocalDate dia = LocalDate.now(CobroService.LIMA).plusDays(1);
        ReservaDTO dto = new ReservaDTO(); dto.setCanchaId(3L); dto.setFechaReserva(dia);
        dto.setHoraInicio(h("08:00")); dto.setHoraFin(h("08:20"));
        when(canchas.buscarPorId(3L)).thenReturn(Optional.of(cancha));
        when(usuarios.buscarPorId(8L)).thenReturn(Optional.of(cajero));
        when(horarios.existeHorarioQueCubre(eq(3L), eq(dia.getDayOfWeek()), eq(h("08:00")), eq(h("08:20")), eq(HorarioCancha.TipoHorario.REGULAR))).thenReturn(true);
        when(repo.save(any(Reserva.class))).thenAnswer(i -> i.getArgument(0));
        Reserva r = servicio.crearReservaPresencial(8L, dto, "Ana Lima", "+51 999 888 777");
        assertTrue(r.isPresencial());
        assertEquals("Ana Lima", r.getNombreCliente());
        assertEquals("+51 999 888 777", r.getTelefonoPresencial());
        assertEquals(cajero, r.getUsuario());
        assertEquals(new BigDecimal("30.00"), r.getMontoTotal());
        assertEquals(Reserva.EstadoReserva.PENDIENTE, r.getEstado());
        verify(usuarios).buscarPorId(8L);
        verifyNoMoreInteractions(usuarios);
        when(repo.existsOverlappingReserva(3L, dia, h("08:00"), h("08:20"), Reserva.EstadoReserva.ANULADA)).thenReturn(true);
        assertThrows(IllegalArgumentException.class, () -> servicio.crearReservaPresencial(8L, dto, "Otra persona", "999111222"));
        verify(repo, times(1)).save(any());
    }
}
