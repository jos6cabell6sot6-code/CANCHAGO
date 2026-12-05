package com.canchago.controller;

import com.canchago.model.Reserva;
import com.canchago.repository.UsuarioRepository;
import com.canchago.repository.VentaRepository;
import com.canchago.service.*;
import org.junit.jupiter.api.Test;
import org.springframework.context.i18n.LocaleContextHolder;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import java.util.Locale;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

class FechasCajaTest {
    @Test void reservarDevuelveUnaFechaIsoInclusoConLaConfiguracionDePeru() throws Exception {
        var reservas = mock(ReservaService.class);
        var r = new Reserva(); r.setId(21L);
        when(reservas.crearReservaPresencial(eq(2L), any(), eq("Ana Ruiz"), eq("999888777"))).thenReturn(r);
        var mvc = MockMvcBuilders.standaloneSetup(new AgendaCajaController(mock(AgendaCajaService.class), reservas, mock(CanchaService.class), mock(UsuarioService.class))).build();
        LocaleContextHolder.setLocale(Locale.forLanguageTag("es-PE"));
        try {
            mvc.perform(post("/admin/agenda/reservar").locale(Locale.forLanguageTag("es-PE"))
                    .sessionAttr("usuarioId", 2L).param("fecha", "2026-12-03").param("canchaId", "3")
                    .param("inicio", "18:00").param("fin", "19:00").param("nombre", "Ana Ruiz").param("telefono", "999888777"))
                    .andExpect(redirectedUrl("/admin/agenda?fecha=2026-12-03&canchaId=3"));
            mvc.perform(get("/admin/agenda").param("fecha", "3/12/26"))
                    .andExpect(redirectedUrl("/admin/agenda")).andExpect(flash().attributeExists("errorAgenda"));
        } finally {
            LocaleContextHolder.resetLocaleContext();
        }
    }

    @Test void cobrarVuelveALaMismaFechaConElFormatoCorrecto() throws Exception {
        var cobros = mock(CobroService.class);
        var usuarios = mock(UsuarioRepository.class);
        var operador = new com.canchago.model.Usuario();
        when(usuarios.getReferenceById(2L)).thenReturn(operador);
        var total = new java.math.BigDecimal("80.00");
        var clave = java.util.UUID.randomUUID().toString();
        when(cobros.registrar(21L, null, "EFECTIVO", operador, total, false, clave)).thenReturn(true);
        var mvc = MockMvcBuilders.standaloneSetup(new VentasController(mock(CajaService.class), mock(VentaRepository.class), cobros, usuarios, true)).build();
        mvc.perform(post("/admin/ventas/reservas/21/cobrar").locale(Locale.forLanguageTag("es-PE"))
                .sessionAttr("usuarioId", 2L).param("fechaAgenda", "2026-12-03").param("canchaAgenda", "3")
                .param("metodo", "EFECTIVO").param("totalRevisado", "80.00").param("clave", clave))
                .andExpect(redirectedUrl("/admin/agenda?fecha=2026-12-03&canchaId=3"));
        verify(cobros).registrar(21L, null, "EFECTIVO", operador, total, false, clave);
    }
}
