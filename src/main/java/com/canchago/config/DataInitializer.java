package com.canchago.config;

import com.canchago.model.Usuario;
import com.canchago.repository.UsuarioRepository;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Profile;
import org.springframework.security.crypto.password.PasswordEncoder;

@Configuration
@Profile("!demo")
public class DataInitializer {
    @Bean
    ApplicationRunner initialAdmin(UsuarioRepository usuarios, PasswordEncoder passwords,
                                  @Value("${CANCHAGO_ADMIN_PASSWORD:}") String password) {
        return args -> {
            if (password.isBlank() || usuarios.findByEmail("admin@canchago.local").isPresent()) return;
            if (password.length() < 12) throw new IllegalArgumentException("La clave inicial debe tener 12 caracteres o más");
            Usuario admin = new Usuario();
            admin.setDni("00000000");
            admin.setEmail("admin@canchago.local");
            admin.setNombres("Administrador");
            admin.setApellidos("CanchaGO");
            admin.setRol(Usuario.RolUsuario.ADMIN);
            admin.setPassword(passwords.encode(password));
            usuarios.save(admin);
        };
    }
}
