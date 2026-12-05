
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<jsp:include page="includes/header.jsp" />
<c:set var="editando" value="${not empty reservaEdicion}"/>
<c:choose><c:when test="${editando}">
<c:url var="rutaReserva" value="/reservas/${reservaEdicion.id}/editar"/>
<c:set var="accionReserva" value="${rutaReserva}"/>
</c:when><c:otherwise>
<c:url var="rutaReserva" value="/reservas"/>
<c:url var="accionReserva" value="/reservas/crear"/>
</c:otherwise></c:choose>

<main>
    <section class="section-card reserva-section">
        <div class="reserva-container">

            <!-- ENCABEZADO -->
            <div class="reserva-header">
                <div class="reserva-icon">
                    <i class="fas fa-calendar-plus"></i>
                </div>

                <div>
                    <h2>${editando ? 'Modificar mi reserva' : 'Reserva tu cancha'}</h2>
                    <c:if test="${editando and reservaEdicion.conAbono}"><p>Como ya abonaste, conserva la cancha y la duración del turno.</p></c:if>
                    <p>
                        Encuentra tu sede, selecciona tu cancha y reserva
                        el horario que prefieras en
                        <strong>CANCHA GO</strong>.
                    </p>
                </div>
            </div>

            <!-- MENSAJES -->
            <c:if test="${not empty success}">
                <div class="alert alert-success">
                    <i class="fas fa-check-circle"></i>
                    <c:out value="${success}"/>
                </div>
            </c:if>

            <c:if test="${not empty error}">
                <div class="alert alert-error">
                    <i class="fas fa-exclamation-circle"></i>
                    <c:out value="${error}"/>
                </div>
            </c:if>

            <!-- ================================= -->
            <!-- PASO 1: SELECCIONAR SEDE -->
            <!-- ================================= -->

            <section class="seleccion-sede">

                <div class="paso-titulo">
                    <span class="paso-numero">01</span>

                    <div>
                        <h3>Selecciona tu sede</h3>
                        <p>
                            Elige la ubicación donde deseas jugar.
                        </p>
                    </div>
                </div>

                <form action="${rutaReserva}"
                      method="get"
                      id="formSede">

                    <label for="sedeSelect">
                        <i class="fas fa-building"></i>
                        Sede deportiva
                    </label>

                    <select name="sedeId"
                            id="sedeSelect"
                            ${editando and reservaEdicion.conAbono ? 'disabled' : ''}
                            required
                            onchange="document.getElementById('formSede').submit()">

                        <option value="">
                            -- Selecciona una sede --
                        </option>

                        <c:forEach var="sede" items="${sedes}">

                            <option value="${sede.id}"
                                <c:if test="${sedeSeleccionada != null && sedeSeleccionada.id == sede.id}">
                                    selected
                                </c:if>>
                                ${sede.nombre} - ${sede.direccion}
                            </option>

                        </c:forEach>

                    </select>
                </form>

                <c:if test="${empty sedes}">
                    <div class="aviso-sedes">
                        <i class="fas fa-info-circle"></i>
                        Actualmente no hay sedes activas disponibles.
                    </div>
                </c:if>

            </section>

            <!-- ================================= -->
            <!-- PASO 2: SELECCIONAR CANCHA -->
            <!-- ================================= -->

            <c:if test="${not empty sedeSeleccionada}">

                <div class="sede-seleccionada">
                    <div class="sede-icono">
                        <i class="fas fa-map-marker-alt"></i>
                    </div>

                    <div>
                        <small>SEDE SELECCIONADA</small>
                        <h3>${sedeSeleccionada.nombre}</h3>
                        <p>${sedeSeleccionada.direccion}</p>
                    </div>
                </div>

                <div class="paso-titulo paso-canchas">
                    <span class="paso-numero">02</span>

                    <div>
                        <h3>Elige tu cancha</h3>
                        <p>
                            Selecciona una cancha disponible para continuar.
                        </p>
                    </div>
                </div>

                <c:choose>

                    <c:when test="${not empty canchas}">

                        <!-- CONTENIDO -->
                        <div class="reserva-content">

                            <!-- FORMULARIO -->
                            <form action="${accionReserva}" data-editar-id="${reservaEdicion.id}"
                                  method="post"
                                  class="reserva-form"
                                  id="formReserva">

                                <!-- TOKEN CSRF SI ESTÁ HABILITADO -->
                                <c:if test="${_csrf != null}">
                                    <input type="hidden"
                                           name="${_csrf.parameterName}"
                                           value="${_csrf.token}">
                                </c:if>

                                <!-- SELECCIONAR CANCHA -->
                                <div class="form-group">
                                    <label for="canchaSelect">
                                        <i class="fas fa-futbol"></i>
                                        Seleccionar cancha
                                    </label>

                                    <select name="canchaId"
                                            id="canchaSelect"
                                            required>

                                        <option value="">
                                            -- Selecciona una cancha --
                                        </option>

                                        <c:forEach var="cancha" items="${canchas}">

                                            <option value="${cancha.id}"
                                                    ${cancha.id == reservaDTO.canchaId ? 'selected' : ''}
                                                    data-precio="${cancha.precioHora}">
                                                ${cancha.nombre} -
                                                S/ ${cancha.precioHora}/hora
                                            </option>

                                        </c:forEach>

                                    </select>
                                </div>

                                <!-- FECHA -->
                                <div class="form-group">
                                    <label for="fechaReserva">
                                        <i class="fas fa-calendar-day"></i>
                                        Fecha de reserva
                                    </label>

                                    <input type="date"
                                           name="fechaReserva"
                                           id="fechaReserva"
                                           min="${fechaMinima}"
                                           value="${reservaDTO.fechaReserva}"
                                           required>
                                </div>

                                <!-- ================================= -->
                                <!-- PASO 3: DISPONIBILIDAD -->
                                <!-- ================================= -->

                                <div class="paso-titulo">
                                    <span class="paso-numero">03</span>

                                    <div>
                                        <h3>Fecha y disponibilidad</h3>
                                        <p>
                                            Consulta los horarios antes de reservar.
                                        </p>
                                    </div>
                                </div>

                                <div class="disponibilidad-container">

                                    <h3>
                                        <i class="fas fa-calendar-check"></i>
                                        Disponibilidad de horarios
                                    </h3>

                                    <p>
                                        Consulta los horarios ocupados y disponibles.
                                    </p>

                                    <div class="leyenda-horarios">
                                        <span class="leyenda-libre">
                                            <i class="fas fa-circle"></i>
                                            Disponible
                                        </span>

                                        <span class="leyenda-ocupado">
                                            <i class="fas fa-circle"></i>
                                            Reservado
                                        </span>
                                    </div>

                                    <div id="listaHorarios"
                                         class="lista-horarios">

                                        <p class="mensaje-horarios">
                                            Selecciona una cancha y una fecha.
                                        </p>

                                    </div>

                                    <div id="mensajeDisponibilidad"
                                         class="mensaje-disponibilidad"
                                         aria-live="polite">
                                    </div>

                                </div>

                                <!-- HORARIOS -->
                                <div class="form-row">

                                    <!-- HORA INICIO -->
                                    <div class="form-group">

                                        <label for="horaInicio">
                                            <i class="fas fa-clock"></i>
                                            Hora de inicio
                                        </label>

                                        <input type="time" name="horaInicio" id="horaInicio" step="60" value="${reservaDTO.horaInicio}" required>
                                    </div>

                                    <!-- HORA FIN -->
                                    <div class="form-group">

                                        <label for="horaFin">
                                            <i class="fas fa-clock"></i>
                                            Hora de fin
                                        </label>

                                        <input type="time" name="horaFin" id="horaFin" step="60" value="${reservaDTO.horaFin}" required>
                                    </div>

                                </div>

                                <!-- ================================= -->
                                <!-- PASO 4: CONFIRMAR -->
                                <!-- ================================= -->

                                <div class="paso-titulo">
                                    <span class="paso-numero">04</span>

                                    <div>
                                        <h3>${editando ? 'Guardar cambios' : 'Continuar al pago'}</h3>
                                        <p>
                                            ${editando ? 'Revisa la sede, cancha y horario antes de guardar.' : 'Confirma con un adelanto mínimo del 50 % antes de las últimas seis horas.'}
                                        </p>
                                    </div>
                                </div>

                                <button type="submit"
                                        class="btn-reservar-final">

                                    <span>${editando ? 'Guardar cambios' : 'Continuar al pago'}</span>
                                    <i class="fas fa-arrow-right"></i>

                                </button>
                                <c:if test="${editando}"><a href="${pageContext.request.contextPath}/mis-reservas">Volver a mis reservas</a></c:if>

                            </form>

                            <!-- RESUMEN -->
                            <aside id="resumenReserva"
                                   class="resumen-reserva"
                                   style="display:none;">

                                <div class="resumen-header">

                                    <i class="fas fa-receipt"></i>

                                    <div>
                                        <h3>Resumen de reserva</h3>
                                        <p>
                                            Verifica los datos antes de confirmar.
                                        </p>
                                    </div>

                                </div>

                                <div class="resumen-item">
                                    <span>
                                        <i class="fas fa-building"></i>
                                        Sede
                                    </span>

                                    <strong>${sedeSeleccionada.nombre}</strong>
                                </div>

                                <div class="resumen-item">
                                    <span>
                                        <i class="fas fa-futbol"></i>
                                        Cancha
                                    </span>

                                    <strong id="resumenCancha">-</strong>
                                </div>

                                <div class="resumen-item">
                                    <span>
                                        <i class="fas fa-calendar"></i>
                                        Fecha
                                    </span>

                                    <strong id="resumenFecha">-</strong>
                                </div>

                                <div class="resumen-item">
                                    <span>
                                        <i class="fas fa-clock"></i>
                                        Horario
                                    </span>

                                    <strong id="resumenHorario">-</strong>
                                </div>

                                <div class="resumen-item total">
                                    <span>Monto total</span>
                                    <strong id="resumenTotal">S/ 0.00</strong>
                                </div>

                                <div class="reserva-info">
                                    <i class="fas fa-circle-info"></i>
                                    El monto se calcula automáticamente según
                                    el precio por hora y la duración seleccionada.
                                </div>

                            </aside>

                        </div>

                    </c:when>

                    <c:otherwise>

                        <div class="sin-canchas">
                            <div class="sin-canchas-icon">
                                <i class="fas fa-futbol"></i>
                            </div>

                            <h3>No hay canchas disponibles</h3>

                            <p>
                                Esta sede todavía no tiene canchas disponibles
                                para reservar.
                            </p>

                            <span>
                                Puedes seleccionar otra sede para continuar.
                            </span>
                        </div>

                    </c:otherwise>

                </c:choose>

            </c:if>

            <!-- MENSAJE INICIAL -->
            <c:if test="${empty sedeSeleccionada}">

                <div class="mensaje-seleccion">

                    <div class="mensaje-seleccion-icon">
                        <i class="fas fa-map-marker-alt"></i>
                    </div>

                    <h3>¡Comencemos tu reserva!</h3>

                    <p>
                        Primero selecciona una sede para consultar
                        las canchas disponibles.
                    </p>

                </div>

            </c:if>

        </div>
    </section>
</main>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/vistas/reservas-1.css">

<script>
document.addEventListener("DOMContentLoaded", () => {
    const obtener = id => document.getElementById(id);
    const cancha = obtener("canchaSelect"), fecha = obtener("fechaReserva");
    const inicio = obtener("horaInicio"), fin = obtener("horaFin"), lista = obtener("listaHorarios");
    const mensaje = obtener("mensajeDisponibilidad"), formulario = obtener("formReserva");
    if (!formulario) return;
    const resumen = obtener("resumenReserva");
    const minutos = t => { const [h,m] = t.split(":").map(Number); return h * 60 + m; };
    let libres = [], consulta = 0, listaValida = false;
    function cubre(a,b) {
        if (!a || !b || a >= b) return false;
        let cursor = a;
        for (const tramo of libres) {
            if (tramo.fin <= cursor) continue;
            if (tramo.inicio > cursor) return false;
            cursor = tramo.fin;
            if (cursor >= b) return true;
        }
        return false;
    }
    function mostrarResumen() {
        const valido = listaValida && cubre(inicio.value, fin.value);
        resumen.style.display = valido ? "block" : "none";
        if (!valido) return;
        const opcion = cancha.selectedOptions[0];
        const importe = Number(opcion.dataset.precio) * (minutos(fin.value) - minutos(inicio.value)) / 60;
        obtener("resumenCancha").textContent = opcion.textContent.trim();
        obtener("resumenFecha").textContent = fecha.value;
        obtener("resumenHorario").textContent = inicio.value + " – " + fin.value;
        obtener("resumenTotal").textContent = "S/ " + importe.toFixed(2);
    }
    async function cargar(conservar = false) {
        const actual = ++consulta;
        listaValida = false;
        libres = [];
        lista.replaceChildren();
        if (conservar !== true) inicio.value = fin.value = "";
        mostrarResumen();
        if (!cancha.value || !fecha.value) {
            mensaje.textContent = "Selecciona cancha y fecha para ver los horarios.";
            return;
        }
        mensaje.textContent = "Consultando disponibilidad…";
        try {
            const filtros = new URLSearchParams({canchaId: cancha.value, fecha: fecha.value});
            if (formulario.dataset.editarId) filtros.set("editarId", formulario.dataset.editarId);
            const respuesta = await fetch("${pageContext.request.contextPath}/reservas/horarios?" + filtros, {cache:"no-store"});
            if (!respuesta.ok) throw new Error("No se pudo consultar el horario. Vuelve a intentarlo.");
            const tramos = await respuesta.json();
            if (actual !== consulta) return;
            libres = tramos.filter(t => t.estado === "Libre").sort((a,b) => a.inicio.localeCompare(b.inicio));
            for (const tramo of tramos) {
                const libre = tramo.estado === "Libre";
                const elemento = document.createElement(libre ? "button" : "span");
                elemento.className = "horario-item " + (libre ? "libre" : "reservado");
                elemento.textContent = tramo.inicio + " – " + tramo.fin + " · " + tramo.estado;
                if (libre) {
                    elemento.type = "button";
                    elemento.setAttribute("aria-pressed", "false");
                    elemento.addEventListener("click", () => {
                        lista.querySelectorAll("[aria-pressed]").forEach(b => b.setAttribute("aria-pressed", "false"));
                        elemento.setAttribute("aria-pressed", "true");
                        inicio.value = tramo.inicio;
                        fin.value = tramo.fin;
                        mostrarResumen();
                    });
                }
                lista.append(elemento);
            }
            listaValida = true;
            mostrarResumen();
            mensaje.textContent = libres.length ? "Elige un tramo libre o indica las horas manualmente." : "No hay tramos libres en esta fecha.";
        } catch (error) {
            if (actual === consulta) mensaje.textContent = error.message;
        }
    }
    cancha.addEventListener("change", cargar);
    fecha.addEventListener("change", cargar);
    [inicio, fin].forEach(campo => campo.addEventListener("change", () => {
        lista.querySelectorAll("[aria-pressed]").forEach(b => b.setAttribute("aria-pressed", "false"));
        mostrarResumen();
    }));
    formulario.addEventListener("submit", e => {
        if (!listaValida || !cubre(inicio.value, fin.value)) {
            e.preventDefault();
            mensaje.textContent = "Selecciona un intervalo libre completo antes de continuar.";
        }
    });
    cargar(true);
});
</script>

<jsp:include page="includes/footer.jsp" />
