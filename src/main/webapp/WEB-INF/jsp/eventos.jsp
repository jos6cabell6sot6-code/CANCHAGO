<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<jsp:include page="includes/header.jsp" />

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/eventos.css">

<main>

    <!-- =========================================
         HERO EVENTOS
    ========================================== -->

    <section class="hero-eventos">

        <div class="hero-eventos-content">

            <span class="hero-badge">
                <i class="fas fa-trophy"></i>
                CANCHA LA 10
            </span>

            <h1>Eventos Deportivos</h1>

            <p>
                Participa en torneos, competencias y eventos deportivos.
                Vive la pasión del deporte junto a nosotros.
            </p>

            <a href="#proximos-eventos" class="btn-ver-eventos">
                Ver eventos
                <i class="fas fa-arrow-down"></i>
            </a>

        </div>

    </section>


    <!-- =========================================
         PRÓXIMOS EVENTOS
    ========================================== -->

    <section class="section-card" id="proximos-eventos">

        <div class="glass-card">

            <div class="section-title">

                <div>
                    <span class="section-subtitle">
                        CALENDARIO DEPORTIVO
                    </span>

                    <h2>
                        <i class="fas fa-calendar-alt"></i>
                        Próximos Eventos
                    </h2>
                </div>

                <div class="eventos-contador">
                    <i class="fas fa-calendar-check"></i>
                    Eventos disponibles
                </div>

            </div>


            <!-- LISTA DE EVENTOS -->

            <div class="eventos-destacados">

                <c:forEach var="evento" items="${eventos}">

                    <article class="evento-destacado">


                        <!-- IMAGEN -->

                        <div class="evento-img">

                            <img src="${pageContext.request.contextPath}${evento.imagenUrl != null ? evento.imagenUrl : '/img/eventos/default.jpg'}"
                                 alt="${evento.titulo}">


                            <!-- ESTADO -->

                            <div class="evento-estado ${evento.estado}">

                                <span>

                                    <c:choose>

                                        <c:when test="${evento.estado == 'PROXIMO'}">
                                            <i class="fas fa-clock"></i>
                                        </c:when>

                                        <c:when test="${evento.estado == 'EN_CURSO'}">
                                            <i class="fas fa-play-circle"></i>
                                        </c:when>

                                        <c:otherwise>
                                            <i class="fas fa-flag-checkered"></i>
                                        </c:otherwise>

                                    </c:choose>

                                    ${evento.estado}

                                </span>

                            </div>

                        </div>


                        <!-- INFORMACIÓN -->

                        <div class="evento-detalles">


                            <div class="evento-header">

                                <h3>${evento.titulo}</h3>

                            </div>


                            <p class="evento-descripcion">
                                ${evento.descripcion}
                            </p>


                            <!-- DATOS DEL EVENTO -->

                            <div class="evento-info-grid">


                                <div class="evento-info-item">

                                    <div class="info-icon">
                                        <i class="fas fa-calendar-day"></i>
                                    </div>

                                    <div>
                                        <small>Fecha</small>

                                        <span>
                                            ${evento.fechaEvento.dayOfMonth}/
                                            ${evento.fechaEvento.monthValue}/
                                            ${evento.fechaEvento.year}
                                        </span>
                                    </div>

                                </div>


                                <div class="evento-info-item">

                                    <div class="info-icon">
                                        <i class="fas fa-clock"></i>
                                    </div>

                                    <div>
                                        <small>Horario</small>

                                        <span>
                                            ${evento.horaInicio}
                                            -
                                            ${evento.horaFin}
                                        </span>
                                    </div>

                                </div>


                                <div class="evento-info-item">

                                    <div class="info-icon">
                                        <i class="fas fa-map-marker-alt"></i>
                                    </div>

                                    <div>
                                        <small>Ubicación</small>

                                        <span>
                                            ${evento.ubicacion}
                                        </span>
                                    </div>

                                </div>


                                <div class="evento-info-item">

                                    <div class="info-icon">
                                        <i class="fas fa-users"></i>
                                    </div>

                                    <div>
                                        <small>Capacidad</small>

                                        <span>
                                            ${evento.capacidad} personas
                                        </span>
                                    </div>

                                </div>

                            </div>


                            <!-- BOTÓN -->

                            <div class="evento-footer">

                                <a href="${pageContext.request.contextPath}/reservas"
                                   class="btn-inscribirse">

                                    <i class="fas fa-ticket-alt"></i>

                                    Inscribirme ahora

                                </a>

                            </div>

                        </div>

                    </article>

                </c:forEach>


                <!-- SIN EVENTOS -->

                <c:if test="${empty eventos}">

                    <div class="empty-eventos">

                        <div class="empty-eventos-icon">

                            <i class="fas fa-calendar-times"></i>

                        </div>

                        <h3>
                            No hay eventos programados
                        </h3>

                        <p>
                            Actualmente no tenemos eventos disponibles.
                            Pronto tendremos nuevas actividades deportivas.
                        </p>

                    </div>

                </c:if>

            </div>

        </div>

    </section>


    <!-- =========================================
         NEWSLETTER
    ========================================== -->

    <section class="newsletter-section">

        <div class="newsletter