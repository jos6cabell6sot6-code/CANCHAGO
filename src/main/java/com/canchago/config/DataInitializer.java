package com.canchago.config;

import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import com.canchago.model.Usuario;
import com.canchago.model.Usuario.RolUsuario;
import com.canchago.repository.UsuarioRepository;

@Configuration
public class DataInitializer {

    @Bean
    public CommandLineRunner initDatabase(UsuarioRepository usuarioRepository) {
        return args -> {
            // Verificar si ya existe el admin por defecto
            if (usuarioRepository.findByEmail("admin@sportreserve.com").isEmpty()) {
                Usuario admin = new Usuario();
                admin.setDni("00000000"); // DNI especial para admin
                admin.setNombres("Administrador");
                admin.setApellidos("Principal");
                admin.setEmail("admin@sportreserve.com");
                admin.setPassword("admin123"); // Contraseña sin encriptar
                admin.setTelefono("999999999");
                admin.setRol(RolUsuario.ADMIN);
                admin.setActivo(true);
                
                usuarioRepository.save(admin);
                System.out.println("=========================================");
                System.out.println("✅ Administrador por defecto creado:");
                System.out.println("DNI o Email: admin@sportreserve.com");
                System.out.println("Contraseña: admin123");
                System.out.println("=========================================");
            }
        };
    }
}
