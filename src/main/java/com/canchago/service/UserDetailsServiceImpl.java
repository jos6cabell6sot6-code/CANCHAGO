package com.canchago.service;

import com.canchago.model.Usuario;
import com.canchago.repository.UsuarioRepository;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

@Service
public class UserDetailsServiceImpl implements UserDetailsService {

    private final UsuarioRepository usuarioRepository;

    public UserDetailsServiceImpl(UsuarioRepository usuarioRepository) {
        this.usuarioRepository = usuarioRepository;
    }

    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        // Buscar por DNI o Email
        Usuario usuario = usuarioRepository.findByDni(username)
                .orElseGet(() -> usuarioRepository.findByEmail(username).orElse(null));

        if (usuario == null) {
            throw new UsernameNotFoundException("Usuario no encontrado con DNI o email: " + username);
        }

        if (!usuario.getActivo()) {
            throw new UsernameNotFoundException("El usuario está desactivado");
        }

        // Usamos {noop} porque las contraseñas no están encriptadas actualmente.
        // En un paso posterior deberíamos encriptarlas con BCrypt.
        return User.builder()
                .username(usuario.getDni())
                .password("{noop}" + usuario.getPassword())
                .roles(usuario.getRol().name())
                .build();
    }
}
