<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<jsp:include page="includes/header.jsp" />

<main>

    <section class="section-card">

        <div class="glass-card">

            <!-- TÍTULO -->

            <h2>
                <i class="fas fa-dollar-sign"></i>
                Lista de Precios
            </h2>


            <!-- DESCRIPCIÓN -->

            <p class="precios-descripcion">
                Consulta nuestras tarifas y elige la cancha ideal para disfrutar tu partido.
            </p>


            <!-- TABLA DE PRECIOS -->

            <div class="precios-tabla">

                <table class="tabla-precios">

                    <thead>

                        <tr>
                            <th>
                                <i class="fas fa-futbol"></i>
                                Cancha
                            </th>

                            <th>
                                <i class="fas fa-tag"></i>
                                Tipo
                            </th>

                            <th>
                                <i class="fas fa-money-bill-wave"></i>
                                Precio x Hora
                            </th>

                            <th>
                                <i class="fas fa-users"></i>
                                Capacidad
                            </th>
                        </tr>

                    </thead>


                    <tbody>

                        <c:forEach var="cancha" items="${canchas}">

                            <tr>

                                <!-- NOMBRE -->

                                <td>
                                    <div class="nombre-cancha">

                                        <i class="fas fa-futbol"></i>

                                        <strong>${cancha.nombre}</strong>

                                    </div>
                                </td>


                                <!-- TIPO -->

                                <td>

                                    <span class="badge-tipo">
                                        ${cancha.tipo}
                                    </span>

                                </td>


                                <!-- PRECIO -->

                                <td>

                                    <span class="precio">

                                        <i class="fas fa-money-bill-wave"></i>

                                        S/ ${cancha.precioHora}

                                    </span>

                                </td>


                                <!-- CAPACIDAD -->

                                <td>

                                    <span class="capacidad">

                                        <i class="fas fa-users"></i>

                                        ${cancha.capacidad} personas

                                    </span>

                                </td>

                            </tr>

                        </c:forEach>


                        <!-- SI NO HAY CANCHAS -->

                        <c:if test="${empty canchas}">

                            <tr>

                                <td colspan="4">

                                    <div class="sin-precios">

                                        <i class="fas fa-info-circle"></i>

                                        <p>
                                            No hay precios disponibles en este momento.
                                        </p>

                                    </div>

                                </td>

                            </tr>

                        </c:if>

                    </tbody>

                </table>

            </div>


            <!-- INFORMACIÓN ADICIONAL -->

            <div class="info-precios">

                <div class="info-precio-card">

                    <div class="info-precio-icon">
                        <i class="fas fa-clock"></i>
                    </div>

                    <div>
                        <h4>Reserva por horas</h4>

                        <p>
                            Elige el horario que mejor se adapte a tu disponibilidad.
                        </p>
                    </div>

                </div>


                <div class="info-precio-card">

                    <div class="info-precio-icon">
                        <i class="fas fa-calendar-check"></i>
                    </div>

                    <div>
                        <h4>Reserva fácil</h4>

                        <p>
                            Selecciona tu cancha, fecha y horario desde nuestra plataforma.
                        </p>
                    </div>

                </div>


                <div class="info-precio-card">

                    <div class="info-precio-icon">
                        <i class="fas fa-credit-card"></i>
                    </div>

                    <div>
                        <h4>Pago seguro</h4>

                        <p>
                            Contamos con diferentes métodos para realizar tu pago.
                        </p>
                    </div>

                </div>

            </div>


            <!-- BOTÓN -->

            <div class="precios-accion">

                <c:set var="esPersonal" value="${pageContext.request.isUserInRole('CAJERO') or pageContext.request.isUserInRole('ADMIN')}"/>
                <a href="${pageContext.request.contextPath}${esPersonal ? '/admin/agenda' : '/reservas'}"
                   class="btn-reservar">

                    <i class="fas fa-calendar-plus"></i>

                    ${esPersonal ? 'Ver agenda de canchas' : 'Reservar una cancha'}

                </a>

            </div>

        </div>

    </section>

</main>


<link rel="stylesheet" href="${pageContext.request.contextPath}/css/vistas/precios-1.css">


<jsp:include page="includes/footer.jsp" />
