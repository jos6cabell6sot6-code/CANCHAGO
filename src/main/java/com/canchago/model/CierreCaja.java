package com.canchago.model;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.*;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "cierres_caja", uniqueConstraints = @UniqueConstraint(columnNames = {"operador_id", "fecha_turno"}))
public class CierreCaja {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "operador_id", nullable = false)
    private Usuario operador;
    @Column(name = "fecha_turno", nullable = false)
    private LocalDate fechaTurno;
    @Column(name = "cerrado_en", nullable = false)
    private LocalDateTime cerradoEn;
    @Column(name = "sin_medio", precision = 14, scale = 2, nullable = false)
    private BigDecimal sinMedio;
    @ElementCollection(fetch = FetchType.LAZY)
    @CollectionTable(name = "cierre_caja_detalles", joinColumns = @JoinColumn(name = "cierre_id"))
    @OrderColumn(name = "orden")
    private List<Detalle> detalles = new ArrayList<>();

    protected CierreCaja() {}
    public CierreCaja(Usuario operador, LocalDate dia, LocalDateTime cierre, BigDecimal sinMedio, List<Detalle> detalles) {
        this.operador = operador; this.fechaTurno = dia; this.cerradoEn = cierre; this.sinMedio = sinMedio;
        this.detalles.addAll(detalles);
    }
    public LocalDateTime getCerradoEn() { return cerradoEn; }
    public BigDecimal getSinMedio() { return sinMedio; }
    public List<Detalle> getDetalles() { return detalles; }

    @Embeddable
    public static class Detalle {
        @Enumerated(EnumType.STRING) @Column(nullable = false, length = 20)
        private MetodoCaja metodo;
        @Column(nullable = false, precision = 14, scale = 2)
        private BigDecimal registrado;
        @Column(nullable = false, precision = 14, scale = 2)
        private BigDecimal declarado;
        protected Detalle() {}
        public Detalle(MetodoCaja metodo, BigDecimal registrado, BigDecimal declarado) {
            this.metodo = metodo; this.registrado = registrado; this.declarado = declarado;
        }
        public MetodoCaja getMetodo() { return metodo; }
        public BigDecimal getRegistrado() { return registrado; }
        public BigDecimal getDeclarado() { return declarado; }
        public BigDecimal getDiferencia() { return declarado.subtract(registrado); }
    }
}
