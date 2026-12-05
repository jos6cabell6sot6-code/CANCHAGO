package com.canchago.service;

import com.canchago.model.Cancha;
import com.canchago.model.HorarioCancha;
import com.canchago.model.Reserva;
import com.canchago.model.Sede;
import com.canchago.repository.HorarioCanchaRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.*;
import java.time.temporal.ChronoUnit;
import java.util.*;

@Service
public class AgendaCajaService {
    private final CanchaService canchas;
    private final HorarioCanchaRepository horarios;
    private final ReservaService reservas;

    public AgendaCajaService(CanchaService canchas, HorarioCanchaRepository horarios, ReservaService reservas) {
        this.canchas = canchas;
        this.horarios = horarios;
        this.reservas = reservas;
    }

    @Transactional(readOnly = true)
    public List<Jornada> consultar(LocalDate fecha, Long canchaId) {
        return consultar(fecha, canchaId, null);
    }

    @Transactional(readOnly = true)
    public List<Jornada> consultar(LocalDate fecha, Long canchaId, Long excluirReserva) {
        LocalDateTime ahora = LocalDateTime.now(CobroService.LIMA).truncatedTo(ChronoUnit.MINUTES);
        return canchas.listarTodas().stream()
                .filter(c -> canchaId == null || canchaId.equals(c.getId()))
                .sorted(Comparator.comparing(Cancha::getNombre).thenComparing(Cancha::getId))
                .map(c -> consultarCancha(c, fecha, ahora, excluirReserva))
                .toList();
    }

    private Jornada consultarCancha(Cancha c, LocalDate fecha, LocalDateTime ahora, Long excluirReserva) {
        List<Reserva> activas = reservas.listarPorCanchaYFecha(c.getId(), fecha).stream()
                .filter(Reserva::isActiva)
                .filter(r -> excluirReserva == null || !excluirReserva.equals(r.getId()))
                .sorted(Comparator.comparing(Reserva::getHoraInicio)).toList();
        var regulares = horarios.findByCanchaIdAndDiaSemanaAndTipoAndActivoTrue(
                c.getId(), fecha.getDayOfWeek(), HorarioCancha.TipoHorario.REGULAR);
        var bloqueos = horarios.findByCanchaIdAndFechaEspecificaAndTipoAndActivoTrue(
                c.getId(), fecha, HorarioCancha.TipoHorario.BLOQUEO);
        boolean operativa = c.getEstado() != Cancha.EstadoCancha.MANTENIMIENTO
                && (c.getSede() == null || c.getSede().getEstado() == Sede.EstadoSede.ACTIVA);
        var franjas = calcular(regulares, bloqueos, activas, operativa, fecha, ahora);
        return new Jornada(c, franjas, activas, operativa);
    }

    static List<Franja> calcular(List<HorarioCancha> regulares, List<HorarioCancha> bloqueos, List<Reserva> activas,
                                boolean operativa, LocalDate fecha, LocalDateTime ahora) {
        List<Franja> resultado = new ArrayList<>();
        for (HorarioCancha horario : regulares.stream().sorted(Comparator.comparing(HorarioCancha::getHoraInicio)).toList()) {
            LocalTime inicio = horario.getHoraInicio(), fin = horario.getHoraFin();
            if (!inicio.isBefore(fin)) continue;
            var cortes = new TreeSet<LocalTime>();
            cortes.add(inicio); cortes.add(fin);
            for (long m = 60; m < Duration.between(inicio, fin).toMinutes(); m += 60) cortes.add(inicio.plusMinutes(m));
            for (Reserva r : activas) {
                cortar(cortes, inicio, fin, r.getHoraInicio());
                cortar(cortes, inicio, fin, r.getHoraFin());
            }
            for (HorarioCancha b : bloqueos) {
                cortar(cortes, inicio, fin, b.getHoraInicio());
                cortar(cortes, inicio, fin, b.getHoraFin());
            }
            if (fecha.equals(ahora.toLocalDate())) cortar(cortes, inicio, fin, ahora.toLocalTime());
            var tiempos = new ArrayList<>(cortes);
            for (int i = 0; i < tiempos.size() - 1; i++) {
                LocalTime desde = tiempos.get(i), hasta = tiempos.get(i + 1);
                boolean ocupada = activas.stream().anyMatch(r -> cruza(desde, hasta, r.getHoraInicio(), r.getHoraFin()));
                boolean bloqueada = !operativa || bloqueos.stream().anyMatch(b -> cruza(desde, hasta, b.getHoraInicio(), b.getHoraFin()));
                boolean pasada = fecha.atTime(desde).isBefore(ahora);
                String estado = ocupada ? "Ocupado" : bloqueada ? "Bloqueado" : pasada ? "Pasado" : "Libre";
                resultado.add(new Franja(desde, hasta, estado));
            }
        }
        return resultado;
    }

    private static void cortar(Set<LocalTime> cortes, LocalTime inicio, LocalTime fin, LocalTime hora) {
        if (hora.isAfter(inicio) && hora.isBefore(fin)) cortes.add(hora);
    }
    private static boolean cruza(LocalTime a, LocalTime b, LocalTime x, LocalTime y) {
        return a.isBefore(y) && b.isAfter(x);
    }

    public record Franja(LocalTime inicio, LocalTime fin, String estado) {
        public LocalTime getInicio() { return inicio; }
        public LocalTime getFin() { return fin; }
        public String getEstado() { return estado; }
    }

    public record Jornada(Cancha cancha, List<Franja> franjas, List<Reserva> reservas, boolean operativa) {
        public Cancha getCancha() { return cancha; }
        public List<Franja> getFranjas() { return franjas; }
        public List<Reserva> getReservas() { return reservas; }
        public boolean isOperativa() { return operativa; }
    }
}
