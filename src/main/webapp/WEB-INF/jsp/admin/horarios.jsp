
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="es"><head><meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Horarios | CanchaGO</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin/horarios.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/canchago-ui.css">
</head><body class="admin-body cg-admin"><div class="admin-container">
<jsp:include page="../includes/admin-nav.jsp" />

<main class="admin-main horarios-page">

    <section class="horarios-container">

        <%-- ENCABEZADO --%>
        <div class="horarios-header">
            <div>
                <span class="subtitulo">PANEL DE ADMINISTRACIÓN</span>
                <h1>Gestión de <span>Horarios</span></h1>
                <p>Configura la disponibilidad y administra los horarios de tus canchas.</p>
            </div>

            <div class="icono-header">
                <i class="fas fa-calendar-alt"></i>
            </div>
        </div>

        <%-- MENSAJES --%>
        <c:if test="${not empty success}">
            <div class="mensaje mensaje-success">
                <i class="fas fa-check-circle"></i>
                ${success}
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="mensaje mensaje-error">
                <i class="fas fa-exclamation-circle"></i>
                ${error}
            </div>
        </c:if>

        <%-- SELECCIONAR CANCHA --%>
        <div class="horario-card">

            <div class="card-titulo">
                <i class="fas fa-futbol"></i>
                <h2>Seleccionar cancha</h2>
            </div>

            <form action="${pageContext.request.contextPath}/admin/horarios"
                  method="get"
                  class="form-seleccion">

                <div class="form-grupo">
                    <label for="canchaId">Selecciona una cancha</label>

                    <select name="canchaId" id="canchaId" required>
                        <option value="">-- Selecciona una cancha --</option>

                        <c:forEach var="cancha" items="${canchas}">
                            <option value="${cancha.id}"
                                <c:if test="${canchaSeleccionada == cancha.id}">
                                    selected
                                </c:if>>
                                ${cancha.nombre} - ${cancha.tipo}
                            </option>
                        </c:forEach>

                    </select>
                </div>

                <button type="submit" class="btn-rojo">
                    <i class="fas fa-search"></i>
                    Consultar
                </button>

            </form>
        </div>

        <c:if test="${not empty canchaSeleccionada}">

            <%-- REGISTRAR HORARIO REGULAR --%>
            <div class="horario-card">

                <div class="card-titulo">
                    <i class="fas fa-clock"></i>
                    <h2>Configurar horario semanal</h2>
                </div>

                <p class="descripcion">
                    Define las horas de atención para cada día de la semana.
                </p>

                <form action="${pageContext.request.contextPath}/admin/horarios/guardar"
                      method="post"
                      class="form-grid">

                    <input type="hidden" name="canchaId"
                           value="${canchaSeleccionada}">

                    <div class="form-grupo">
                        <label for="diaSemana">Día de la semana</label>

                        <select name="diaSemana" id="diaSemana" required>
                            <option value="">Seleccionar día</option>
                            <option value="MONDAY">Lunes</option>
                            <option value="TUESDAY">Martes</option>
                            <option value="WEDNESDAY">Miércoles</option>
                            <option value="THURSDAY">Jueves</option>
                            <option value="FRIDAY">Viernes</option>
                            <option value="SATURDAY">Sábado</option>
                            <option value="SUNDAY">Domingo</option>
                        </select>
                    </div>

                    <div class="form-grupo">
                        <label for="horaInicio">Hora de apertura</label>
                        <input type="time" id="horaInicio"
                               name="horaInicio" required>
                    </div>

                    <div class="form-grupo">
                        <label for="horaFin">Hora de cierre</label>
                        <input type="time" id="horaFin"
                               name="horaFin" required>
                    </div>

                    <button type="submit" class="btn-rojo btn-completo">
                        <i class="fas fa-plus-circle"></i>
                        Registrar horario
                    </button>

                </form>

            </div>

            <%-- BLOQUEAR HORARIO --%>
            <div class="horario-card">

                <div class="card-titulo">
                    <i class="fas fa-ban"></i>
                    <h2>Bloquear horario específico</h2>
                </div>

                <p class="descripcion">
                    Bloquea una franja horaria por mantenimiento u otros motivos.
                </p>

                <form action="${pageContext.request.contextPath}/admin/horarios/bloquear"
                      method="post"
                      class="form-grid">

                    <input type="hidden" name="canchaId"
                           value="${canchaSeleccionada}">

                    <div class="form-grupo">
                        <label for="fecha">Fecha del bloqueo</label>
                        <input type="date" id="fecha" name="fecha"
                               min="${fechaMinima}" required>
                    </div>

                    <div class="form-grupo">
                        <label for="bloqueoInicio">Hora de inicio</label>
                        <input type="time" id="bloqueoInicio"
                               name="horaInicio" required>
                    </div>

                    <div class="form-grupo">
                        <label for="bloqueoFin">Hora de finalización</label>
                        <input type="time" id="bloqueoFin"
                               name="horaFin" required>
                    </div>

                    <button type="submit" class="btn-bloquear btn-completo">
                        <i class="fas fa-lock"></i>
                        Bloquear horario
                    </button>

                </form>

            </div>

            <%-- LISTADO DE HORARIOS --%>
            <div class="horario-card">

                <div class="card-titulo">
                    <i class="fas fa-list-alt"></i>
                    <h2>Horarios registrados</h2>
                </div>

                <c:choose>

                    <c:when test="${not empty horarios}">

                        <div class="tabla-responsive">

                            <table class="tabla-horarios">

                                <thead>
                                    <tr>
                                        <th>Tipo</th>
                                        <th>Día / Fecha</th>
                                        <th>Inicio</th>
                                        <th>Fin</th>
                                        <th>Estado</th>
                                        <th>Acciones</th>
                                    </tr>
                                </thead>

                                <tbody>

                                    <c:forEach var="horario" items="${horarios}">

                                        <tr>

                                            <td>
                                                <c:choose>
                                                    <c:when test="${horario.tipo == 'REGULAR'}">
                                                        <span class="tipo-regular">Regular</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="tipo-bloqueo">Bloqueo</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>

                                            <td>
                                                <c:choose>
                                                    <c:when test="${horario.tipo == 'REGULAR'}">
                                                        <c:choose>
                                                            <c:when test="${horario.diaSemana == 'MONDAY'}">Lunes</c:when>
                                                            <c:when test="${horario.diaSemana == 'TUESDAY'}">Martes</c:when>
                                                            <c:when test="${horario.diaSemana == 'WEDNESDAY'}">Miércoles</c:when>
                                                            <c:when test="${horario.diaSemana == 'THURSDAY'}">Jueves</c:when>
                                                            <c:when test="${horario.diaSemana == 'FRIDAY'}">Viernes</c:when>
                                                            <c:when test="${horario.diaSemana == 'SATURDAY'}">Sábado</c:when>
                                                            <c:when test="${horario.diaSemana == 'SUNDAY'}">Domingo</c:when>
                                                        </c:choose>
                                                    </c:when>
                                                    <c:otherwise>
                                                        ${horario.fechaEspecifica}
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>

                                            <td>${horario.horaInicio}</td>
                                            <td>${horario.horaFin}</td>

                                            <td>
                                                <c:choose>
                                                    <c:when test="${horario.activo}">
                                                        <span class="estado-activo">Activo</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="estado-inactivo">Inactivo</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>

                                            <td class="acciones">

                                                <form action="${pageContext.request.contextPath}/admin/horarios/estado/${horario.id}"
                                                      method="post">

                                                    <input type="hidden" name="activo"
                                                           value="${!horario.activo}">

                                                    <button type="submit"
                                                            class="btn-estado"
                                                            title="Cambiar estado">
                                                        <c:choose>
                                                            <c:when test="${horario.activo}">
                                                                <i class="fas fa-toggle-on"></i>
                                                                Deshabilitar
                                                            </c:when>
                                                            <c:otherwise>
                                                                <i class="fas fa-toggle-off"></i>
                                                                Habilitar
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </button>

                                                </form>

                                                <form action="${pageContext.request.contextPath}/admin/horarios/eliminar/${horario.id}"
                                                      method="post"
                                                      onsubmit="return confirm('¿Deseas eliminar este horario?');">

                                                    <button type="submit"
                                                            class="btn-eliminar"
                                                            title="Eliminar horario">
                                                        <i class="fas fa-trash-alt"></i>
                                                    </button>

                                                </form>

                                            </td>

                                        </tr>

                                    </c:forEach>

                                </tbody>

                            </table>

                        </div>

                    </c:when>

                    <c:otherwise>

                        <div class="sin-horarios">
                            <i class="fas fa-calendar-times"></i>
                            <h3>No hay horarios registrados</h3>
                            <p>Comienza configurando los horarios de esta cancha.</p>
                        </div>

                    </c:otherwise>

                </c:choose>

            </div>

        </c:if>

    </section>

    <jsp:include page="../includes/footer-content.jsp" />
</main>

</div></body></html>

<script>
document.addEventListener("DOMContentLoaded", function () {

    const inicio = document.getElementById("horaInicio");
    const fin = document.getElementById("horaFin");

    const bloqueoInicio = document.getElementById("bloqueoInicio");
    const bloqueoFin = document.getElementById("bloqueoFin");

    function validarHoras(campoInicio, campoFin) {

        if (!campoInicio || !campoFin) return;

        campoFin.addEventListener("change", function () {
            if (campoInicio.value && campoFin.value &&
                campoFin.value <= campoInicio.value) {

                alert("La hora de finalización debe ser posterior a la hora de inicio.");
                campoFin.value = "";
            }
        });

        campoInicio.addEventListener("change", function () {
            if (campoInicio.value && campoFin.value &&
                campoFin.value <= campoInicio.value) {

                campoFin.value = "";
            }
        });
    }

    validarHoras(inicio, fin);
    validarHoras(bloqueoInicio, bloqueoFin);

});
</script>
