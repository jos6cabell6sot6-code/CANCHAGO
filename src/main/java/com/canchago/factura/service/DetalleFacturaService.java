package com.canchago.factura.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.canchago.factura.model.DetalleFactura;
import com.canchago.factura.repository.DetalleFacturaRepository;

@Service
public class DetalleFacturaService {

    private final DetalleFacturaRepository repository;

    public DetalleFacturaService(DetalleFacturaRepository repository) {
        this.repository = repository;
    }

    public DetalleFactura guardar(DetalleFactura detalle) {
        return repository.save(detalle);
    }

    public List<DetalleFactura> listar() {
        return repository.findAll();
    }

}