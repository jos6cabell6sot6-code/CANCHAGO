
package com.canchago.model;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "reservas", indexes = {
    @Index(name = "ix_reserva_cancha_dia_hora", columnList = "cancha_id,fecha_reserva,hora_inicio"),
    @Index(name = "ix_reserva_estado_fecha", columnList = "estado,fecha_reserva")
})
public class Reserva {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "usuario_id", nullable = false)
    private Usuario usuario;

    // En mostrador, usuario es el operador que registró la reserva, no el cliente.
    @Column(name = "cliente_presencial", length = 120)
    private String clientePresencial;

    @Column(name = "telefono_presencial", length = 25)
    private String telefonoPresencial;

    public String getClientePresencial() { return clientePresencial; }
    public void setClientePresencial(String nombre) { clientePresencial = nombre; }
    public String getTelefonoPresencial() { return telefonoPresencial; }
    public void setTelefonoPresencial(String telefono) { telefonoPresencial = telefono; }
    public boolean isPresencial() { return clientePresencial != null; }
    @Column(name = "vence_en")
    private LocalDateTime venceEn;
    @Enumerated(EnumType.STRING)
    @Column(name = "tipo_comprobante", length = 12)
    private TipoComprobante tipoComprobante;
    @Column(name = "anulacion_forzada")
    private Boolean anulacionForzada;
    @Column(name = "anulada_en")
    private LocalDateTime anuladaEn;
    @Column(name = "motivo_anulacion", length = 250)
    private String motivoAnulacion;
    @Column(name = "asistencia", length = 20)
    @Enumerated(EnumType.STRING)
    private Asistencia asistencia;
    @ElementCollection
    @CollectionTable(name = "reserva_historial", joinColumns = @JoinColumn(name = "reserva_id"))
    @OrderColumn(name = "orden")
    @Column(name = "detalle", length = 500)
    private List<String> historial = new ArrayList<>();

    public enum Asistencia { PRESENTE, NO_ASISTIO }
    public enum TipoComprobante { BOLETA, FACTURA }
    public TipoComprobante getTipoComprobante() { return tipoComprobante; }
    public void elegirComprobante(TipoComprobante tipo) {
        if (tipo == null) throw new IllegalArgumentException("Elige boleta o factura.");
        if (!isActiva() && tipoComprobante != tipo) throw new IllegalArgumentException("Esta reserva no admite una nueva elección.");
        if (tipoComprobante != null && tipoComprobante != tipo)
            throw new IllegalArgumentException("Ya elegiste un comprobante para esta reserva.");
        tipoComprobante = tipo;
    }
    public static LocalDateTime ahora() { return LocalDateTime.now(java.time.ZoneId.of("America/Lima")); }
    public LocalDateTime getVenceEn() { return venceEn; }
    public void setVenceEn(LocalDateTime valor) { venceEn = valor; }
    public LocalDateTime getAnuladaEn() { return anuladaEn; }
    public String getMotivoAnulacion() { return motivoAnulacion; }
    public boolean isAnulacionForzada() { return Boolean.TRUE.equals(anulacionForzada); }
    public Asistencia getAsistencia() { return asistencia; }
    public void setAsistencia(Asistencia valor) { asistencia = valor; }
    public List<String> getHistorial() { return historial; }
    public void registrarEvento(String mensaje) { historial.add(ahora().withNano(0) + " · " + mensaje); }
    public void cancelar(LocalDateTime momento, boolean forzada, String motivo) {
        estado = EstadoReserva.ANULADA;
        anuladaEn = momento;
        anulacionForzada = forzada;
        motivoAnulacion = motivo;
        venceEn = null;
    }
    public LocalDateTime getLimiteCambios() { return fechaReserva.atTime(horaInicio).minusHours(6); }
    public boolean permiteCambios(LocalDateTime momento) {
        return (estado == EstadoReserva.PENDIENTE || estado == EstadoReserva.CONFIRMADA)
                && (venceEn == null || venceEn.isAfter(momento)) && !momento.isAfter(getLimiteCambios());
    }
    public boolean isCambiosCliente() { return permiteCambios(ahora()); }
    public boolean isVencida() { return venceEn != null && !venceEn.isAfter(ahora()); }
    public boolean isAnulada() { return estado == EstadoReserva.ANULADA; }
    public boolean isActiva() { return !isAnulada() && !isVencida(); }
    public BigDecimal getAdelantoMinimo() {
        return montoTotal.multiply(new BigDecimal("0.50")).setScale(2, RoundingMode.UP);
    }
    public BigDecimal getAbonado() {
        return pagos.stream().filter(p -> p.getEstado() == Pago.EstadoPago.COMPLETADO && p.getMonto() != null)
                .map(Pago::getMonto).reduce(BigDecimal.ZERO, BigDecimal::add);
    }
    public boolean isConAbono() { return getAbonado().signum() > 0; }
    public BigDecimal getSaldoAlquiler() { return montoTotal.subtract(getAbonado()).max(BigDecimal.ZERO); }
    public boolean isCobrada() { return montoTotal != null && getSaldoAlquiler().signum() == 0; }
    public boolean isPuedeAnularAdmin() { return isActiva() && fechaReserva.atTime(horaFin).isAfter(ahora()); }
    public boolean isPuedeAsistencia() {
        return isActiva() && estado == EstadoReserva.CONFIRMADA && asistencia == null
                && !ahora().isBefore(fechaReserva.atTime(horaInicio));
    }
    public String getEstadoVisible() { return etiquetaEn(ahora()); }
    public String getEstiloEstado() { return faseEn(ahora()).toLowerCase(java.util.Locale.ROOT); }
    public String etiquetaEn(LocalDateTime momento) {
        String etapa = faseEn(momento);
        if ("ANULADO".equals(etapa)) return isAnulacionForzada() ? "ANULACIÓN FORZADA" : etapa;
        if ("VENCIDO".equals(etapa)) return "PLAZO DE PAGO VENCIDO";
        if ("PENDIENTE".equals(etapa)) return "PENDIENTE DE ADELANTO";
        if (isCobrada()) return etapa;
        var pct = getAbonado().multiply(BigDecimal.valueOf(100)).divide(montoTotal, 0, RoundingMode.DOWN);
        return etapa + " CON EL " + pct + "%";
    }
    private String faseEn(LocalDateTime momento) {
        if (isAnulada()) return "ANULADO";
        if (venceEn != null && !venceEn.isAfter(momento)) return "VENCIDO";
        if (estado == EstadoReserva.PENDIENTE) return "PENDIENTE";
        if (estado == EstadoReserva.FINALIZADA || !momento.isBefore(fechaReserva.atTime(horaFin))) return "FINALIZADO";
        return momento.isBefore(fechaReserva.atTime(horaInicio)) ? "SEPARADO" : "JUGANDO";
    }
    public boolean isGestionableEnAgenda() {
        return !isVencida() && (estado == EstadoReserva.PENDIENTE || estado == EstadoReserva.CONFIRMADA)
                && !fechaReserva.atTime(horaInicio).isBefore(
                        LocalDateTime.now(java.time.ZoneId.of("America/Lima")).truncatedTo(java.time.temporal.ChronoUnit.MINUTES));
    }
    public String getNombreCliente() {
        return isPresencial() ? clientePresencial : usuario.getNombreCompleto();
    }

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "cancha_id", nullable = false)
    private Cancha cancha;

    @Column(name = "fecha_reserva", nullable = false)
    private LocalDate fechaReserva;

    @Column(name = "hora_inicio", nullable = false)
    private LocalTime horaInicio;

    @Column(nullable = false)
    private LocalTime horaFin;

    @Column(nullable = false, precision = 10, scale = 2)
    private BigDecimal montoTotal;

    @Column(name = "tarifa_hora", precision = 10, scale = 2)
    private BigDecimal tarifaHora;

    public BigDecimal getTarifaHora() { return tarifaHora; }
    public void setTarifaHora(BigDecimal tarifaHora) { this.tarifaHora = tarifaHora; }

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private EstadoReserva estado = EstadoReserva.PENDIENTE;

    private LocalDateTime fechaCreacion = LocalDateTime.now();

    @OneToMany(
        mappedBy = "reserva",
        cascade = CascadeType.ALL,
        fetch = FetchType.LAZY
    )
    @OrderBy("id ASC")
    private List<Pago> pagos = new ArrayList<>();

    public enum EstadoReserva {
        PENDIENTE,
        CONFIRMADA,
        FINALIZADA,
        ANULADA
    }

    // Getters y Setters

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Usuario getUsuario() {
        return usuario;
    }

    public void setUsuario(Usuario usuario) {
        this.usuario = usuario;
    }

    public Cancha getCancha() {
        return cancha;
    }

    public void setCancha(Cancha cancha) {
        this.cancha = cancha;
    }

    public LocalDate getFechaReserva() {
        return fechaReserva;
    }

    public void setFechaReserva(LocalDate fechaReserva) {
        this.fechaReserva = fechaReserva;
    }

    public LocalTime getHoraInicio() {
        return horaInicio;
    }

    public void setHoraInicio(LocalTime horaInicio) {
        this.horaInicio = horaInicio;
    }

    public LocalTime getHoraFin() {
        return horaFin;
    }

    public void setHoraFin(LocalTime horaFin) {
        this.horaFin = horaFin;
    }

    public BigDecimal getMontoTotal() {
        return montoTotal;
    }

    public void setMontoTotal(BigDecimal montoTotal) {
        this.montoTotal = montoTotal;
    }

    public EstadoReserva getEstado() {
        return estado;
    }

    public void setEstado(EstadoReserva estado) {
        this.estado = estado;
    }

    public LocalDateTime getFechaCreacion() {
        return fechaCreacion;
    }

    public void setFechaCreacion(LocalDateTime fechaCreacion) {
        this.fechaCreacion = fechaCreacion;
    }

    public List<Pago> getPagos() { return pagos; }
}
