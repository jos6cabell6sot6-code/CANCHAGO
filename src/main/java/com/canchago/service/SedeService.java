
package com.canchago.service;

import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.canchago.model.Sede;
import com.canchago.repository.SedeRepository;

@Service
@Transactional
public class SedeService {

    private final SedeRepository sedeRepository;

    public SedeService(SedeRepository sedeRepository) {
        this.sedeRepository = sedeRepository;
    }

    // Listar todas las sedes
    @Transactional(readOnly = true)
    public List<Sede> listarTodas() {
        return sedeRepository.findAll();
    }

    // Listar sedes activas
    @Transactional(readOnly = true)
    public List<Sede> listarActivas() {
        return sedeRepository.findByEstado(Sede.EstadoSede.ACTIVA);
    }

    // Buscar sede por ID
    @Transactional(readOnly = true)
    public Sede buscarPorId(Long id) {
        return sedeRepository.findById(id)
                .orElseThrow(() ->
                        new RuntimeException("No se encontró la sede con ID: " + id));
    }

    // Registrar una nueva sede
    public Sede guardarSede(Sede sede) {

        validarDatos(sede);

        if (sedeRepository.existsByNombreIgnoreCase(
                sede.getNombre().trim())) {
            throw new RuntimeException(
                    "Ya existe una sede con ese nombre");
        }

        sede.setNombre(sede.getNombre().trim());
        sede.setDireccion(sede.getDireccion().trim());

        if (sede.getEstado() == null) {
            sede.setEstado(Sede.EstadoSede.ACTIVA);
        }

        return sedeRepository.save(sede);
    }

    // Actualizar una sede existente
    public Sede actualizarSede(Long id, Sede datosActualizados) {

        validarDatos(datosActualizados);

        Sede sede = buscarPorId(id);

        String nuevoNombre = datosActualizados.getNombre().trim();

        if (sedeRepository.existsByNombreIgnoreCaseAndIdNot(
                nuevoNombre, id)) {
            throw new RuntimeException(
                    "Ya existe otra sede con ese nombre");
        }

        sede.setNombre(nuevoNombre);
        sede.setDireccion(datosActualizados.getDireccion().trim());
        sede.setTelefono(datosActualizados.getTelefono());
        sede.setCorreo(datosActualizados.getCorreo());
        sede.setDescripcion(datosActualizados.getDescripcion());

        if (datosActualizados.getEstado() != null) {
            sede.setEstado(datosActualizados.getEstado());
        }

        return sedeRepository.save(sede);
    }

    // Cambiar estado de una sede
    public Sede cambiarEstado(Long id, Sede.EstadoSede estado) {

        if (estado == null) {
            throw new RuntimeException("El estado no puede estar vacío");
        }

        Sede sede = buscarPorId(id);
        sede.setEstado(estado);

        return sedeRepository.save(sede);
    }

    // Eliminar una sede
    public void eliminarSede(Long id) {

        Sede sede = buscarPorId(id);

        if (sede.getCanchas() != null &&
                !sede.getCanchas().isEmpty()) {
            throw new RuntimeException(
                    "No se puede eliminar la sede porque tiene canchas asociadas");
        }

        sedeRepository.delete(sede);
    }

    // Validar datos obligatorios
    private void validarDatos(Sede sede) {

        if (sede == null) {
            throw new RuntimeException("Los datos de la sede son obligatorios");
        }

        if (sede.getNombre() == null ||
                sede.getNombre().trim().isEmpty()) {
            throw new RuntimeException("El nombre de la sede es obligatorio");
        }

        if (sede.getDireccion() == null ||
                sede.getDireccion().trim().isEmpty()) {
            throw new RuntimeException("La dirección de la sede es obligatoria");
        }
    }
}
