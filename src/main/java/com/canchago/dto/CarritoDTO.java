package com.canchago.dto;

import java.util.List;

public class CarritoDTO {
    private String modalidad;
    private Long reservaId;
    private List<ItemCarritoDTO> items;
    private String claveOperacion;
    private String metodoCaja;
    public String getMetodoCaja() { return metodoCaja; }
    public void setMetodoCaja(String metodoCaja) { this.metodoCaja = metodoCaja; }
    public String getClaveOperacion() { return claveOperacion; }
    public void setClaveOperacion(String claveOperacion) { this.claveOperacion = claveOperacion; }

    public String getModalidad() { return modalidad; }
    public void setModalidad(String modalidad) { this.modalidad = modalidad; }
    public Long getReservaId() { return reservaId; }
    public void setReservaId(Long reservaId) { this.reservaId = reservaId; }
    public List<ItemCarritoDTO> getItems() { return items; }
    public void setItems(List<ItemCarritoDTO> items) { this.items = items; }
}
