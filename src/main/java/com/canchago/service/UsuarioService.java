package com.canchago.service;

import com.canchago.dto.UsuarioDTO;
import com.canchago.model.Usuario;
import com.canchago.repository.UsuarioRepository;
import org.springframework.stereotype.Service;
import org.springframework.security.crypto.password.PasswordEncoder;
import java.util.List;
import java.util.Optional;

@Service
public class UsuarioService {

    private final UsuarioRepository usuarioRepository;
    private final PasswordEncoder passwords;

    public UsuarioService(UsuarioRepository usuarioRepository, PasswordEncoder passwords) {
        this.usuarioRepository = usuarioRepository;
        this.passwords = passwords;
    }

    public List<Usuario> listarTodos() {
        return usuarioRepository.findAll();
    }

    @org.springframework.transaction.annotation.Transactional
    public void eliminarSinHistorial(Long id) {
        Usuario u = usuarioRepository.findById(id).orElseThrow();
        if (u.getRol() == Usuario.RolUsuario.ADMIN || !u.getReservas().isEmpty() || !u.getResenas().isEmpty()) {
            throw new IllegalArgumentException("La cuenta no puede eliminarse");
        }
        usuarioRepository.delete(u);
        usuarioRepository.flush();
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
        usuario.setPassword(passwords.encode(usuarioDTO.getPassword()));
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
            usuario.setPassword(passwords.encode(usuarioActualizado.getPassword()));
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
