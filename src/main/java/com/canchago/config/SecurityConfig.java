package com.canchago.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.AuthenticationSuccessHandler;
import org.springframework.security.web.util.matcher.AntPathRequestMatcher;
import org.springframework.security.crypto.factory.PasswordEncoderFactories;
import org.springframework.security.crypto.password.PasswordEncoder;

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
    public PasswordEncoder passwordEncoder() {
        return PasswordEncoderFactories.createDelegatingPasswordEncoder();
    }

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {

        http
            .csrf(csrf -> csrf.requireCsrfProtectionMatcher(request -> {
                if (java.util.Set.of("GET", "HEAD", "TRACE", "OPTIONS").contains(request.getMethod())) return false;
                String ruta = request.getServletPath();
                return ruta.startsWith("/api/pos/") || ruta.startsWith("/admin/ventas/")
                        || ruta.startsWith("/admin/usuarios/") || ruta.startsWith("/admin/agenda/") || ruta.startsWith("/admin/cierre-caja/")
                        || ruta.startsWith("/admin/cajeros/") || ruta.startsWith("/reservas/") || ruta.startsWith("/pago/")
                        || ruta.equals("/login") || ruta.equals("/registrar") || ruta.equals("/perfil/actualizar");
            }))

            // ==========================================
            // CONFIGURACIÓN DE ACCESO
            // ==========================================
            .authorizeHttpRequests(auth -> auth

                // Permitir FORWARD y ERROR
                .dispatcherTypeMatchers(
                    jakarta.servlet.DispatcherType.FORWARD,
                    jakarta.servlet.DispatcherType.ERROR,
                    jakarta.servlet.DispatcherType.INCLUDE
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
                    new AntPathRequestMatcher("/eventos"),
                    new AntPathRequestMatcher("/galeria"),
                    new AntPathRequestMatcher("/precios"),
                    new AntPathRequestMatcher("/contacto")
                ).permitAll()

                // ==========================================
                // ADMINISTRACIÓN
                // ==========================================
                .requestMatchers(
                    new AntPathRequestMatcher("/admin/facturas/generar/**"),
                    new AntPathRequestMatcher("/admin/facturas/boleta/**")
                ).denyAll()
                .requestMatchers(new AntPathRequestMatcher("/admin/cierre-caja/**")).hasRole("CAJERO")
                .requestMatchers(
                    new AntPathRequestMatcher("/api/pos/**"),
                    new AntPathRequestMatcher("/admin/pos/**"),
                    new AntPathRequestMatcher("/admin/agenda/**"),
                    new AntPathRequestMatcher("/admin/reservas", "GET"),
                    new AntPathRequestMatcher("/admin/mi-turno"),
                    new AntPathRequestMatcher("/admin/ventas/**"),
                    new AntPathRequestMatcher("/admin/facturas/**")
                ).hasAnyRole("ADMIN", "CAJERO")
                .requestMatchers(
                    new AntPathRequestMatcher("/admin/**")
                ).hasRole("ADMIN")
                .requestMatchers(new AntPathRequestMatcher("/reservas/**"), new AntPathRequestMatcher("/mis-reservas/**"),
                        new AntPathRequestMatcher("/pago/**")).hasRole("CLIENTE")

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

                    response.sendRedirect(request.getContextPath() +
                            ("CAJERO".equals(usuario.getRol().name()) ? "/admin/mi-turno" : "/admin/dashboard"));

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
