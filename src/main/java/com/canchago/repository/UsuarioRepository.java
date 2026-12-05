package com.canchago.repository;

import com.canchago.model.Usuario;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.Optional;

@Repository
public interface UsuarioRepository extends JpaRepository<Usuario, Long> {
    Optional<Usuario> findByDni(String dni);
    Optional<Usuario> findByEmail(String email);
    Optional<Usuario> findByDniOrEmail(String dni, String email);
    boolean existsByDni(String dni);
    boolean existsByEmail(String email);
    java.util.List<Usuario> findByRolOrderByNombresAsc(Usuario.RolUsuario rol);
}
