package com.canchago.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.AuthenticationSuccessHandler;
import org.springframework.security.web.util.matcher.AntPathRequestMatcher;

import com.canchago.model.Usuario;
import com.canchago.repository.UsuarioRepository;

@Configuration
@EnableWebSecurity
public class SecurityConfig {

    private final UsuarioRepository usuarioRepository;

    public SecurityConfig(UsuarioRepository usuarioRepository) {
        this.usuarioRepository = usuarioRepository;
    }

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {

        http
            // CSRF deshabilitado temporalmente
            .csrf(csrf -> csrf.disable())

            // ==========================================
            // CONFIGURACIÓN DE ACCESO
            // ==========================================
            .authorizeHttpRequests(auth -> auth

                // Permitir FORWARD y ERROR
                .dispatcherTypeMatchers(
                    jakarta.servlet.DispatcherType.FORWARD,
                    jakarta.servlet.DispatcherType.ERROR
                ).permitAll()

                // Archivos estáticos
                .requestMatchers(
                    new AntPathRequestMatcher("/css/**"),
                    new AntPathRequestMatcher("/js/**"),
                    new AntPathRequestMatcher("/images/**"),
                    new AntPathRequestMatcher("/img/**"),
                    new AntPathRequestMatcher("/webjars/**")
                ).permitAll()

                // ==========================================
                // PÁGINAS PÚBLICAS - CANCHA LA 10
                // ==========================================
                .requestMatchers(
                    new AntPathRequestMatcher("/"),
                    new AntPathRequestMatcher("/login"),
                    new AntPathRequestMatcher("/registro"),
                    new AntPathRequestMatcher("/registrar"),

                    // RECUPERAR CONTRASEÑA
                    new AntPathRequestMatcher("/recuperar-password"),

                    new AntPathRequestMatcher("/api/consultar-dni"),
                    new AntPathRequestMatcher("/canchas"),
                    new AntPathRequestMatcher("/api/pos/**")
                ).permitAll()

                // ==========================================
                // ADMINISTRACIÓN
                // ==========================================
                .requestMatchers(
                    new AntPathRequestMatcher("/admin/**")
                ).hasAnyRole("ADMIN", "CAJERO")

                // Todas las demás páginas requieren login
                .anyRequest().authenticated()
            )

            // ==========================================
            // LOGIN
            // ==========================================
            .formLogin(form -> form

                .loginPage("/login")

                .loginProcessingUrl("/login")

                .successHandler(customSuccessHandler())

                .failureUrl("/login?error=true")

                .permitAll()
            )

            // ==========================================
            // LOGOUT
            // ==========================================
            .logout(logout -> logout

                .logoutRequestMatcher(
                    new AntPathRequestMatcher("/logout", "GET")
                )

                .logoutSuccessUrl("/login?logout=true")

                .invalidateHttpSession(true)

                .deleteCookies("JSESSIONID")

                .permitAll()
            );

        return http.build();
    }


    // ==========================================
    // REDIRECCIÓN DESPUÉS DEL LOGIN
    // ==========================================
    @Bean
    public AuthenticationSuccessHandler customSuccessHandler() {

        return (request, response, authentication) -> {

            String username = authentication.getName();

            Usuario usuario = usuarioRepository
                    .findByDni(username)
                    .orElseGet(() ->
                        usuarioRepository
                            .findByEmail(username)
                            .orElse(null)
                    );

            if (usuario != null) {

                request.getSession()
                        .setAttribute("usuarioId", usuario.getId());

                request.getSession()
                        .setAttribute(
                            "usuarioNombre",
                            usuario.getNombres()
                        );

                request.getSession()
                        .setAttribute(
                            "usuarioRol",
                            usuario.getRol().name()
                        );

                // ADMINISTRADOR O CAJERO
                if ("ADMIN".equals(usuario.getRol().name())
                        || "CAJERO".equals(usuario.getRol().name())) {

                    response.sendRedirect("/admin/dashboard");

                } else {

                    // USUARIO NORMAL
                    response.sendRedirect("/");
                }

            } else {

                response.sendRedirect("/");
            }
        };
    }
}