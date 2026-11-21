package com.canchago.service;

import com.canchago.model.Resena;
import com.canchago.repository.ResenaRepository;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class ResenaService {
    
    private final ResenaRepository resenaRepository;
    
    public ResenaService(ResenaRepository resenaRepository) {
        this.resenaRepository = resenaRepository;
    }
    
    public List<Resena> listarTodas() {
        return resenaRepository.findAll();
    }
    
    public Optional<Resena> buscarPorId(Long id) {
        return resenaRepository.findById(id);
    }
    
    public Resena guardarResena(Resena resena) {
        return resenaRepository.save(resena);
    }
    
    public List<Resena> listarPorCancha(Long canchaId) {
        return resenaRepository.findByCanchaId(canchaId);
    }
    
    public double calcularPromedioCalificaciones(Long canchaId) {
        List<Resena> resenas = resenaRepository.findByCanchaId(canchaId);
        if (resenas.isEmpty()) return 0;
        
        double suma = resenas.stream().mapToInt(Resena::getCalificacion).sum();
        return suma / resenas.size();
    }
}