package com.canchago.factura.service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.canchago.factura.model.Factura;
import com.canchago.factura.repository.FacturaRepository;

@Service
public class FacturaService {
    

    @Autowired
    private FacturaRepository facturaRepository;

    public List<Factura> listarFacturas() {
        return facturaRepository.findAll();
    }

    public Optional<Factura> buscarPorId(Integer id) {
        return facturaRepository.findById(id);
    }

    public Factura guardar(Factura factura) {

        if (factura.getFecha() == null) {
            factura.setFecha(LocalDateTime.now());
        }

        if (factura.getEstado() == null) {
            factura.setEstado("GENERADA");
        }

        return facturaRepository.save(factura);
    }

    public void eliminar(Integer id) {
        facturaRepository.deleteById(id);
    }

    public String generarNumeroFactura() {

        long cantidad = facturaRepository.count() + 1;

        return String.format("F001-%06d", cantidad);
    }
public String generarCodigoVerificacion() {

    String fecha = LocalDate.now().toString().replace("-", "");

    String codigo = UUID.randomUUID()
            .toString()
            .substring(0,8)
            .toUpperCase();

    return "SR-" + fecha + "-" + codigo;
}
}
