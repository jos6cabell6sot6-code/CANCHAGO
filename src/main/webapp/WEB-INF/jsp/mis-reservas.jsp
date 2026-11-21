
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<jsp:include page="includes/header.jsp" />

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/mis-reservas.css">

<main>
    <section class="container-reservas">

        <h2>
            <i class="fas fa-calendar-check"></i>
            Mis <span>Reservas</span>
        </h2>

        <%-- MENSAJE DE ÉXITO --%>
        <c:if test="${not empty success}">
            <div class="alert-success">
                <i class="fas fa-check-circle"></i>
                ${success}
            </div>
        </c:if>

        <%-- MENSAJE DE ERROR --%>
        <c:if test="${not empty error}">
            <div class="alert-error">
                <i class="fas fa-exclamation-circle"></i>
                ${error}
            </div>
        </c:if>

        <c:choose>

            <%-- EXISTEN RESERVAS --%>
            <c:when test="${not empty reservas}">

                <div class="reservas-lista">

                    <c:forEach var="reserva" items="${reservas}">

                        <div class="glass-card">

                            <%-- ESTADO DE LA RESERVA --%>
                            <div class="reserva-status ${reserva.estado}">

                                <c:choose>
                                    <c:when test="${reserva.estado == 'PENDIENTE'}">
                                        <i class="fas fa-clock"></i>
                                        Pendiente
                                    </c:when>

                                    <c:when test="${reserva.estado == 'CONFIRMADA'}">
                                        <i class="fas fa-check-circle"></i>
                                        Confirmada
                                    </c:when>

                                    <c:when test="${reserva.estado == 'FINALIZADA'}">
                                        <i class="fas fa-flag-checkered"></i>
                                        Finalizada
                                    </c:when>

                                    <c:when test="${reserva.estado == 'ANULADA'}">
                                        <i class="fas fa-times-circle"></i>
                                        Anulada
                                    </c:when>

                                    <c:otherwise>
                                        ${reserva.estado}
                                    </c:otherwise>
                                </c:choose>

                            </div>

                            <%-- INFORMACIÓN DE LA RESERVA --%>
                            <div class="reserva-info">

                                <h3>
                                    <i class="fas fa-futbol"></i>
                                    ${reserva.cancha.nombre}
                                </h3>

                                <p>
                                    <strong>
                                        <i class="fas fa-calendar-day"></i>
                                        Fecha:
                                    </strong>
                                    ${reserva.fechaReserva.dayOfMonth}/${reserva.fechaReserva.monthValue}/${reserva.fechaReserva.year}
                                </p>

                                <p>
                                    <strong>
                                        <i class="fas fa-clock"></i>
                                        Horario:
                                    </strong>
                                    ${reserva.horaInicio} - ${reserva.horaFin}
                                </p>

                                <p class="monto">
                                    <strong>
                                        <i class="fas fa-money-bill-wave"></i>
                                        Total:
                                    </strong>
                                    S/ ${reserva.montoTotal}
                                </p>

                            </div>

                            <%-- BOTONES DE ACCIÓN --%>
                            <div class="reserva-acciones">

                                <%-- PAGAR --%>
                                <c:if test="${reserva.estado == 'PENDIENTE'}">

                                    <a href="${pageContext.request.contextPath}/pago/${reserva.id}"
                                       class="btn-pagar">
                                        <i class="fas fa-credit-card"></i>
                                        Pagar
                                    </a>

                                </c:if>

                                <%-- ANULAR --%>
                                <c:if test="${reserva.estado == 'PENDIENTE' or reserva.estado == 'CONFIRMADA'}">

                                    <form action="${pageContext.request.contextPath}/reservas/cancelar/${reserva.id}"
                                          method="post"
                                          onsubmit="return confirm('¿Estás seguro de que deseas anular esta reserva?');">

                                        <button type="submit" class="btn-cancelar">
                                            <i class="fas fa-times-circle"></i>
                                            Anular
                                        </button>

                                    </form>

                                </c:if>

                            </div>

                        </div>

                    </c:forEach>

                </div>

            </c:when>

            <%-- NO EXISTEN RESERVAS --%>
            <c:otherwise>

                <div class="sin-reservas">

                    <i class="fas fa-calendar-times fa-3x"></i>

                    <h3>No tienes reservas registradas</h3>

                    <p>
                        Aún no tienes ninguna reserva registrada.
                        ¡Reserva tu cancha y disfruta tu partido!
                    </p>

                    <a href="${pageContext.request.contextPath}/reservas"
                       class="btn-reservar">

                        <i class="fas fa-calendar-plus"></i>
                        Reservar ahora

                    </a>

                </div>

            </c:otherwise>

        </c:choose>

    </section>
</main>

<jsp:include page="includes/footer.jsp" />
