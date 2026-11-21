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
        Venta venta = new Venta();
        venta.setModalidad(Venta.ModalidadVenta.valueOf(carrito.getModalidad()));
        venta.setFechaVenta(LocalDateTime.now());
        
        if (venta.getModalidad() == Venta.ModalidadVenta.CARGADA_A_CANCHA) {
            Reserva reserva = reservaRepository.findById(carrito.getReservaId())
                    .orElseThrow(() -> new RuntimeException("Reserva no encontrada"));
            venta.setReserva(reserva);
            venta.setEstado(Venta.EstadoVenta.PENDIENTE_PAGO);
        } else {
            venta.setEstado(Venta.EstadoVenta.PAGADA);
        }

        BigDecimal totalVenta = BigDecimal.ZERO;

        for (ItemCarritoDTO itemDTO : carrito.getItems()) {
            Producto producto = productoRepository.findById(itemDTO.getProductoId())
                    .orElseThrow(() -> new RuntimeException("Producto no encontrado"));

            if (producto.getStock() < itemDTO.getCantidad()) {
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
