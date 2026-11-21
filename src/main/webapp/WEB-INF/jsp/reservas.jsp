
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<jsp:include page="includes/header.jsp" />

<main>
    <section class="section-card reserva-section">
        <div class="reserva-container">

            <!-- ENCABEZADO -->
            <div class="reserva-header">
                <div class="reserva-icon">
                    <i class="fas fa-calendar-plus"></i>
                </div>

                <div>
                    <h2>Reserva tu cancha</h2>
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
                    ${success}
                </div>
            </c:if>

            <c:if test="${not empty error}">
                <div class="alert alert-error">
                    <i class="fas fa-exclamation-circle"></i>
                    ${error}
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

                <form action="${pageContext.request.contextPath}/reservas"
                      method="get"
                      id="formSede">

                    <label for="sedeSelect">
                        <i class="fas fa-building"></i>
                        Sede deportiva
                    </label>

                    <select name="sedeId"
                            id="sedeSelect"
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
                            <form action="${pageContext.request.contextPath}/reservas/crear"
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

                                        <select name="horaInicio"
                                                id="horaInicio"
                                                required>

                                            <option value="">-- Hora --</option>
                                            <option value="08:00">08:00 am</option>
                                            <option value="09:00">09:00 am</option>
                                            <option value="10:00">10:00 am</option>
                                            <option value="11:00">11:00 am</option>
                                            <option value="12:00">12:00 pm</option>
                                            <option value="13:00">01:00 pm</option>
                                            <option value="14:00">02:00 pm</option>
                                            <option value="15:00">03:00 pm</option>
                                            <option value="16:00">04:00 pm</option>
                                            <option value="17:00">05:00 pm</option>
                                            <option value="18:00">06:00 pm</option>
                                            <option value="19:00">07:00 pm</option>
                                            <option value="20:00">08:00 pm</option>
                                            <option value="21:00">09:00 pm</option>

                                        </select>
                                    </div>

                                    <!-- HORA FIN -->
                                    <div class="form-group">

                                        <label for="horaFin">
                                            <i class="fas fa-clock"></i>
                                            Hora de fin
                                        </label>

                                        <select name="horaFin"
                                                id="horaFin"
                                                required>

                                            <option value="">-- Hora --</option>
                                            <option value="09:00">09:00 am</option>
                                            <option value="10:00">10:00 am</option>
                                            <option value="11:00">11:00 am</option>
                                            <option value="12:00">12:00 pm</option>
                                            <option value="13:00">01:00 pm</option>
                                            <option value="14:00">02:00 pm</option>
                                            <option value="15:00">03:00 pm</option>
                                            <option value="16:00">04:00 pm</option>
                                            <option value="17:00">05:00 pm</option>
                                            <option value="18:00">06:00 pm</option>
                                            <option value="19:00">07:00 pm</option>
                                            <option value="20:00">08:00 pm</option>
                                            <option value="21:00">09:00 pm</option>
                                            <option value="22:00">10:00 pm</option>

                                        </select>
                                    </div>

                                </div>

                                <!-- ================================= -->
                                <!-- PASO 4: CONFIRMAR -->
                                <!-- ================================= -->

                                <div class="paso-titulo">
                                    <span class="paso-numero">04</span>

                                    <div>
                                        <h3>Confirmar tu reserva</h3>
                                        <p>
                                            Revisa los datos y confirma tu horario.
                                        </p>
                                    </div>
                                </div>

                                <button type="submit"
                                        class="btn-reservar-final">

                                    <span>Confirmar reserva</span>
                                    <i class="fas fa-arrow-right"></i>

                                </button>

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

<style>

/* ==========================================
   CONTENEDOR GENERAL
========================================== */

.reserva-section {
    width: min(1100px, 94%);
    margin: 40px auto;
}

.reserva-container {
    background: #ffffff;
    border-radius: 20px;
    padding: 35px;
    border: 1px solid #e5e5e5;
    box-shadow: 0 12px 35px rgba(0,0,0,0.08);
}

/* ==========================================
   ENCABEZADO
========================================== */

.reserva-header {
    display: flex;
    align-items: center;
    gap: 20px;
    padding-bottom: 25px;
    margin-bottom: 30px;
    border-bottom: 1px solid #eeeeee;
}

.reserva-icon {
    width: 65px;
    height: 65px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 16px;
    background: #fff0f1;
    color: #e92332;
    font-size: 28px;
    flex-shrink: 0;
}

.reserva-header h2 {
    margin: 0;
    color: #151515;
    font-size: 30px;
    font-weight: 800;
}

.reserva-header p {
    margin: 7px 0 0;
    color: #777;
    font-size: 14px;
    line-height: 1.6;
}

.reserva-header strong {
    color: #e92332;
}

/* ==========================================
   PASOS
========================================== */

.paso-titulo {
    display: flex;
    align-items: center;
    gap: 15px;
    margin: 25px 0;
}

.paso-numero {
    display: flex;
    align-items: center;
    justify-content: center;
    min-width: 43px;
    height: 43px;
    border-radius: 12px;
    background: #e92332;
    color: #ffffff;
    font-weight: 800;
    box-shadow: 0 5px 12px rgba(233,35,50,0.18);
}

.paso-titulo h3 {
    margin: 0;
    font-size: 19px;
    color: #171717;
}

.paso-titulo p {
    margin: 5px 0 0;
    color: #777;
    font-size: 13px;
}

.paso-canchas {
    margin-top: 30px;
}

/* ==========================================
   SELECCIONAR SEDE
========================================== */

.seleccion-sede {
    padding: 24px;
    margin-bottom: 30px;
    border: 1px solid #e8e8e8;
    border-radius: 15px;
    background: #fafafa;
}

.seleccion-sede form {
    margin-top: 20px;
}

.seleccion-sede label {
    display: block;
    margin-bottom: 9px;
    font-weight: 700;
    color: #333;
    font-size: 14px;
}

.seleccion-sede label i {
    color: #e92332;
    margin-right: 7px;
}

.seleccion-sede select {
    width: 100%;
    padding: 15px;
    border: 1px solid #d7d7d7;
    border-radius: 10px;
    background: #ffffff;
    color: #222;
    font-family: 'Poppins', sans-serif;
    font-size: 14px;
    cursor: pointer;
    transition: 0.25s;
}

.seleccion-sede select:focus {
    outline: none;
    border-color: #e92332;
    box-shadow: 0 0 0 3px rgba(233,35,50,.10);
}

.aviso-sedes {
    margin-top: 15px;
    padding: 12px;
    border-radius: 9px;
    background: #fff5e5;
    color: #936000;
    font-size: 13px;
}

/* ==========================================
   SEDE SELECCIONADA
========================================== */

.sede-seleccionada {
    display: flex;
    align-items: center;
    gap: 16px;
    padding: 20px;
    background: #151515;
    color: white;
    border-radius: 14px;
    border-left: 5px solid #e92332;
}

.sede-icono {
    width: 48px;
    height: 48px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #2b2b2b;
    color: #e92332;
    border-radius: 12px;
    font-size: 21px;
}

.sede-seleccionada small {
    color: #e92332;
    font-size: 10px;
    font-weight: 800;
    letter-spacing: 1px;
}

.sede-seleccionada h3 {
    margin: 4px 0;
    font-size: 18px;
}

.sede-seleccionada p {
    margin: 0;
    color: #bbbbbb;
    font-size: 12px;
}

/* ==========================================
   MENSAJES DE SELECCION
========================================== */

.mensaje-seleccion,
.sin-canchas {
    padding: 40px 20px;
    margin-top: 20px;
    text-align: center;
    border: 1px dashed #dddddd;
    border-radius: 15px;
    background: #fafafa;
}

.mensaje-seleccion-icon,
.sin-canchas-icon {
    width: 65px;
    height: 65px;
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 0 auto 15px;
    border-radius: 18px;
    background: #fff0f1;
    color: #e92332;
    font-size: 27px;
}

.mensaje-seleccion h3,
.sin-canchas h3 {
    color: #171717;
    margin: 10px 0;
    font-size: 19px;
}

.mensaje-seleccion p,
.sin-canchas p {
    color: #777;
    font-size: 13px;
}

.sin-canchas span {
    display: block;
    margin-top: 10px;
    color: #e92332;
    font-size: 12px;
    font-weight: 700;
}

/* ==========================================
   CONTENIDO Y FORMULARIO
========================================== */

.reserva-content {
    display: grid;
    grid-template-columns: 1.3fr 0.7fr;
    gap: 35px;
    margin-top: 20px;
}

.reserva-form {
    width: 100%;
}

/* CAMPOS */

.form-group {
    margin-bottom: 20px;
}

.form-group label {
    display: block;
    margin-bottom: 8px;
    color: #333;
    font-size: 14px;
    font-weight: 700;
}

.form-group label i {
    color: #e92332;
    margin-right: 6px;
}

.form-group input,
.form-group select {
    width: 100%;
    box-sizing: border-box;
    padding: 14px 15px;
    border: 1px solid #d7d7d7;
    border-radius: 10px;
    background: #fafafa;
    color: #222;
    font-family: 'Poppins', sans-serif;
    font-size: 14px;
    transition: 0.25s;
}

.form-group input:focus,
.form-group select:focus {
    outline: none;
    border-color: #e92332;
    background: #ffffff;
    box-shadow: 0 0 0 3px rgba(233,35,50,0.10);
}

.form-group select option:disabled {
    color: #999;
}

/* DOS COLUMNAS */

.form-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 18px;
}

/* ==========================================
   DISPONIBILIDAD
========================================== */

.disponibilidad-container {
    margin: 10px 0 22px;
    padding: 20px;
    border: 1px solid #e5e5e5;
    border-radius: 12px;
    background: #fafafa;
}

.disponibilidad-container h3 {
    margin: 0 0 8px;
    color: #151515;
    font-size: 17px;
}

.disponibilidad-container h3 i {
    color: #e92332;
    margin-right: 7px;
}

.disponibilidad-container > p {
    color: #777;
    font-size: 13px;
    margin: 0 0 15px;
}

.leyenda-horarios {
    display: flex;
    gap: 20px;
    flex-wrap: wrap;
    margin-bottom: 15px;
    font-size: 12px;
    font-weight: 700;
}

.leyenda-libre {
    color: #168b45;
}

.leyenda-ocupado {
    color: #d92332;
}

.lista-horarios {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 10px;
}

.horario-item {
    padding: 12px 5px;
    text-align: center;
    border-radius: 9px;
    font-size: 11px;
    font-weight: 700;
    border: 1px solid;
}

.horario-item.libre {
    color: #168b45;
    background: #e9f8ef;
    border-color: #a8dfba;
}

.horario-item.reservado {
    color: #c92332;
    background: #fff0f0;
    border-color: #ffc3c7;
}

.mensaje-horarios {
    grid-column: 1 / -1;
    text-align: center;
    padding: 15px;
    color: #777;
    font-size: 13px;
}

.mensaje-disponibilidad {
    margin-top: 12px;
    color: #c92332;
    font-size: 13px;
    font-weight: 700;
}

/* ==========================================
   BOTON CONFIRMAR
========================================== */

.btn-reservar-final {
    width: 100%;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
    border: none;
    padding: 16px;
    border-radius: 10px;
    background: #e92332;
    color: #ffffff;
    font-family: 'Poppins', sans-serif;
    font-size: 15px;
    font-weight: 800;
    cursor: pointer;
    transition: 0.25s;
}

.btn-reservar-final:hover {
    background: #c81726;
    transform: translateY(-2px);
    box-shadow: 0 10px 20px rgba(233,35,50,0.25);
}

/* ==========================================
   RESUMEN
========================================== */

.resumen-reserva {
    align-self: start;
    background: #151515;
    color: #ffffff;
    border-radius: 16px;
    padding: 25px;
    border-top: 5px solid #e92332;
    box-shadow: 0 10px 25px rgba(0,0,0,0.15);
}

.resumen-header {
    display: flex;
    gap: 13px;
    align-items: center;
    margin-bottom: 22px;
}

.resumen-header > i {
    width: 48px;
    height: 48px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 12px;
    background: #2a2a2a;
    color: #e92332;
    font-size: 20px;
}

.resumen-header h3 {
    margin: 0;
    font-size: 18px;
}

.resumen-header p {
    margin: 4px 0 0;
    color: #aaaaaa;
    font-size: 12px;
}

.resumen-item {
    display: flex;
    justify-content: space-between;
    gap: 15px;
    padding: 13px 0;
    border-bottom: 1px solid #303030;
    font-size: 13px;
}

.resumen-item span {
    color: #bbbbbb;
}

.resumen-item span i {
    color: #e92332;
    margin-right: 5px;
}

.resumen-item strong {
    text-align: right;
}

.resumen-item.total {
    margin-top: 12px;
    padding-top: 18px;
    border-bottom: none;
    border-top: 1px solid #555555;
    font-size: 16px;
}

.resumen-item.total span {
    color: #ffffff;
    font-weight: 700;
}

.resumen-item.total strong {
    color: #e92332;
    font-size: 22px;
}

.reserva-info {
    margin-top: 18px;
    padding: 12px;
    border-radius: 10px;
    background: #222222;
    color: #bbbbbb;
    font-size: 12px;
    line-height: 1.5;
}

.reserva-info i {
    color: #e92332;
    margin-right: 5px;
}

/* ==========================================
   ALERTAS
========================================== */

.alert-error,
.alert-success {
    padding: 14px;
    border-radius: 10px;
    margin-bottom: 20px;
    text-align: center;
}

.alert-error {
    background: #fff0f0;
    border: 1px solid #ffb6b6;
    color: #c9202b;
}

.alert-success {
    background: #e9f8ef;
    border: 1px solid #a8dfba;
    color: #168b45;
}

/* ==========================================
   RESPONSIVE
========================================== */

@media (max-width: 850px) {

    .reserva-content {
        grid-template-columns: 1fr;
    }

    .resumen-reserva {
        width: auto;
    }

}

@media (max-width: 600px) {

    .reserva-container {
        padding: 20px;
    }

    .reserva-header {
        align-items: flex-start;
        gap: 12px;
    }

    .reserva-header h2 {
        font-size: 23px;
    }

    .reserva-icon {
        width: 50px;
        height: 50px;
        font-size: 22px;
    }

    .form-row {
        grid-template-columns: 1fr;
        gap: 0;
    }

    .lista-horarios {
        grid-template-columns: repeat(2, 1fr);
    }

    .seleccion-sede {
        padding: 18px;
    }

}

</style>

<script>

document.addEventListener("DOMContentLoaded", function () {

    const cancha = document.getElementById("canchaSelect");
    const fecha = document.getElementById("fechaReserva");
    const inicio = document.getElementById("horaInicio");
    const fin = document.getElementById("horaFin");
    const lista = document.getElementById("listaHorarios");
    const mensaje = document.getElementById("mensajeDisponibilidad");
    const formulario = document.getElementById("formReserva");

    // Si todavía no hay canchas disponibles,
    // no ejecutar el sistema de disponibilidad.
    if (!cancha || !fecha || !inicio || !fin ||
        !lista || !mensaje || !formulario) {
        return;
    }

    const resumen = document.getElementById("resumenReserva");
    const resumenCancha = document.getElementById("resumenCancha");
    const resumenFecha = document.getElementById("resumenFecha");
    const resumenHorario = document.getElementById("resumenHorario");
    const resumenTotal = document.getElementById("resumenTotal");

    const contexto = "${pageContext.request.contextPath}";

    let reservas = [];
    let consultaValida = false;

    const horas = [
        "08:00", "09:00", "10:00", "11:00",
        "12:00", "13:00", "14:00", "15:00",
        "16:00", "17:00", "18:00", "19:00",
        "20:00", "21:00"
    ];

    // Fecha mínima: hoy.
    const hoy = new Date();

    const fechaLocal = [
        hoy.getFullYear(),
        String(hoy.getMonth() + 1).padStart(2, "0"),
        String(hoy.getDate()).padStart(2, "0")
    ].join("-");

    fecha.min = fechaLocal;

    // Comprobar si un horario se cruza con una reserva.
    function ocupado(horaInicio, horaFin) {

        return reservas.some(r =>
            horaInicio < r.horaFin &&
            horaFin > r.horaInicio
        );

    }

    // Consultar disponibilidad al servidor.
    async function consultarDisponibilidad() {

        const canchaId = cancha.value;
        const fechaValor = fecha.value;

        reservas = [];
        consultaValida = false;

        inicio.value = "";
        fin.value = "";

        mensaje.textContent = "";

        resumen.style.display = "none";

        if (!canchaId || !fechaValor) {

            lista.innerHTML =
                '<p class="mensaje-horarios">Selecciona una cancha y una fecha.</p>';

            return;
        }

        if (fechaValor < fechaLocal) {

            lista.innerHTML =
                '<p class="mensaje-horarios">No puedes consultar fechas pasadas.</p>';

            mensaje.textContent = "Selecciona una fecha válida.";

            return;
        }

        lista.innerHTML =
            '<p class="mensaje-horarios">Consultando disponibilidad...</p>';

        try {

            const respuesta = await fetch(
                contexto + "/reservas/horarios?canchaId=" +
                encodeURIComponent(canchaId) +
                "&fecha=" + encodeURIComponent(fechaValor)
            );

            if (!respuesta.ok) {
                throw new Error(
                    "No se pudo consultar la disponibilidad."
                );
            }

            reservas = await respuesta.json();
            consultaValida = true;

            lista.innerHTML = "";

            horas.forEach((hora, index) => {

                const siguiente = horas[index + 1] || "22:00";

                const estaOcupado = ocupado(hora, siguiente);

                const elemento = document.createElement("div");

                elemento.className = "horario-item " +
                    (estaOcupado ? "reservado" : "libre");

                elemento.textContent = hora + " - " + siguiente +
                    (estaOcupado ? " | Reservado" : " | Disponible");

                lista.appendChild(elemento);

            });

            actualizarOpciones();

        } catch (error) {

            consultaValida = false;

            lista.innerHTML =
                '<p class="mensaje-horarios">No se pudo cargar la disponibilidad.</p>';

            mensaje.textContent = error.message;

        }

    }

    // Actualizar opciones de inicio y fin.
    function actualizarOpciones() {

        Array.from(inicio.options).forEach(option => {

            if (!option.value) return;

            const estaOcupado = ocupado(
                option.value,
                siguienteHora(option.value)
            );

            option.disabled = estaOcupado;

        });

        if (inicio.selectedOptions[0]?.disabled) {
            inicio.value = "";
        }

        const horaInicio = inicio.value;

        Array.from(fin.options).forEach(option => {

            if (!option.value) return;

            const esValido = !horaInicio ||
                (
                    option.value > horaInicio &&
                    !ocupado(horaInicio, option.value)
                );

            option.disabled = !esValido;

        });

        if (fin.selectedOptions[0]?.disabled) {
            fin.value = "";
        }

        actualizarResumen();

    }

    function siguienteHora(hora) {

        const indice = horas.indexOf(hora);

        return horas[indice + 1] || "22:00";

    }

    // Actualizar resumen y monto.
    function actualizarResumen() {

        if (!cancha.value || !fecha.value ||
            !inicio.value || !fin.value) {

            resumen.style.display = "none";

            return;
        }

        const opcionCancha = cancha.selectedOptions[0];

        const precio = Number(
            opcionCancha.dataset.precio || 0
        );

        const minutos =
            convertirMinutos(fin.value) -
            convertirMinutos(inicio.value);

        if (minutos <= 0) {

            resumen.style.display = "none";

            return;
        }

        const total = precio * minutos / 60;

        resumenCancha.textContent =
            opcionCancha.textContent.trim();

        resumenFecha.textContent = fecha.value;

        resumenHorario.textContent =
            inicio.value + " - " + fin.value;

        resumenTotal.textContent =
            "S/ " + total.toFixed(2);

        resumen.style.display = "block";

    }

    function convertirMinutos(hora) {

        const partes = hora.split(":");

        return Number(partes[0]) * 60 +
               Number(partes[1]);

    }

    // EVENTOS
    cancha.addEventListener("change", consultarDisponibilidad);

    fecha.addEventListener("change", consultarDisponibilidad);

    inicio.addEventListener("change", actualizarOpciones);

    fin.addEventListener("change", actualizarResumen);

    // VALIDACIÓN FINAL
    formulario.addEventListener("submit", function (event) {

        if (!consultaValida) {

            event.preventDefault();

            alert(
                "Primero debes consultar la disponibilidad de la cancha."
            );

            return;
        }

        if (!inicio.value || !fin.value) {

            event.preventDefault();

            alert(
                "Selecciona la hora de inicio y la hora de fin."
            );

            return;
        }

        if (ocupado(inicio.value, fin.value)) {

            event.preventDefault();

            mensaje.textContent =
                "Este horario ya fue reservado. Selecciona otro.";

            alert(
                "¡Horario no disponible!\n\n" +
                "Otro usuario ya reservó este horario. " +
                "Por favor, selecciona otro."
            );

        }

    });

});

</script>

<jsp:include page="includes/footer.jsp" />
