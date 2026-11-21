package com.canchago.repository;

import com.canchago.model.GrupoMiembro;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface GrupoMiembroRepository extends JpaRepository<GrupoMiembro, Long> {
    List<GrupoMiembro> findByUsuarioId(Long usuarioId);
    List<GrupoMiembro> findByGrupoId(Long grupoId);
}