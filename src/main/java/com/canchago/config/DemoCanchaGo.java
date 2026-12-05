package com.canchago.config;

import com.canchago.model.*;
import jakarta.persistence.EntityManager;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.context.annotation.Profile;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.*;
import java.util.*;

@Component
@Profile("demo")
public class DemoCanchaGo implements ApplicationRunner {
    private final EntityManager em;
    private final PasswordEncoder passwords;
    private static final ZoneId LIMA = ZoneId.of("America/Lima");

    public DemoCanchaGo(EntityManager em, PasswordEncoder passwords) {
        this.em = em;
        this.passwords = passwords;
    }

    @Override
    @Transactional
    public void run(ApplicationArguments args) {
        if (!"canchago_demo".equals(em.createNativeQuery("SELECT DATABASE()").getSingleResult())) {
            throw new IllegalStateException("La carga de demostración requiere la base canchago_demo");
        }
        if (em.find(DemoCarga.class, "historial-v2") != null) return;
        em.persist(new DemoCarga("historial-v2"));
        em.flush();
        LocalDate hoy = LocalDate.now(LIMA);
        LocalDate inicio = hoy.minusMonths(6);
        String hash = passwords.encode("CanchaDemo2026!");
        crearUsuario("99000001", "Valeria", "Demo Admin", "admin", Usuario.RolUsuario.ADMIN, inicio, hash);
        crearUsuario("99000002", "Mateo", "Demo Caja", "caja", Usuario.RolUsuario.CAJERO, inicio, hash);
        List<Usuario> clientes = new ArrayList<>();
        String[] nombres = {"Lucía", "Diego", "Camila", "Renato", "Andrea", "Joaquín", "Daniela", "Bruno", "Sofía", "Elías", "Paula", "Gabriel", "Micaela", "Adrián", "Elena", "Lucas"};
        for (int i = 0; i < nombres.length; i++) {
            clientes.add(crearUsuario(String.valueOf(99000100 + i), nombres[i], "Demo " + (i + 1),
                    i == 0 ? "cliente" : "cliente" + (i + 1), Usuario.RolUsuario.CLIENTE, inicio, hash));
        }

        Sede norte = sede("CanchaGO Norte", "Av. Los Encuentros 120, Lima (sede ficticia)", inicio);
        Sede sur = sede("CanchaGO Sur", "Jr. Los Deportistas 245, Lima (sede ficticia)", inicio);
        List<Cancha> canchas = List.of(
                cancha(norte, "Fútbol 7 Norte", "FÚTBOL", 95, 14, "cancha-futbol.jpg", inicio),
                cancha(norte, "Vóley Norte", "VÓLEY", 65, 12, "voley-playero.jpg", inicio),
                cancha(sur, "Fútbol 5 Sur", "FÚTBOL", 80, 10, "cancha-futbol-2.jpg", inicio),
                cancha(sur, "Tenis Sur", "TENIS", 55, 4, "cancha-tenis.jpg", inicio));
        List<Producto> productos = List.of(
                producto("Agua sin gas 625 ml", "Bebidas", "3.00", 24, inicio),
                producto("Bebida isotónica", "Bebidas", "6.50", 30, inicio),
                producto("Barra de cereal", "Snacks", "4.00", 16, inicio),
                producto("Papas crocantes", "Snacks", "5.00", 3, inicio),
                producto("Cinta deportiva", "Accesorios", "12.00", 0, inicio));

        int i = 0;
        for (LocalDate dia = inicio; !dia.isAfter(hoy.plusDays(10)); dia = dia.plusDays(1), i++) {
            if (i % 3 == 0 && !dia.equals(hoy)) continue;
            boolean pasada = dia.isBefore(hoy);
            boolean finSemana = dia.getDayOfWeek().getValue() >= 6;
            int turnos = dia.equals(hoy) ? 3 : finSemana ? 3 : 1;
            for (int j = 0; j < turnos; j++) {
                LocalTime hora = LocalTime.of(17 + j, 0);
                Cancha c = canchas.get((i + j) % canchas.size());
                Reserva r = new Reserva();
                r.setUsuario(clientes.get((i * 3 + j * 5) % clientes.size()));
                r.setCancha(c); r.setFechaReserva(dia); r.setHoraInicio(hora); r.setHoraFin(hora.plusHours(1));
                r.setFechaCreacion((dia.equals(inicio) ? dia : dia.minusDays(1)).atTime(10, 15));
                BigDecimal tarifa = c.getPrecioHora().subtract(dia.isBefore(hoy.minusMonths(3)) ? BigDecimal.valueOf(5) : BigDecimal.ZERO);
                r.setTarifaHora(tarifa);
                r.setMontoTotal(tarifa);
                boolean anulada = pasada && (i + j) % 12 == 0;
                boolean pagada = !anulada && (pasada && (i + j) % 13 != 0 || dia.equals(hoy) && j == 0 || dia.isAfter(hoy) && i % 4 == 0);
                r.setEstado(anulada ? Reserva.EstadoReserva.ANULADA : pagada
                        ? pasada ? Reserva.EstadoReserva.FINALIZADA : Reserva.EstadoReserva.CONFIRMADA
                        : Reserva.EstadoReserva.PENDIENTE);
                em.persist(r);
                LocalDateTime cobro = (dia.isAfter(hoy) ? hoy : dia).atTime(9, 0).plusMinutes(j);
                boolean consumo = !anulada && !dia.isAfter(hoy) && (i + j) % 4 == 0;
                Venta v = consumo ? venta(productos.get((i + j) % 4), 2, cobro, r, pagada) : null;
                if (pagada) {
                    Pago p = new Pago();
                    p.setReserva(r); p.setMonto(tarifa.add(v == null ? BigDecimal.ZERO : v.getTotal()));
                    p.setMetodoPago("DEMO"); p.setEstado(Pago.EstadoPago.COMPLETADO);
                    p.setFechaPago(cobro); em.persist(p);
                    if (v != null) v.setPago(p);
                }
            }
            if (!dia.isAfter(hoy) && (i % 2 == 0 || dia.equals(hoy))) {
                venta(productos.get(i % 4), 1 + i % 3, dia.atTime(8, 15), null, true);
            }
        }
        int[] dias = {-150, -95, -33, -9, 4, 12, 28};
        String[] titulos = {"Torneo de apertura", "Liga de barrios", "Copa relámpago", "Encuentro de tenis", "Copa de vóley", "Fútbol nocturno", "Circuito familiar"};
        for (int j = 0; j < dias.length; j++) {
            Evento e = new Evento();
            e.setTitulo(titulos[j]); e.setDescripcion("Evento ficticio del calendario CanchaGO.");
            e.setFechaEvento(hoy.plusDays(dias[j])); e.setHoraInicio(LocalTime.of(10, 0)); e.setHoraFin(LocalTime.of(14, 0));
            e.setUbicacion(j % 2 == 0 ? norte.getNombre() : sur.getNombre()); e.setCapacidad(32 + 8 * j);
            e.setImagenUrl("/img/galeria/cancha-futbol-2.jpg"); e.setCreatedAt(inicio.atStartOfDay());
            e.setEstado(j == 2 ? Evento.EstadoEvento.CANCELADO : dias[j] < 0 ? Evento.EstadoEvento.FINALIZADO : Evento.EstadoEvento.PROXIMO);
            em.persist(e);
        }
        String[] opiniones = {"Buena iluminación para los partidos de noche.", "Reservamos el mismo horario cada semana.",
                "Los vestidores estaban limpios.", "Encontramos cancha para el sábado."};
        for (int j = 0; j < opiniones.length; j++) {
            Resena resena = new Resena();
            resena.setUsuario(clientes.get(j)); resena.setCancha(canchas.get(j));
            resena.setFecha(hoy.minusDays(9L + j * 6L).atTime(19, 30));
            resena.setCalificacion(j == 2 ? 4 : 5); resena.setComentario(opiniones[j]); em.persist(resena);
        }
    }

    private Usuario crearUsuario(String dni, String nombre, String apellido, String correo, Usuario.RolUsuario rol,
                                 LocalDate fecha, String hash) {
        Usuario u = new Usuario();
        u.setDni(dni); u.setNombres(nombre); u.setApellidos(apellido); u.setEmail(correo + "@canchago.test");
        u.setRol(rol); u.setPassword(hash); u.setFechaRegistro(fecha.atTime(9, 0)); em.persist(u); return u;
    }

    private Sede sede(String nombre, String direccion, LocalDate fecha) {
        Sede s = new Sede();
        s.setNombre(nombre); s.setDireccion(direccion); s.setDescripcion("Sede de demostración");
        s.setFechaCreacion(fecha.atStartOfDay()); em.persist(s); return s;
    }

    private Cancha cancha(Sede sede, String nombre, String tipo, int precio, int capacidad, String imagen, LocalDate fecha) {
        Cancha c = new Cancha();
        c.setSede(sede); c.setNombre(nombre); c.setTipo(tipo); c.setPrecioHora(BigDecimal.valueOf(precio));
        c.setCapacidad(capacidad); c.setImagenUrl("/img/galeria/" + imagen); c.setCreatedAt(fecha.atStartOfDay());
        c.setDescripcion("Cancha de demostración con turnos de una hora.");
        em.persist(c);
        for (DayOfWeek dia : DayOfWeek.values()) {
            HorarioCancha horario = new HorarioCancha();
            horario.setCancha(c); horario.setDiaSemana(dia); horario.setHoraInicio(LocalTime.of(8, 0));
            horario.setHoraFin(LocalTime.of(23, 0)); em.persist(horario);
        }
        return c;
    }

    private Producto producto(String nombre, String categoria, String precio, int stock, LocalDate fecha) {
        Producto p = new Producto();
        p.setNombre(nombre); p.setCategoria(categoria); p.setPrecio(new BigDecimal(precio));
        p.setStock(stock); p.setFechaRegistro(fecha.atStartOfDay()); em.persist(p); return p;
    }

    private Venta venta(Producto producto, int cantidad, LocalDateTime fecha, Reserva reserva, boolean pagada) {
        Venta venta = new Venta();
        venta.setFechaVenta(fecha); venta.setReserva(reserva);
        venta.setModalidad(reserva == null ? Venta.ModalidadVenta.DIRECTA : Venta.ModalidadVenta.CARGADA_A_CANCHA);
        venta.setEstado(pagada ? Venta.EstadoVenta.PAGADA : Venta.EstadoVenta.PENDIENTE_PAGO);
        venta.setFechaCobro(pagada ? fecha : null);
        VentaDetalle detalle = new VentaDetalle();
        detalle.setProducto(producto); detalle.setCantidad(cantidad); detalle.setPrecioUnitario(producto.getPrecio());
        detalle.setSubtotal(producto.getPrecio().multiply(BigDecimal.valueOf(cantidad)));
        venta.setTotal(detalle.getSubtotal()); venta.addDetalle(detalle);
        em.persist(venta); return venta;
    }
}
