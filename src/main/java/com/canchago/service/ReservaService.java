
package com.canchago.service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Isolation;
import org.springframework.transaction.annotation.Transactional;

import com.canchago.dto.ReservaDTO;
import com.canchago.model.Cancha;
import com.canchago.model.HorarioCancha;
import com.canchago.model.Reserva;
import com.canchago.model.Usuario;
import com.canchago.repository.HorarioCanchaRepository;
import com.canchago.repository.ReservaRepository;
import com.canchago.repository.VentaRepository;

@Service
public class ReservaService {

    private final ReservaRepository reservaRepository;
    private final HorarioCanchaRepository horarioRepository;
    private final CanchaService canchaService;
    private final UsuarioService usuarioService;
    private final VentaRepository ventas;

    public ReservaService(
            ReservaRepository reservaRepository,
            HorarioCanchaRepository horarioRepository,
            CanchaService canchaService,
            UsuarioService usuarioService, VentaRepository ventas) {

        this.reservaRepository = reservaRepository;
        this.horarioRepository = horarioRepository;
        this.canchaService = canchaService;
        this.usuarioService = usuarioService;
        this.ventas = ventas;
    }

    // ==========================================
    // LISTAR TODAS LAS RESERVAS
    // ==========================================

    public List<Reserva> listarTodas() {
        return reservaRepository.findAll();
    }

    // ==========================================
    // LISTAR RESERVAS POR USUARIO
    // ==========================================

    public List<Reserva> listarPorUsuario(Long usuarioId) {
        return reservaRepository.findByUsuarioIdAndClientePresencialIsNull(usuarioId);
    }

    // ==========================================
    // BUSCAR RESERVA POR ID
    // ==========================================

    public Optional<Reserva> buscarPorId(Long id) {
        return reservaRepository.findById(id);
    }

    // ==========================================
    // CONSULTAR RESERVAS POR CANCHA Y FECHA
    // ==========================================

    public List<Reserva> listarPorCanchaYFecha(
            Long canchaId,
            LocalDate fecha) {

        return reservaRepository.findByCanchaIdAndFechaReserva(
                canchaId,
                fecha
        );
    }

    // ==========================================
    // VALIDAR HORARIO DE ATENCIÓN DE LA CANCHA
    // ==========================================

    private void validarHorarioAtencion(
            Long canchaId,
            LocalDate fecha,
            LocalTime inicio,
            LocalTime fin) {

        var diaSemana = fecha.getDayOfWeek();

        boolean horarioPermitido =
                horarioRepository.existeHorarioQueCubre(
                        canchaId,
                        diaSemana,
                        inicio,
                        fin,
                        HorarioCancha.TipoHorario.REGULAR
                );

        if (!horarioPermitido) {
            throw new IllegalArgumentException(
                    "La cancha no tiene atención en ese horario. "
                    + "Selecciona un horario dentro de su disponibilidad."
            );
        }

        boolean horarioBloqueado =
                horarioRepository.existeCruceBloqueo(
                        canchaId,
                        fecha,
                        inicio,
                        fin,
                        HorarioCancha.TipoHorario.BLOQUEO
                );

        if (horarioBloqueado) {
            throw new IllegalArgumentException(
                    "El horario seleccionado está bloqueado por mantenimiento "
                    + "u otro motivo. Selecciona otro horario."
            );
        }
    }

    // ==========================================
    // CREAR RESERVA
    // ==========================================

    @Transactional(isolation = Isolation.SERIALIZABLE)
    public Reserva crearReserva(
            Long usuarioId,
            ReservaDTO reservaDTO) {
        return guardarReserva(usuarioId, reservaDTO, null, null);
    }

    @Transactional(isolation = Isolation.SERIALIZABLE)
    public Reserva crearReservaPresencial(Long operadorId, ReservaDTO datos, String nombre, String telefono) {
        return guardarReserva(operadorId, datos, validarNombrePresencial(nombre), validarTelefonoPresencial(telefono));
    }

    private static String validarNombrePresencial(String nombre) {
        if (nombre == null || nombre.isBlank() || nombre.strip().length() > 120) {
            throw new IllegalArgumentException("Escribe el nombre del cliente (máximo 120 caracteres).");
        }
        return nombre.strip();
    }

    private static String validarTelefonoPresencial(String telefono) {
        String contacto = telefono == null || telefono.isBlank() ? null : telefono.strip();
        if (contacto == null || contacto.length() > 25 || !contacto.matches("\\+?[0-9(). -]+")
                || !contacto.replaceAll("[^0-9]", "").matches("[0-9]{7,15}")) {
            throw new IllegalArgumentException("El teléfono o celular es obligatorio y debe tener de 7 a 15 dígitos.");
        }
        return contacto;
    }

    @Transactional(isolation = Isolation.SERIALIZABLE)
    public Reserva modificarEnAgenda(Long id, Long operadorId, ReservaDTO datos, String nombre, String telefono) {
        Usuario operador = operadorAgenda(operadorId);
        Reserva reserva = cargarGestionable(id);
        operador.exigirCancha(reserva.getCancha().getId());
        if (datos != null && datos.getCanchaId() != null) operador.exigirCancha(datos.getCanchaId());
        return reprogramar(reserva, datos, nombre, telefono, "operador #" + operadorId, false);
    }

    @Transactional(isolation = Isolation.SERIALIZABLE)
    public Reserva modificarDeCliente(Long id, Long clienteId, ReservaDTO datos) {
        var reserva = cargarGestionable(id);
        exigirTitular(reserva, clienteId);
        if (!reserva.permiteCambios(Reserva.ahora())) throw new IllegalArgumentException("El plazo para modificar es de seis horas antes del turno.");
        return reprogramar(reserva, datos, null, null, "cliente #" + clienteId, true);
    }

    private Reserva reprogramar(Reserva reserva, ReservaDTO datos, String nombre, String telefono, String actor, boolean cliente) {
        if (datos == null || datos.getCanchaId() == null || datos.getFechaReserva() == null
                || datos.getHoraInicio() == null || datos.getHoraFin() == null) {
            throw new IllegalArgumentException("Completa la cancha, la fecha y el horario.");
        }
        LocalDate fecha = datos.getFechaReserva();
        LocalTime inicio = datos.getHoraInicio(), fin = datos.getHoraFin();
        long minutos = ChronoUnit.MINUTES.between(inicio, fin);
        if (minutos <= 0 || !inicio.isBefore(fin) || inicio.getSecond() != 0 || fin.getSecond() != 0
                || inicio.getNano() != 0 || fin.getNano() != 0) {
            throw new IllegalArgumentException("La hora de fin debe ser posterior a la de inicio.");
        }
        boolean mismaCancha = reserva.getCancha().getId().equals(datos.getCanchaId());
        boolean mismaDuracion = java.time.Duration.between(inicio, fin)
                .equals(java.time.Duration.between(reserva.getHoraInicio(), reserva.getHoraFin()));
        boolean cambiaHorario = !mismaCancha || !fecha.equals(reserva.getFechaReserva())
                || !inicio.equals(reserva.getHoraInicio()) || !fin.equals(reserva.getHoraFin());
        String nombreValidado = reserva.isPresencial() ? validarNombrePresencial(nombre) : null;
        String telefonoValidado = reserva.isPresencial() ? validarTelefonoPresencial(telefono) : null;
        if (cambiaHorario) {
            if ((reserva.isConAbono() || ventas.existsByReservaId(reserva.getId())) && (!mismaCancha || !mismaDuracion)) {
                throw new IllegalArgumentException("Con abonos o consumos debe conservar la cancha y la duración.");
            }
            if (cliente && fecha.atTime(inicio).isBefore(Reserva.ahora().plusHours(6))) {
                throw new IllegalArgumentException("El nuevo turno también debe estar al menos a seis horas de distancia.");
            }
            if (fecha.atTime(inicio).isBefore(LocalDateTime.now(CobroService.LIMA).truncatedTo(ChronoUnit.MINUTES))) {
                throw new IllegalArgumentException("Selecciona un horario que aún no haya comenzado.");
            }
            Cancha cancha = mismaCancha ? reserva.getCancha() : canchaService.buscarPorId(datos.getCanchaId())
                    .orElseThrow(() -> new IllegalArgumentException("Cancha no encontrada."));
            if (cancha.getEstado() == Cancha.EstadoCancha.MANTENIMIENTO
                    || (cancha.getSede() != null && cancha.getSede().getEstado() != com.canchago.model.Sede.EstadoSede.ACTIVA)) {
                throw new IllegalArgumentException("La cancha o la sede no está operativa.");
            }
            validarHorarioAtencion(cancha.getId(), fecha, inicio, fin);
            if (reservaRepository.existsOverlappingReservaExcludingId(cancha.getId(), fecha, inicio, fin, reserva.getId(),
                    Reserva.EstadoReserva.ANULADA)) {
                throw new IllegalArgumentException("El nuevo horario se cruza con otra reserva.");
            }
            if (!reserva.isConAbono() && (!mismaCancha || !mismaDuracion)) {
                BigDecimal tarifa = mismaCancha && reserva.getTarifaHora() != null ? reserva.getTarifaHora() : cancha.getPrecioHora();
                if (tarifa == null) throw new IllegalArgumentException("La cancha no tiene una tarifa configurada.");
                reserva.setTarifaHora(tarifa);
                reserva.setMontoTotal(tarifa.multiply(BigDecimal.valueOf(minutos)).divide(BigDecimal.valueOf(60), 2, RoundingMode.HALF_UP));
            }
            reserva.registrarEvento("Reprogramación por " + actor + " · " + reserva.getFechaReserva() + " "
                    + reserva.getHoraInicio() + " → " + fecha + " " + inicio + " a " + fin);
            if (!reserva.isPresencial() && reserva.getVenceEn() != null)
                reserva.setVenceEn(fecha.atTime(inicio).minusHours(6));
            reserva.setCancha(cancha);
            reserva.setFechaReserva(fecha);
            reserva.setHoraInicio(inicio);
            reserva.setHoraFin(fin);
        }
        if (reserva.isPresencial()) {
            reserva.setClientePresencial(nombreValidado);
            reserva.setTelefonoPresencial(telefonoValidado);
        }
        return reservaRepository.save(reserva);
    }

    @Transactional
    public Reserva anularEnAgenda(Long id, Long operadorId, String motivo) {
        Usuario operador = operadorAgenda(operadorId);
        Reserva reserva = reservaRepository.bloquear(id).orElseThrow(() -> new IllegalArgumentException("Reserva no encontrada."));
        operador.exigirCancha(reserva.getCancha().getId());
        cancelar(reserva, operador.getRol() == Usuario.RolUsuario.ADMIN, motivo, "operador #" + operadorId);
        return reserva;
    }

    @Transactional
    public void marcarAsistencia(Long id, Long operadorId, Reserva.Asistencia asistencia) {
        var operador = operadorAgenda(operadorId);
        var reserva = reservaRepository.bloquear(id).orElseThrow(() -> new IllegalArgumentException("Reserva no encontrada."));
        operador.exigirCancha(reserva.getCancha().getId());
        if (!reserva.isPuedeAsistencia() || asistencia == null
                || (asistencia == Reserva.Asistencia.NO_ASISTIO && Reserva.ahora().isBefore(reserva.getFechaReserva()
                       .atTime(reserva.getHoraInicio()).plusMinutes(15))))
            throw new IllegalArgumentException("La asistencia ya está registrada o no corresponde al momento del turno. Para inasistencia espera 15 minutos.");
        reserva.setAsistencia(asistencia);
        reserva.registrarEvento((asistencia == Reserva.Asistencia.PRESENTE ? "Llegada" : "Inasistencia") + " · operador #" + operadorId);
    }

    private Reserva cargarGestionable(Long id) {
        Reserva r = reservaRepository.bloquear(id)
                .orElseThrow(() -> new IllegalArgumentException("Reserva no encontrada."));
        if (!r.isGestionableEnAgenda()) throw new IllegalArgumentException("Solo se pueden gestionar reservas que no hayan comenzado y sigan activas.");
        return r;
    }

    private Usuario operadorAgenda(Long id) {
        if (id == null) throw new IllegalArgumentException("Vuelve a iniciar sesión.");
        return usuarioService.buscarPorId(id).filter(u -> Boolean.TRUE.equals(u.getActivo())
                && (u.getRol() == Usuario.RolUsuario.ADMIN || u.getRol() == Usuario.RolUsuario.CAJERO))
                .orElseThrow(() -> new IllegalArgumentException("La cuenta no está habilitada para operar en caja."));
    }

    private Reserva guardarReserva(Long usuarioId, ReservaDTO reservaDTO, String clientePresencial, String telefonoPresencial) {
        // 1. Validar datos obligatorios.

        if (reservaDTO == null
                || reservaDTO.getCanchaId() == null
                || reservaDTO.getFechaReserva() == null
                || reservaDTO.getHoraInicio() == null
                || reservaDTO.getHoraFin() == null) {

            throw new IllegalArgumentException(
                    "Debes completar la cancha, fecha y horario."
            );
        }

        // 2. Obtener datos enviados por el formulario.

        LocalDate fecha = reservaDTO.getFechaReserva();
        LocalTime inicio = reservaDTO.getHoraInicio();
        LocalTime fin = reservaDTO.getHoraFin();

        // 3. Capturar fecha y hora actual una sola vez.

        LocalDateTime ahora = LocalDateTime.now(CobroService.LIMA).truncatedTo(ChronoUnit.MINUTES);

        LocalDate fechaActual = ahora.toLocalDate();
        LocalTime horaActual = ahora.toLocalTime();

        Usuario usuario = clientePresencial == null ? usuarioService.buscarPorId(usuarioId)
                .orElseThrow(() -> new IllegalArgumentException("Usuario no encontrado.")) : operadorAgenda(usuarioId);
        if (clientePresencial != null) usuario.exigirCancha(reservaDTO.getCanchaId());
        if (clientePresencial == null && !fecha.atTime(inicio).minusHours(6).isAfter(Reserva.ahora()))
            throw new IllegalArgumentException("Para reservar por la web, elige un turno que empiece en más de seis horas.");

        // 5. Validar orden de horarios.

        if (!inicio.isBefore(fin) || inicio.getSecond() != 0 || fin.getSecond() != 0
                || inicio.getNano() != 0 || fin.getNano() != 0) {
            throw new IllegalArgumentException(
                    "La hora de inicio debe ser anterior a la hora de fin."
            );
        }

        // 6. Validar que la fecha no sea pasada.

        if (fecha.isBefore(fechaActual)) {
            throw new IllegalArgumentException(
                    "No puedes reservar en una fecha pasada."
            );
        }

        // 7. Validar que el horario no haya comenzado.
        // Esta condición solamente se aplica si la reserva es para hoy.

        if (fecha.equals(fechaActual)
                && (clientePresencial == null ? !inicio.isAfter(horaActual) : inicio.isBefore(horaActual))) {

            throw new IllegalArgumentException(
                    "No puedes reservar un horario que ya ha comenzado. "
                    + "Selecciona una hora posterior a la hora actual."
            );
        }

        // 8. Buscar cancha.

        Cancha cancha = canchaService.buscarPorId(
                reservaDTO.getCanchaId()
        ).orElseThrow(() ->
                new IllegalArgumentException("Cancha no encontrada.")
        );
        if (cancha.getEstado() == Cancha.EstadoCancha.MANTENIMIENTO
                || (cancha.getSede() != null && cancha.getSede().getEstado() != com.canchago.model.Sede.EstadoSede.ACTIVA)) {
            throw new IllegalArgumentException("La cancha o la sede no está operativa.");
        }

        // 9. Validar horario de atención y bloqueos.

        validarHorarioAtencion(
                cancha.getId(),
                fecha,
                inicio,
                fin
        );

        // 10. Comprobar que no exista otra reserva en ese horario.

        boolean existe = reservaRepository.existsOverlappingReserva(
                cancha.getId(),
                fecha,
                inicio,
                fin,
                Reserva.EstadoReserva.ANULADA
        );

        if (existe) {
            throw new IllegalArgumentException(
                    "¡Horario no disponible! Otro usuario ya reservó "
                    + "este horario. Selecciona otro."
            );
        }

        // 12. Calcular duración en minutos.

        long minutos = ChronoUnit.MINUTES.between(inicio, fin);

        // 13. Validar precio de cancha.

        if (cancha.getPrecioHora() == null || cancha.getPrecioHora().signum() <= 0) {
            throw new IllegalArgumentException(
                    "La cancha no tiene un precio por hora configurado."
            );
        }

        // 14. Calcular monto total.

        BigDecimal montoTotal = cancha.getPrecioHora()
                .multiply(BigDecimal.valueOf(minutos))
                .divide(BigDecimal.valueOf(60), 2, RoundingMode.HALF_UP);
        if (montoTotal.signum() == 0) throw new IllegalArgumentException("El importe del turno debe ser mayor que cero.");

        // 15. Crear reserva.

        Reserva reserva = new Reserva();

        reserva.setUsuario(usuario);
        reserva.setClientePresencial(clientePresencial);
        reserva.setTelefonoPresencial(telefonoPresencial);
        reserva.setFechaCreacion(LocalDateTime.now(CobroService.LIMA));
        reserva.setCancha(cancha);
        reserva.setFechaReserva(fecha);
        reserva.setHoraInicio(inicio);
        reserva.setHoraFin(fin);
        reserva.setMontoTotal(montoTotal);
        reserva.setTarifaHora(cancha.getPrecioHora());
        reserva.setEstado(Reserva.EstadoReserva.PENDIENTE);
        if (clientePresencial == null) {
            reserva.setVenceEn(reserva.getLimiteCambios());
        }
        reserva.registrarEvento(clientePresencial == null ? "Bloqueo temporal a la espera del adelanto" : "Registrada en mostrador por operador #" + usuarioId);

        // 16. Guardar reserva.

        return reservaRepository.save(reserva);
    }

    @Transactional
    public void anularReservaDeUsuario(Long reservaId, Long usuarioId) {
        var reserva = reservaRepository.bloquear(reservaId)
                .orElseThrow(() -> new IllegalArgumentException("Reserva no encontrada."));
        exigirTitular(reserva, usuarioId);
        cancelar(reserva, false, "Cancelación solicitada por el titular", "cliente #" + usuarioId);
    }

    private void exigirTitular(Reserva r, Long id) {
        if (r.isPresencial() || r.getUsuario() == null || id == null || !id.equals(r.getUsuario().getId()))
            throw new IllegalArgumentException("No tienes permiso para gestionar esta reserva.");
    }

    private void cancelar(Reserva r, boolean admin, String motivo, String actor) {
        var ahora = Reserva.ahora();
        boolean forzada = ahora.isAfter(r.getLimiteCambios());
        if (!r.isPuedeAnularAdmin() || (forzada && !admin))
            throw new IllegalArgumentException("Ya no puedes anular esta reserva. El plazo normal es hasta seis horas antes.");
        if (forzada && (motivo == null || motivo.isBlank()))
            throw new IllegalArgumentException("Indica el motivo de la anulación forzada.");
        String razon = motivo == null || motivo.isBlank() ? "Cancelación dentro del plazo" : motivo.strip();
        if (razon.length() > 250) throw new IllegalArgumentException("El motivo admite hasta 250 caracteres.");
        r.cancelar(ahora, forzada, razon);
        r.registrarEvento((forzada ? "Anulación forzada" : "Anulación") + " por " + actor + " · " + razon);
        if (r.isConAbono()) r.registrarEvento("Pagos conservados en historial. Administración debe revisar la devolución; no es automática.");
        reservaRepository.save(r);
    }
}
