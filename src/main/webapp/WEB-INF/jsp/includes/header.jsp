
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%
    String contextPath = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CanchaGO - Reserva de Canchas Deportivas</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <link rel="stylesheet" href="<%=contextPath%>/css/styles.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/canchago-ui.css">
    <script defer src="${pageContext.request.contextPath}/js/nav-v2.js"></script>
</head>

<body class="${pageContext.request.userPrincipal == null ? 'cg-guest' : 'cg-client'}">

<!-- CABECERA PRINCIPAL CANCHAGO -->
<header class="main-header cg-header">

    <div class="cg-header-container">

        <a href="<%=contextPath%>/" class="cg-logo">

            <span class="cg-logo-icon">
                <i class="fas fa-futbol"></i>
            </span>

            <span class="cg-logo-text">
                <strong>Cancha<span>GO</span></strong>
                <small>RESERVA · JUEGA · DISFRUTA</small>
            </span>

        </a>

        <c:if test="${empty pageContext.request.userPrincipal}">
            <div class="cg-accesos">
                <a class="cg-v2-button cg-entry" href="<%=contextPath%>/login">Iniciar sesión</a>
                <a class="cg-v2-button cg-acceso-registro" href="<%=contextPath%>/registro">Registrarse</a>
            </div>
        </c:if>
        <div class="cg-header-social ${empty pageContext.request.userPrincipal ? 'cg-hide-social' : ''}">
            <i class="fas fa-futbol"></i>
            <span>Tu espacio para disfrutar el deporte</span>
        </div>

    </div>

</header>

<!-- NAVEGACIÓN PRINCIPAL -->
<nav class="main-nav cg-navbar" data-cg-nav aria-label="Navegación principal">

    <div class="cg-navbar-container">

        <a href="<%=contextPath%>/" class="cg-nav-brand">
            Cancha<span>GO</span>
        </a>

        <button class="cg-menu-toggle"
                type="button"
                aria-label="Abrir menú"
                aria-expanded="false"
                aria-controls="cgNavMenu"
                onclick="cgToggleMenu()">

            <i class="fas fa-bars"></i>

        </button>

        <ul class="nav-menu cg-nav-menu" id="cgNavMenu">

            <li>
                <a href="<%=contextPath%>/">
                    <i class="fas fa-home"></i>
                    Inicio
                </a>
            </li>

            <li>
                <a href="<%=contextPath%>/canchas">
                    <i class="fas fa-futbol"></i>
                    Canchas
                </a>
            </li>

            <li>
                <a href="<%=contextPath%>/eventos">
                    <i class="fas fa-calendar-alt"></i>
                    Eventos
                </a>
            </li>

            <li>
                <a href="<%=contextPath%>/galeria">
                    <i class="fas fa-images"></i>
                    Galería
                </a>
            </li>

            <li>
                <a href="<%=contextPath%>/precios">
                    <i class="fas fa-tags"></i>
                    Precios
                </a>
            </li>

            <li>
                <a href="<%=contextPath%>/contacto">
                    <i class="fas fa-envelope"></i>
                    Contacto
                </a>
            </li>

            <c:choose>

                <c:when test="${pageContext.request.userPrincipal != null}">
                    <c:choose>
                        <c:when test="${pageContext.request.isUserInRole('CAJERO') or pageContext.request.isUserInRole('ADMIN')}">
                            <li><a href="<%=contextPath%>/admin/agenda"><i class="fas fa-calendar-alt"></i> Agenda de canchas</a></li>
                        </c:when>
                        <c:otherwise>
                    <li class="cg-reserve-item"><a href="<%=contextPath%>/reservas"><i class="fas fa-calendar-plus"></i> Reservar</a></li>

                    <li>
                        <a href="<%=contextPath%>/mis-reservas">
                            <i class="fas fa-calendar-check"></i>
                            Mis Reservas
                        </a>
                    </li>
                        </c:otherwise>
                    </c:choose>

                    <li>
                        <a href="<%=contextPath%>/perfil">
                            <i class="fas fa-user-circle"></i>
                            Mi Perfil
                        </a>
                    </li>

                    <c:if test="${pageContext.request.isUserInRole('ADMIN')}">
                        <li>
                            <a href="<%=contextPath%>/admin/dashboard">
                                <i class="fas fa-user-cog"></i>
                                Volver a Administración
                            </a>
                        </li>
                    </c:if>

                    <c:if test="${pageContext.request.isUserInRole('CAJERO')}">
                        <li class="cg-nav-caja"><a href="<%=contextPath%>/admin/mi-turno">
                            <i class="fas fa-cash-register" aria-hidden="true"></i> Volver a caja</a></li>
                    </c:if>
                    <li>
                        <a href="<%=contextPath%>/logout">
                            <i class="fas fa-sign-out-alt"></i>
                            Cerrar sesión
                        </a>
                    </li>

                </c:when>

            </c:choose>

        </ul>

    </div>

</nav>
<c:if test="${pageContext.request.userPrincipal != null}">
    <div class="cg-client-bar">
        <c:choose><c:when test="${pageContext.request.isUserInRole('ADMIN')}">Sesión de administración</c:when>
        <c:when test="${pageContext.request.isUserInRole('CAJERO')}">
            <span>Sesión de caja · Reservas presenciales</span>
        </c:when>
        <c:otherwise>Mi cuenta · Consulta disponibilidad y gestiona tus reservas</c:otherwise></c:choose>
    </div>
</c:if>

<!-- MENÚ RESPONSIVE -->
<script>
function cgToggleMenu() {

    const menu = document.getElementById("cgNavMenu");
    const button = document.querySelector(".cg-menu-toggle");
    const icon = button.querySelector("i");

    menu.classList.toggle("cg-menu-open");

    const expanded = menu.classList.contains("cg-menu-open");

    button.setAttribute("aria-expanded", expanded);

    icon.className = expanded
        ? "fas fa-times"
        : "fas fa-bars";
}
</script>
