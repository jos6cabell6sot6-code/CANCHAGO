package com.canchago.model;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "demo_cargas")
public class DemoCarga {
    @Id
    private String version;

    protected DemoCarga() {}
    public DemoCarga(String version) { this.version = version; }
}
