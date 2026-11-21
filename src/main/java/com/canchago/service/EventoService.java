package com.canchago.service;

import com.canchago.model.Evento;
import com.canchago.repository.EventoRepository;
import org.springframework.stereotype.Service;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Service
public class EventoService {
    
    private final EventoRepository eventoRepository;
    
    public EventoService(EventoRepository eventoRepository) {
        this.eventoRepository = eventoRepository;
    }
    
    public List<Evento> listarTodos() {
        return eventoRepository.findAll();
    }
    
    public Optional<Evento> buscarPorId(Long id) {
        return eventoRepository.findById(id);
    }
    
    public Evento guardarEvento(Evento evento) {
        return eventoRepository.save(evento);
    }
    
    public void eliminarEvento(Long id) {
        eventoRepository.deleteById(id);
    }
    
    public List<Evento> listarProximos() {
        return eventoRepository.findByFechaEventoAfter(LocalDate.now());
    }
}