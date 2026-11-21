
package com.canchago.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.canchago.model.Cancha;

@Repository
public interface CanchaRepository extends JpaRepository<Cancha, Long> {

    // Buscar canchas por tipo de deporte
    List<Cancha> findByTipo(String tipo);

    // Buscar canchas por estado
    List<Cancha> findByEstado(Cancha.EstadoCancha estado);

    // Buscar canchas disponibles pertenecientes a una sede
    List<Cancha> findBySede_IdAndEstado(
            Long sedeId,
            Cancha.EstadoCancha estado
    );

    // Consulta JPQL existente
    @Query("SELECT c FROM Cancha c WHERE c.tipo = :tipo")
    List<Cancha> buscarPorTipoJPQL(@Param("tipo") String tipo);
}
