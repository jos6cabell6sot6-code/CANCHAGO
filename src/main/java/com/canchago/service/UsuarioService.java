package com.canchago.service;

import com.canchago.dto.UsuarioDTO;
import com.canchago.model.Usuario;
import com.canchago.repository.UsuarioRepository;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class UsuarioService {

    private final UsuarioRepository usuarioRepository;

    public UsuarioService(UsuarioRepository usuarioRepository) {
        this.usuarioRepository = usuarioRepository;
    }

    public List<Usuario> listarTodos() {
        return usuarioRepository.findAll();
    }

    public Optional<Usuario> buscarPorId(Long id) {
        return usuarioRepository.findById(id);
    }

    public Optional<Usuario> buscarPorDni(String dni) {
        return usuarioRepository.findByDni(dni);
    }

    public Optional<Usuario> buscarPorEmail(String email) {
        return usuarioRepository.findByEmail(email);
    }

    public Usuario registrarUsuario(UsuarioDTO usuarioDTO) {
        if (usuarioRepository.existsByDni(usuarioDTO.getDni())) {
            throw new RuntimeException("El DNI ya esta registrado");
        }

        if (usuarioRepository.existsByEmail(usuarioDTO.getEmail())) {
            throw new RuntimeException("El email ya esta registrado");
        }

        Usuario usuario = new Usuario();
        usuario.setDni(usuarioDTO.getDni());
        usuario.setNombres(usuarioDTO.getNombres().toUpperCase());
        usuario.setApellidos(usuarioDTO.getApellidos().toUpperCase());
        usuario.setEmail(usuarioDTO.getEmail());
        usuario.setTelefono(usuarioDTO.getTelefono());
        usuario.setPassword(usuarioDTO.getPassword());
        if (usuarioDTO.getRol() != null && !usuarioDTO.getRol().isEmpty()) {
            try {
                usuario.setRol(Usuario.RolUsuario.valueOf(usuarioDTO.getRol().toUpperCase()));
            } catch (IllegalArgumentException e) {
                usuario.setRol(Usuario.RolUsuario.CLIENTE);
            }
        } else {
            usuario.setRol(Usuario.RolUsuario.CLIENTE);
        }
        usuario.setActivo(true);

        return usuarioRepository.save(usuario);
    }

    public Usuario actualizarUsuario(Long id, Usuario usuarioActualizado) {
        Usuario usuario = usuarioRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Usuario no encontrado"));

        usuario.setNombres(usuarioActualizado.getNombres());
        usuario.setApellidos(usuarioActualizado.getApellidos());
        usuario.setEmail(usuarioActualizado.getEmail());
        usuario.setTelefono(usuarioActualizado.getTelefono());
        usuario.setFechaNacimiento(usuarioActualizado.getFechaNacimiento());

        if (usuarioActualizado.getPassword() != null && !usuarioActualizado.getPassword().isEmpty()) {
            usuario.setPassword(usuarioActualizado.getPassword());
        }

        return usuarioRepository.save(usuario);
    }

    public void desactivarUsuario(Long id) {
        Usuario usuario = usuarioRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Usuario no encontrado"));
        usuario.setActivo(false);
        usuarioRepository.save(usuario);
    }

    public void activarUsuario(Long id) {
        Usuario usuario = usuarioRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Usuario no encontrado"));
        usuario.setActivo(true);
        usuarioRepository.save(usuario);
    }
}