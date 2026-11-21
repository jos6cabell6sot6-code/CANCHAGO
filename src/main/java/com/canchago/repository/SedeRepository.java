
package com.canchago.repository;

import com.canchago.model.Sede;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface SedeRepository extends JpaRepository<Sede, Long> {

    // Buscar sedes por estado
    List<Sede> findByEstado(Sede.EstadoSede estado);

    // Verificar si ya existe una sede con ese nombre
    boolean existsByNombreIgnoreCase(String nombre);

    // Verificar si existe otra sede con el mismo nombre,
    // excluyendo el ID de la sede que se está actualizando
    boolean existsByNombreIgnoreCaseAndIdNot(String nombre, Long id);

    // Buscar sedes por nombre
    List<Sede> findByNombreContainingIgnoreCase(String nombre);
}
