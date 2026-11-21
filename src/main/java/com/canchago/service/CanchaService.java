
package com.canchago.service;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.canchago.model.Cancha;
import com.canchago.repository.CanchaRepository;

@Service
public class CanchaService {

    private final CanchaRepository canchaRepository;

    public CanchaService(CanchaRepository canchaRepository) {
        this.canchaRepository = canchaRepository;
    }

    // Listar todas las canchas
    public List<Cancha> listarTodas() {
        return canchaRepository.findAll();
    }

    // Buscar cancha por ID
    public Optional<Cancha> buscarPorId(Long id) {
        return canchaRepository.findById(id);
    }

    // Registrar cancha
    public Cancha guardarCancha(Cancha cancha) {
        return canchaRepository.save(cancha);
    }

    // Actualizar cancha
    public Cancha actualizarCancha(Long id, Cancha canchaActualizada) {

        Cancha cancha = canchaRepository.findById(id)
                .orElseThrow(() ->
                        new RuntimeException("Cancha no encontrada"));

        cancha.setNombre(canchaActualizada.getNombre());
        cancha.setTipo(canchaActualizada.getTipo());
        cancha.setDescripcion(canchaActualizada.getDescripcion());
        cancha.setPrecioHora(canchaActualizada.getPrecioHora());
        cancha.setImagenUrl(canchaActualizada.getImagenUrl());
        cancha.setCapacidad(canchaActualizada.getCapacidad());
        cancha.setEstado(canchaActualizada.getEstado());
        cancha.setSede(canchaActualizada.getSede());

        return canchaRepository.save(cancha);
    }

    // Eliminar cancha
    public void eliminarCancha(Long id) {
        canchaRepository.deleteById(id);
    }

    // Buscar por tipo
    public List<Cancha> buscarPorTipo(String tipo) {
        return canchaRepository.findByTipo(tipo);
    }

    // Listar canchas disponibles
    public List<Cancha> listarDisponibles() {
        return canchaRepository.findByEstado(
                Cancha.EstadoCancha.DISPONIBLE
        );
    }

    // Listar canchas por estado
    public List<Cancha> listarPorEstado(
            Cancha.EstadoCancha estado) {

        return canchaRepository.findByEstado(estado);
    }

    // NUEVO: Listar canchas disponibles de una sede
    public List<Cancha> listarDisponiblesPorSede(Long sedeId) {

        if (sedeId == null) {
            throw new IllegalArgumentException(
                    "Debes seleccionar una sede."
            );
        }

        return canchaRepository.findBySede_IdAndEstado(
                sedeId,
                Cancha.EstadoCancha.DISPONIBLE
        );
    }
}
