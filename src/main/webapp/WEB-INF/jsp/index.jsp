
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
                RESERVAS DE CANCHAS DEPORTIVAS
            </span>

            <h1>
                Tu cancha.<br><span class="highlight">Tu horario.</span>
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
                    <c:when test="${pageContext.request.isUserInRole('CAJERO') or pageContext.request.isUserInRole('ADMIN')}">
                        <a href="${pageContext.request.contextPath}/admin/agenda" class="btn-secondary">Agenda de canchas</a>
                    </c:when>

                    <c:when test="${not empty pageContext.request.userPrincipal}">
                        <a href="${pageContext.request.contextPath}/mis-reservas"
                           class="btn-secondary">
                            <i class="fas fa-calendar-check"></i>
                            Mis reservas
                        </a>
                    </c:when>
                </c:choose>

            </div>

            <div class="hero-benefits">
                <span><i class="fas fa-bolt"></i> Reserva fácil</span>
                <span><i class="fas fa-wallet"></i> Consulta de tarifas</span>

                <span><i class="fas fa-clock"></i> Horarios disponibles</span>
            </div>

        </div>

        <!-- ESTADÍSTICAS -->
        <div class="hero-stats">

            <div class="stat cg-hero-step cg-hero-step-1">
                <i class="fas fa-futbol"></i>
                <h3>01</h3>
                <p>Elige una cancha</p>
            </div>

            <div class="stat cg-hero-step cg-hero-step-2">
                <i class="fas fa-users"></i>
                <h3>02</h3>
                <p>Consulta la disponibilidad</p>
            </div>

            <div class="stat cg-hero-step cg-hero-step-3">
                <i class="fas fa-calendar-check"></i>
                <h3>03</h3>
                <p>Gestiona tu reserva</p>
            </div>

        </div>

    </section>


    <!-- =====================================
         CANCHAS DESTACADAS
    ====================================== -->
    <section class="section-card cg-deportes" aria-labelledby="deportes-titulo">
        <div class="section-heading"><div><span class="section-label">EXPLORA POR DEPORTE</span>
            <h2 id="deportes-titulo">¿Qué quieres jugar?</h2><p>Elige un deporte y mira sus canchas disponibles para consultar.</p></div></div>
        <div class="cg-deportes-grid">
            <a href="${pageContext.request.contextPath}/canchas?deporte=futbol">
                <img src="${pageContext.request.contextPath}/img/canchas/futbol7.jpg" width="360" height="210" loading="lazy" alt="">
                <span><strong>Fútbol</strong><small>Explorar canchas →</small></span></a>
            <a href="${pageContext.request.contextPath}/canchas?deporte=voley">
                <img src="${pageContext.request.contextPath}/img/canchas/voley.jpg" width="360" height="210" loading="lazy" alt="">
                <span><strong>Vóley</strong><small>Explorar canchas →</small></span></a>
            <a href="${pageContext.request.contextPath}/canchas?deporte=tenis">
                <img src="${pageContext.request.contextPath}/img/canchas/tenis.jpg" width="360" height="210" loading="lazy" alt="">
                <span><strong>Tenis</strong><small>Explorar canchas →</small></span></a>
        </div>
    </section>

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

                            <c:set var="esPersonal" value="${pageContext.request.isUserInRole('CAJERO') or pageContext.request.isUserInRole('ADMIN')}"/>
                            <a href="${pageContext.request.contextPath}${esPersonal ? '/admin/agenda' : '/reservas'}?canchaId=${cancha.id}"
                               class="btn-reservar">
                                ${esPersonal ? 'Ver agenda' : 'Reservar'}
                                <i class="fas fa-arrow-right"></i>
                            </a>

                        </div>

                    </div>

                </article>

            </c:forEach>

            <c:if test="${empty canchasDestacadas}">
                <div class="empty-state cg-catalogo-vacio">
                    <img src="${pageContext.request.contextPath}/img/galeria/instalaciones.jpg" width="440" height="240" alt="" loading="lazy">
                    <h3>Aún no hay canchas publicadas</h3>
                    <p>Cuando haya canchas disponibles, podrás consultar aquí sus horarios y tarifas.</p>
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
                        "<c:out value="${resena.comentario}" />"
                    </p>

                    <div class="testimonio-autor">

                        <i class="fas fa-user-circle"></i>

                        <span><c:out value="${resena.usuario.nombres}" /></span>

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
                <c:when test="${pageContext.request.isUserInRole('CAJERO') or pageContext.request.isUserInRole('ADMIN')}">
                    <a href="${pageContext.request.contextPath}/admin/agenda" class="btn-primary">Ver agenda de canchas</a>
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
