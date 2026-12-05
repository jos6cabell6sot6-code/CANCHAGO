package com.canchago.service;

import com.canchago.dto.CarritoDTO;
import com.canchago.dto.ItemCarritoDTO;
import com.canchago.model.Producto;
import com.canchago.model.Reserva;
import com.canchago.model.Venta;
import com.canchago.model.VentaDetalle;
import com.canchago.repository.ProductoRepository;
import com.canchago.repository.ReservaRepository;
import com.canchago.repository.VentaRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Isolation;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Service
public class VentaService {

    private final VentaRepository ventaRepository;
    private final ProductoRepository productoRepository;
    private final ReservaRepository reservaRepository;

    public VentaService(VentaRepository ventaRepository, ProductoRepository productoRepository, ReservaRepository reservaRepository) {
        this.ventaRepository = ventaRepository;
        this.productoRepository = productoRepository;
        this.reservaRepository = reservaRepository;
    }

    @Transactional(isolation = Isolation.SERIALIZABLE)
    public Venta procesarVenta(CarritoDTO carrito) {
        return procesarVenta(carrito, null);
    }

    @Transactional(isolation = Isolation.SERIALIZABLE)
    public Venta procesarVenta(CarritoDTO carrito, com.canchago.model.Usuario operador) {
        if (carrito.getClaveOperacion() == null || carrito.getClaveOperacion().length() != 36) {
            throw new IllegalArgumentException("Falta el identificador de la operación");
        }
        java.util.UUID.fromString(carrito.getClaveOperacion());
        if (operador != null) operador.exigirCancha(operador.getCanchaAsignada() == null ? null : operador.getCanchaAsignada().getId());
        Venta anterior = ventaRepository.findByClaveOperacion(carrito.getClaveOperacion()).orElse(null);
        if (anterior != null) {
            if (operador != null && (anterior.getOperador() == null || !operador.getId().equals(anterior.getOperador().getId()))) {
                throw new IllegalArgumentException("No se pudo finalizar esta operación. Actualiza el punto de venta.");
            }
            if (operador != null && anterior.getReserva() != null) operador.exigirCancha(anterior.getReserva().getCancha().getId());
            return anterior;
        }
        if (carrito.getItems() == null || carrito.getItems().isEmpty() || carrito.getItems().size() > 100) {
            throw new IllegalArgumentException("Agrega productos al carrito");
        }
        Venta venta = new Venta();
        venta.setOperador(operador);
        venta.setClaveOperacion(carrito.getClaveOperacion());
        venta.setModalidad(Venta.ModalidadVenta.valueOf(carrito.getModalidad()));
        venta.setFechaVenta(LocalDateTime.now(java.time.ZoneId.of("America/Lima")));
        
        if (venta.getModalidad() == Venta.ModalidadVenta.CARGADA_A_CANCHA) {
            if (carrito.getReservaId() == null) throw new IllegalArgumentException("Selecciona una reserva");
            Reserva reserva = reservaRepository.bloquear(carrito.getReservaId())
                    .orElseThrow(() -> new RuntimeException("Reserva no encontrada"));
            if (operador != null) operador.exigirCancha(reserva.getCancha().getId());
            if (reserva.getFechaReserva().isBefore(java.time.LocalDate.now(java.time.ZoneId.of("America/Lima")))
                || (reserva.getEstado() != Reserva.EstadoReserva.PENDIENTE && reserva.getEstado() != Reserva.EstadoReserva.CONFIRMADA)
                || reserva.getVenceEn() != null || !reserva.isActiva() || reserva.isCobrada() || reserva.getAsistencia() == Reserva.Asistencia.NO_ASISTIO) {
                throw new IllegalArgumentException("La reserva ya está cerrada, pagada o no está disponible para cargos");
            }
            venta.setReserva(reserva);
            venta.setEstado(Venta.EstadoVenta.PENDIENTE_PAGO);
        } else {
            venta.setEstado(Venta.EstadoVenta.PAGADA);
            if (operador != null || carrito.getMetodoCaja() != null) {
                venta.setMetodoCaja(com.canchago.model.MetodoCaja.exigir(carrito.getMetodoCaja()));
            }
            venta.setFechaCobro(venta.getFechaVenta());
        }

        BigDecimal totalVenta = BigDecimal.ZERO;

        for (ItemCarritoDTO itemDTO : carrito.getItems()) {
            if (itemDTO == null || itemDTO.getProductoId() == null || itemDTO.getCantidad() == null
                    || itemDTO.getCantidad() <= 0 || itemDTO.getCantidad() > 999) {
                throw new IllegalArgumentException("Cantidad de producto inválida");
            }
            Producto producto = productoRepository.findById(itemDTO.getProductoId())
                    .orElseThrow(() -> new RuntimeException("Producto no encontrado"));

            if (!Boolean.TRUE.equals(producto.getEstado()) || producto.getStock() < itemDTO.getCantidad()) {
                throw new RuntimeException("Stock insuficiente para: " + producto.getNombre());
            }

            // Descontar stock
            producto.setStock(producto.getStock() - itemDTO.getCantidad());
            productoRepository.save(producto);

            // Crear detalle
            VentaDetalle detalle = new VentaDetalle();
            detalle.setProducto(producto);
            detalle.setCantidad(itemDTO.getCantidad());
            detalle.setPrecioUnitario(producto.getPrecio());
            
            BigDecimal subtotal = producto.getPrecio().multiply(BigDecimal.valueOf(itemDTO.getCantidad()));
            detalle.setSubtotal(subtotal);
            
            totalVenta = totalVenta.add(subtotal);
            venta.addDetalle(detalle);
        }

        venta.setTotal(totalVenta);
        return ventaRepository.save(venta);
    }
}
