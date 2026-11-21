    package com.canchago.factura.model;
    import java.math.BigDecimal;
    import java.time.LocalDateTime;

    import com.canchago.model.Reserva;

    import jakarta.persistence.Column;
    import jakarta.persistence.Entity;
    import jakarta.persistence.GeneratedValue;
    import jakarta.persistence.GenerationType;
    import jakarta.persistence.Id;
    import jakarta.persistence.JoinColumn;
    import jakarta.persistence.ManyToOne;
    import jakarta.persistence.Table;

    @Entity
    @Table(name = "factura")
    public class Factura {

        @Id
        @GeneratedValue(strategy = GenerationType.IDENTITY)
        private Integer id;

        @Column(nullable = false, unique = true)
        private String numero;

        @Column(nullable = false)
        private LocalDateTime fecha;

        @Column(nullable = false)
        private String cliente;

        @Column(name = "dni_ruc", nullable = false)
        private String dniRuc;

        @Column(nullable = false)
        private BigDecimal subtotal;

        @Column(nullable = false)
        private BigDecimal igv;

        @Column(nullable = false)
        private BigDecimal total;
        
        @Column(nullable = false)
    private String estado;

        @Column(name = "codigo_verificacion", unique = true)
    private String codigoVerificacion;

    @Column(name = "tipo_comprobante", nullable = false)
private String tipoComprobante;

        @ManyToOne
    @JoinColumn(name = "reserva_id", nullable = false)
    private Reserva reserva;

        public Factura() {
        }

        public Integer getId() {
            return id;
        }

        public void setId(Integer id) {
            this.id = id;
        }

        public String getNumero() {
            return numero;
        }

        public void setNumero(String numero) {
            this.numero = numero;
        }

        public LocalDateTime getFecha() {
            return fecha;
        }

        public void setFecha(LocalDateTime fecha) {
            this.fecha = fecha;
        }

        public String getCliente() {
            return cliente;
        }

        public void setCliente(String cliente) {
            this.cliente = cliente;
        }

        public String getDniRuc() {
            return dniRuc;
        }

        public void setDniRuc(String dniRuc) {
            this.dniRuc = dniRuc;
        }

        public BigDecimal getSubtotal() {
            return subtotal;
        }

        public void setSubtotal(BigDecimal subtotal) {
            this.subtotal = subtotal;
        }

        public BigDecimal getIgv() {
            return igv;
        }

        public void setIgv(BigDecimal igv) {
            this.igv = igv;
        }

        public BigDecimal getTotal() {
            return total;
        }

        public void setTotal(BigDecimal total) {
            this.total = total;
        }

        public String getEstado() {
            return estado;
        }

        public void setEstado(String estado) {
            this.estado = estado;
        }
        public Reserva getReserva() {
        return reserva;
    }

    public void setReserva(Reserva reserva) {
        this.reserva = reserva;
    }
    public String getCodigoVerificacion() {
        return codigoVerificacion;
    }

    public void setCodigoVerificacion(String codigoVerificacion) {
        this.codigoVerificacion = codigoVerificacion;
    }
    public String getTipoComprobante() {
    return tipoComprobante;
}

public void setTipoComprobante(String tipoComprobante) {
    this.tipoComprobante = tipoComprobante;
}
    }