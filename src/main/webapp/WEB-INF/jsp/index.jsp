
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<jsp:include page="includes/header.jsp" />

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/index.css">

<main class="cg-home">

    <!-- =====================================
         HERO PRINCIPAL CANCHAGO
    ====================================== -->
    <section class="hero-section">

        <div class="hero-content">

            <span class="hero-badge">
                <i class="fas fa-circle"></i>
                TODO EL PERÚ · CANCHAS DISPONIBLES
            </span>

            <h1>
                Busca.<br>
                <span class="highlight">Reserva.</span><br>
                Juega.
            </h1>

            <p>
                Encuentra tu cancha ideal, elige tu horario
                y reserva en minutos.
                Todo con <strong>CanchaGO.</strong>
            </p>

            <div class="hero-buttons">

                <a href="${pageContext.request.contextPath}/canchas"
                   class="btn-primary">
                    Buscar canchas
                    <i class="fas fa-arrow-right"></i>
                </a>

                <c:choose>
                    <c:when test="${empty pageContext.request.userPrincipal}">
                        <a href="${pageContext.request.contextPath}/registro"
                           class="btn-secondary">
                            <i class="fas fa-user-plus"></i>
                            Registrarme
                        </a>
                    </c:when>

                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/mis-reservas"
                           class="btn-secondary">
                            <i class="fas fa-calendar-check"></i>
                            Mis reservas
                        </a>
                    </c:otherwise>
                </c:choose>

            </div>

            <div class="hero-benefits">
                <span><i class="fas fa-bolt"></i> Reserva fácil</span>
                <span><i class="fas fa-credit-card"></i> Pagos seguros</span>
                <span><i class="fas fa-qrcode"></i> Acceso QR</span>
                <span><i class="fas fa-clock"></i> Disponible 24/7</span>
            </div>

        </div>

        <!-- ESTADÍSTICAS -->
        <div class="hero-stats">

            <div class="stat">
                <i class="fas fa-futbol"></i>
                <h3>8+</h3>
                <p>Canchas deportivas</p>
            </div>

            <div class="stat">
                <i class="fas fa-users"></i>
                <h3>500+</h3>
                <p>Jugadores</p>
            </div>

            <div class="stat">
                <i class="fas fa-calendar-check"></i>
                <h3>1000+</h3>
                <p>Reservas realizadas</p>
            </div>

        </div>

    </section>


    <!-- =====================================
         CANCHAS DESTACADAS
    ====================================== -->
    <section class="section-card cg-featured">

        <div class="section-heading">
            <div>
                <span class="section-label">ENCUENTRA TU CANCHA</span>
                <h2>Juega donde quieras.</h2>
                <p>Descubre espacios deportivos y reserva tu próximo partido.</p>
            </div>

            <a href="${pageContext.request.contextPath}/canchas"
               class="section-link">
                Ver todas las canchas
                <i class="fas fa-arrow-right"></i>
            </a>
        </div>

        <div class="canchas-grid">

            <c:forEach var="cancha" items="${canchasDestacadas}">

                <article class="cancha-card-3d">

                    <div class="cancha-img">

                        <img
                            src="${pageContext.request.contextPath}${cancha.imagenUrl != null ? cancha.imagenUrl : '/img/canchas/default.jpg'}"
                            alt="${cancha.nombre}"
                            loading="lazy">

                        <span class="cancha-badge">
                            <i class="fas fa-check-circle"></i>
                            Disponible
                        </span>

                    </div>

                    <div class="cancha-info">

                        <h3>${cancha.nombre}</h3>

                        <p class="cancha-tipo">
                            <i class="fas fa-futbol"></i>
                            ${cancha.tipo}
                        </p>

                        <div class="cancha-card-bottom">

                            <div>
                                <span class="precio-label">Desde</span>

                                <p class="cancha-precio">
                                    S/ ${cancha.precioHora}
                                    <small>/ hora</small>
                                </p>
                            </div>

                            <a href="${pageContext.request.contextPath}/reservas"
                               class="btn-reservar">
                                Reservar
                                <i class="fas fa-arrow-right"></i>
                            </a>

                        </div>

                    </div>

                </article>

            </c:forEach>

            <c:if test="${empty canchasDestacadas}">
                <div class="empty-state">
                    <i class="fas fa-futbol"></i>
                    <h3>Próximamente nuevas canchas</h3>
                    <p>Estamos preparando más espacios para ti.</p>
                </div>
            </c:if>

        </div>

    </section>


    <!-- =====================================
         PRÓXIMOS EVENTOS
    ====================================== -->
    <section class="section-card cg-events">

        <div class="section-heading">
            <div>
                <span class="section-label">VIVE EL DEPORTE</span>
                <h2>Próximos eventos.</h2>
                <p>Participa, compite y disfruta del fútbol.</p>
            </div>

            <a href="${pageContext.request.contextPath}/eventos"
               class="section-link">
                Todos los eventos
                <i class="fas fa-arrow-right"></i>
            </a>
        </div>

        <div class="eventos-grid">

            <c:forEach var="evento" items="${eventosProximos}">

                <article class="evento-card">

                    <div class="evento-fecha">
                        <span class="dia">
                            ${evento.fechaEvento.dayOfMonth}
                        </span>

                        <span class="mes">
                            ${evento.fechaEvento.monthValue}
                        </span>
                    </div>

                    <div class="evento-info">

                        <h3>${evento.titulo}</h3>

                        <p>${evento.descripcion}</p>

                        <a href="${pageContext.request.contextPath}/eventos"
                           class="btn-mas">
                            Conocer evento
                            <i class="fas fa-arrow-right"></i>
                        </a>

                    </div>

                </article>

            </c:forEach>

            <c:if test="${empty eventosProximos}">
                <div class="empty-state">
                    <i class="fas fa-calendar-alt"></i>
                    <h3>No hay eventos próximos</h3>
                    <p>Vuelve pronto para conocer las novedades.</p>
                </div>
            </c:if>

        </div>

    </section>


    <!-- =====================================
         TESTIMONIOS
    ====================================== -->
    <section class="section-card cg-testimonials">

        <div class="section-heading">
            <div>
                <span class="section-label">COMUNIDAD CANCHAGO</span>
                <h2>Los jugadores opinan.</h2>
                <p>Conoce las experiencias de nuestra comunidad.</p>
            </div>
        </div>

        <div class="testimonios-grid">

            <c:forEach var="resena" items="${ultimasResenas}">

                <article class="testimonio">

                    <div class="testimonio-estrellas">

                        <c:forEach begin="1" end="${resena.calificacion}">
                            <i class="fas fa-star"></i>
                        </c:forEach>

                        <c:forEach begin="${resena.calificacion + 1}" end="5">
                            <i class="far fa-star"></i>
                        </c:forEach>

                    </div>

                    <p class="testimonio-texto">
                        "${resena.comentario}"
                    </p>

                    <div class="testimonio-autor">

                        <i class="fas fa-user-circle"></i>

                        <span>${resena.usuario.nombres}</span>

                    </div>

                </article>

            </c:forEach>

            <c:if test="${empty ultimasResenas}">
                <div class="empty-state">
                    <i class="fas fa-comments"></i>
                    <h3>Tu opinión también cuenta</h3>
                    <p>Pronto encontrarás aquí las experiencias de nuestros jugadores.</p>
                </div>
            </c:if>

        </div>

    </section>


    <!-- =====================================
         LLAMADA A LA ACCIÓN
    ====================================== -->
    <section class="cta-section">

        <div class="cta-content">

            <span class="section-label">
                TU PRÓXIMO PARTIDO COMIENZA AQUÍ
            </span>

            <h2>
                ¿Listo para jugar?
                <span>CanchaGO te espera.</span>
            </h2>

            <p>
                Encuentra tu cancha, reserva tu horario
                y reúne a tu equipo.
            </p>

            <c:choose>

                <c:when test="${empty pageContext.request.userPrincipal}">

                    <a href="${pageContext.request.contextPath}/registro"
                       class="btn-primary">
                        Crear mi cuenta
                        <i class="fas fa-arrow-right"></i>
                    </a>

                </c:when>

                <c:otherwise>

                    <a href="${pageContext.request.contextPath}/canchas"
                       class="btn-primary">
                        Reservar mi cancha
                        <i class="fas fa-arrow-right"></i>
                    </a>

                </c:otherwise>

            </c:choose>

        </div>

    </section>

</main>

<jsp:include page="includes/footer.jsp" />
