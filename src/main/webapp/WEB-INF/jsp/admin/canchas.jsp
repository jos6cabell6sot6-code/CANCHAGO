
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CanchaGO - Gestión de Canchas</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <!-- Estilos generales -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/styles.css">

    <!-- Estilos compartidos del administrador -->


    <!-- Estilos exclusivos de Gestión de Canchas -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin/canchas.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/canchago-ui.css">
</head>

<body class="admin-body cg-admin">

<div class="admin-container">

    <!-- BARRA LATERAL -->
    <jsp:include page="../includes/admin-nav.jsp" />

    <!-- CONTENIDO PRINCIPAL -->
    <main class="admin-main canchas-page">

        <!-- ENCABEZADO -->
        <header class="admin-header">

            <h1>
                <i class="fas fa-futbol"></i>
                Gestión de Canchas
            </h1>

            <a href="${pageContext.request.contextPath}/admin/canchas/nueva"
               class="btn-primary">

                <i class="fas fa-plus"></i>
                Nueva Cancha

            </a>

        </header>

        <!-- INTRODUCCIÓN -->
        <section class="canchas-heading">

            <div>
                <h2>Mis canchas deportivas</h2>
                <p>Administra las canchas disponibles en CanchaGO.</p>
                <a class="cg-v2-button cg-v2-secondary" href="${pageContext.request.contextPath}/admin/agenda/canchas">Ver estado de ocupación</a>
            </div>

            <div class="canchas-heading-icon">
                <i class="fas fa-trophy"></i>
            </div>

        </section>

        <!-- BUSCADOR -->
        <div class="canchas-search">

            <div class="canchas-search-input">
                <i class="fas fa-search"></i>

                <input
                    type="text"
                    id="searchInput"
                    placeholder="Buscar cancha por nombre..."
                    autocomplete="off">
            </div>

        </div>

        <!-- GRID DE CANCHAS -->
        <section class="canchas-grid" id="canchasGrid">

            <c:forEach var="c" items="${canchas}">

                <article class="cancha-card"
                         data-nombre="${c.nombre}">

                    <!-- IMAGEN -->
                    <div class="cancha-img">

                        <img
                            src="${pageContext.request.contextPath}${c.imagenUrl != null ? c.imagenUrl : '/img/canchas/default.jpg'}"
                            alt="${c.nombre}"
                            loading="lazy">

                        <span class="cancha-image-label">
                            <i class="fas fa-futbol"></i>
                            Cancha deportiva
                        </span>

                    </div>

                    <!-- INFORMACIÓN -->
                    <div class="cancha-info">

                        <h3>${c.nombre}</h3>

                        <div class="cancha-details">

                            <p>
                                <i class="fas fa-futbol"></i>
                                <span>${c.tipo}</span>
                            </p>

                            <p>
                                <i class="fas fa-users"></i>
                                <span>${c.capacidad} personas</span>
                            </p>

                        </div>

                        <!-- PRECIO -->
                        <div class="cancha-price">

                            <div>
                                <span class="price-label">Precio por hora</span>
                                <strong>S/ ${c.precioHora}</strong>
                            </div>

                            <span class="price-icon">
                                <i class="fas fa-money-bill-wave"></i>
                            </span>

                        </div>

                        <!-- ACCIONES -->
                        <div class="cancha-actions">

                            <a href="${pageContext.request.contextPath}/admin/canchas/editar/${c.id}"
                               class="btn-edit">

                                <i class="fas fa-pen"></i>
                                Editar

                            </a>

                            <a href="${pageContext.request.contextPath}/admin/canchas/eliminar/${c.id}"
                               class="btn-delete"
                               onclick="return confirm('¿Eliminar esta cancha?')">

                                <i class="fas fa-trash"></i>
                                Eliminar

                            </a>

                        </div>

                    </div>

                </article>

            </c:forEach>

            <!-- CUANDO NO HAY CANCHAS -->
            <c:if test="${empty canchas}">

                <div class="empty-message">

                    <i class="fas fa-futbol"></i>

                    <h3>No hay canchas registradas</h3>

                    <p>Registra una nueva cancha para comenzar a administrar tus espacios deportivos.</p>

                    <a href="${pageContext.request.contextPath}/admin/canchas/nueva"
                       class="btn-primary">

                        <i class="fas fa-plus"></i>
                        Registrar cancha

                    </a>

                </div>

            </c:if>

        </section>

        <!-- MENSAJE DE BÚSQUEDA SIN RESULTADOS -->
        <div id="noSearchResults" class="no-canchas-results" style="display: none;">

            <i class="fas fa-search"></i>
            <h3>No se encontraron canchas</h3>
            <p>Prueba con otro nombre para realizar tu búsqueda.</p>

        </div>

        <jsp:include page="../includes/footer-content.jsp" />
</main>

</div>

<!-- BUSCADOR -->
<script>
document.addEventListener('DOMContentLoaded', function () {

    const searchInput = document.getElementById('searchInput');
    const noResults = document.getElementById('noSearchResults');

    if (!searchInput) {
        return;
    }

    searchInput.addEventListener('input', function () {

        const filter = this.value.toLowerCase().trim();
        const cards = document.querySelectorAll('.cancha-card');

        let visibleCards = 0;

        cards.forEach(function (card) {

            const nombre = (card.getAttribute('data-nombre') || '').toLowerCase();
            const matches = nombre.includes(filter);

            card.style.display = matches ? '' : 'none';

            if (matches) {
                visibleCards++;
            }

        });

        if (noResults) {
            noResults.style.display =
                cards.length > 0 && visibleCards === 0 ? 'flex' : 'none';
        }

    });

});
</script>

</body>
</html>
