package com.canchago.model;

import jakarta.persistence.*;
import java.io.Serializable;
import java.time.LocalDateTime;
import java.util.Objects;

@Entity
@Table(name = "grupo_miembros")
@IdClass(GrupoMiembroId.class)
public class GrupoMiembro {
    
    @Id
    @ManyToOne
    @JoinColumn(name = "grupo_id", nullable = false)
    private Grupo grupo;
    
    @Id
    @ManyToOne
    @JoinColumn(name = "usuario_id", nullable = false)
    private Usuario usuario;
    
    @Enumerated(EnumType.STRING)
    private RolMiembro rol = RolMiembro.MIEMBRO;
    
    private LocalDateTime fechaIngreso = LocalDateTime.now();
    
    public enum RolMiembro {
        ADMIN, MIEMBRO
    }
    
    // Getters y Setters
    public Grupo getGrupo() { return grupo; }
    public void setGrupo(Grupo grupo) { this.grupo = grupo; }
    public Usuario getUsuario() { return usuario; }
    public void setUsuario(Usuario usuario) { this.usuario = usuario; }
    public RolMiembro getRol() { return rol; }
    public void setRol(RolMiembro rol) { this.rol = rol; }
    public LocalDateTime getFechaIngreso() { return fechaIngreso; }
    public void setFechaIngreso(LocalDateTime fechaIngreso) { this.fechaIngreso = fechaIngreso; }
}

// Clase para la clave primaria compuesta
class GrupoMiembroId implements Serializable {
    private Long grupo;
    private Long usuario;
    
    public GrupoMiembroId() {}
    
    public GrupoMiembroId(Long grupo, Long usuario) {
        this.grupo = grupo;
        this.usuario = usuario;
    }
    
    public Long getGrupo() { return grupo; }
    public void setGrupo(Long grupo) { this.grupo = grupo; }
    public Long getUsuario() { return usuario; }
    public void setUsuario(Long usuario) { this.usuario = usuario; }
    
    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        GrupoMiembroId that = (GrupoMiembroId) o;
        return Objects.equals(grupo, that.grupo) && Objects.equals(usuario, that.usuario);
    }
    
    @Override
    public int hashCode() {
        return Objects.hash(grupo, usuario);
    }
}