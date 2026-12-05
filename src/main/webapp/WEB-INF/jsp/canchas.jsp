
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<jsp:include page="includes/header.jsp" />

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/canchas.css">

<main class="canchas-page">

    <!-- PRESENTACIÓN PRINCIPAL -->
    <section class="canchas-hero">

        <div class="canchas-hero-content">

            <span class="hero-badge">
                <i class="fas fa-futbol"></i>
                CANCHAGO · RESERVA Y DISFRUTA
            </span>

            <h1>Encuentra tu cancha ideal</h1>

            <p>
                Elige el deporte que más te gusta y reserva tu espacio
                para disfrutar una experiencia deportiva única.
            </p>

        </div>

    </section>

    <!-- CANCHAS DISPONIBLES -->
    <section class="section-card">

        <div class="glass-card">

            <div class="section-title">

                <div>
                    <span class="section-subtitle">
                        RESERVA TU ESPACIO
                    </span>

                    <h2>
                        <i class="fas fa-map-marked-alt"></i>
                        Nuestras Canchas
                    </h2>

                    <p>
                        Conoce nuestras instalaciones y encuentra la cancha
                        perfecta para tu próximo partido.
                    </p>
                </div>

            </div>

            <!-- FILTROS Y BUSCADOR -->
            <div class="filtros-container">

                <div class="filtro-busqueda">

                    <input
                        type="text"
                        id="searchInput"
                        placeholder="Buscar una cancha...">

                    <i class="fas fa-search"></i>

                </div>

                <!-- TIPOS DE DEPORTE -->
                <div class="filtro-tipo">

                    <button class="filtro-btn active" data-tipo="todos">
                        <i class="fas fa-border-all"></i>
                        Todos
                    </button>

                    <button class="filtro-btn" data-tipo="Fútbol">
                        <i class="fas fa-futbol"></i>
                        Fútbol
                    </button>

                    <button class="filtro-btn" data-tipo="Tenis">
                        <i class="fas fa-table-tennis"></i>
                        Tenis
                    </button>

                    <button class="filtro-btn" data-tipo="Básquet">
                        <i class="fas fa-basketball-ball"></i>
                        Básquet
                    </button>

                    <button class="filtro-btn" data-tipo="Vóley">
                        <i class="fas fa-volleyball-ball"></i>
                        Vóley
                    </button>

                    <button class="filtro-btn" data-tipo="Paddle">
                        <i class="fas fa-table-tennis"></i>
                        Paddle
                    </button>

                </div>

            </div>

            <!-- LISTA DINÁMICA DE CANCHAS -->
            <div class="canchas-grid" id="canchasGrid">

                <c:forEach var="cancha" items="${canchas}">

                    <div
                        class="cancha-card-3d"
                        data-tipo="<c:out value='${cancha.tipo}'/>"
                        data-nombre="<c:out value='${cancha.nombre}'/>">

                        <!-- IMAGEN -->
                        <div class="cancha-img">

                            <img
                                src="${pageContext.request.contextPath}${cancha.imagenUrl != null ? cancha.imagenUrl : '/img/canchas/default.jpg'}"
                                alt="${cancha.nombre}">

                            <!-- ESTADO -->
                            <div class="cancha-estado">

                                <span class="estado-${cancha.estado}">
                                    <i class="fas fa-circle"></i>
                                    ${cancha.estado}
                                </span>

                            </div>

                        </div>

                        <!-- INFORMACIÓN -->
                        <div class="cancha-info">

                            <div class="cancha-titulo">

                                <h3>${cancha.nombre}</h3>

                                <span class="cancha-tipo">
                                    <i class="fas fa-tag"></i>
                                    ${cancha.tipo}
                                </span>

                            </div>

                            <p class="cancha-descripcion">
                                ${cancha.descripcion}
                            </p>

                            <!-- DETALLES -->
                            <div class="cancha-detalles">

                                <span>
                                    <i class="fas fa-users"></i>
                                    ${cancha.capacidad} personas
                                </span>

                                <span>
                                    <i class="fas fa-money-bill-wave"></i>
                                    S/ ${cancha.precioHora}/hora
                                </span>

                            </div>

                            <!-- RESERVAR -->
                            <c:set var="esPersonal" value="${pageContext.request.isUserInRole('CAJERO') or pageContext.request.isUserInRole('ADMIN')}"/>
                            <a
                                href="${pageContext.request.contextPath}${esPersonal ? '/admin/agenda' : '/reservas'}?canchaId=${cancha.id}"
                                class="btn-reservar">

                                ${esPersonal ? 'Ver agenda' : 'Reservar ahora'}
                                <i class="fas fa-arrow-right"></i>

                            </a>

                        </div>

                    </div>

                </c:forEach>

                <!-- CUANDO NO EXISTEN CANCHAS -->
                <c:if test="${empty canchas}">

                    <div class="sin-canchas">

                        <i class="fas fa-futbol"></i>

                        <h3>No hay canchas disponibles</h3>

                        <p>
                            Actualmente no tenemos canchas registradas.
                            Vuelve a visitarnos próximamente.
                        </p>

                    </div>

                </c:if>

            </div>

        </div>

    </section>

    <!-- SERVICIOS INCLUIDOS -->
    <section class="section-card servicios-section">

        <div class="glass-card">

            <div class="section-title servicios-title">

                <span class="section-subtitle">
                    TODO PARA TU PARTIDO
                </span>

                <h2>
                    <i class="fas fa-star"></i>
                    Servicios Incluidos
                </h2>

                <p>
                    En CanchaGO queremos que disfrutes una experiencia
                    completa dentro y fuera de la cancha.
                </p>

            </div>

            <div class="servicios-grid">

                <div class="servicio-item">

                    <div class="servicio-icon">
                        <svg viewBox="0 0 24 24" width="24" height="24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><path d="M3 12h4a5 5 0 1 1 5 5H8a5 5 0 0 1-5-5Zm13-8 1-2m3 5 2-1"/><circle cx="12" cy="12" r="1"/></svg>
                    </div>

                    <h3>Arbitraje</h3>

                    <p>Servicio profesional para tus partidos.</p>

                </div>

                <div class="servicio-item">

                    <div class="servicio-icon">
                        <i class="fas fa-car"></i>
                    </div>

                    <h3>Estacionamiento</h3>

                    <p>Espacio gratuito y vigilado.</p>

                </div>

                <div class="servicio-item">

                    <div class="servicio-icon">
                        <i class="fas fa-shower"></i>
                    </div>

                    <h3>Vestidores</h3>

                    <p>Espacios cómodos con duchas y lockers.</p>

                </div>

                <div class="servicio-item">

                    <div class="servicio-icon">
                        <i class="fas fa-first-aid"></i>
                    </div>

                    <h3>Botiquín</h3>

                    <p>Primeros auxilios disponibles.</p>

                </div>

                <div class="servicio-item">

                    <div class="servicio-icon">
                        <i class="fas fa-store"></i>
                    </div>

                    <h3>Tienda</h3>

                    <p>Bebidas y snacks para disfrutar.</p>

                </div>

                <div class="servicio-item">

                    <div class="servicio-icon">
                        <i class="fas fa-wifi"></i>
                    </div>

                    <h3>WiFi Gratis</h3>

                    <p>Conexión disponible en nuestras instalaciones.</p>

                </div>

            </div>

        </div>

    </section>

</main>

<!-- BUSCADOR Y FILTROS -->
<script>

const filterBtns = document.querySelectorAll('.filtro-btn');
const canchas = document.querySelectorAll('.cancha-card-3d');
const searchInput = document.getElementById('searchInput');

let tipoSeleccionado = 'todos';
const normalizarDeporte = valor => (valor || '').normalize('NFD').replace(/[\u0300-\u036f]/g, '').trim().toLowerCase();

function filtrarCanchas() {

    const texto = searchInput.value.trim().toLowerCase();

    let visibles = 0;

    canchas.forEach(cancha => {

        const tipo = normalizarDeporte(cancha.dataset.tipo);
        const nombre = (cancha.dataset.nombre || '').toLowerCase();

        const coincideTipo =
            tipoSeleccionado === 'todos' ||
            tipo === normalizarDeporte(tipoSeleccionado);

        const coincideTexto = nombre.includes(texto);

        const mostrar = coincideTipo && coincideTexto;

        cancha.style.display = mostrar ? '' : 'none';

        if (mostrar) {
            visibles++;
        }

    });

    let mensaje = document.getElementById('sinResultados');

    if (!mensaje) {

        mensaje = document.createElement('div');

        mensaje.id = 'sinResultados';
        mensaje.className = 'sin-resultados';

        mensaje.innerHTML =
            '<i class="fas fa-search"></i>' +
            '<strong>No encontramos canchas</strong>' +
            '<p>Prueba con otro nombre o selecciona otro deporte.</p>';

        document.getElementById('canchasGrid').appendChild(mensaje);

    }

    mensaje.style.display = visibles === 0 ? 'block' : 'none';

}

/* FILTROS POR DEPORTE */
filterBtns.forEach(btn => {

    btn.addEventListener('click', function() {

        filterBtns.forEach(b => {
            b.classList.remove('active');
            b.setAttribute('aria-pressed', 'false');
        });

        this.classList.add('active');
        this.setAttribute('aria-pressed', 'true');

        tipoSeleccionado = this.dataset.tipo;

        filtrarCanchas();

    });

});

/* BUSCADOR */
searchInput.addEventListener('input', filtrarCanchas);

/* EJECUTAR AL CARGAR */
const inicial = normalizarDeporte(new URLSearchParams(location.search).get('deporte')) || 'todos';
const filtroInicial = Array.from(filterBtns).find(b => normalizarDeporte(b.dataset.tipo) === inicial);
if (filtroInicial) filtroInicial.click();
else filterBtns[0].click();

</script>

<jsp:include page="includes/footer.jsp" />
