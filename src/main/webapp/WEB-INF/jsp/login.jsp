
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CanchaGO - Iniciar Sesión</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/vistas/login-1.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/canchago-ui.css">
</head>

<body class="auth-body cg-auth-page">

<div class="auth-container">

    <div class="auth-card">
        <a class="cg-auth-back" href="${pageContext.request.contextPath}/">
            <i class="fas fa-arrow-left" aria-hidden="true"></i> Volver a inicio
        </a>

        <!-- CABECERA -->
        <div class="auth-header">

            <div class="logo-icon">
                <i class="fas fa-futbol"></i>
            </div>

            <h1>Cancha<span>GO</span></h1>

            <p>Inicia sesión y disfruta de tu deporte favorito</p>

        </div>

        <!-- ALERTA DE ERROR -->
        <c:if test="${param.error != null}">
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i>
                Usuario o contraseña incorrectos
            </div>
        </c:if>

        <!-- ALERTA DE CIERRE DE SESIÓN -->
        <c:if test="${param.logout != null}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i>
                Has cerrado sesión exitosamente
            </div>
        </c:if>

        <!-- FORMULARIO -->
        <form action="${pageContext.request.contextPath}/login" method="post">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">

            <!-- USUARIO -->
            <div class="form-group">

                <label class="auth-label">DNI o correo electrónico</label>

                <div class="input-container">
                    <i class="fas fa-user"></i>

                    <input
                        type="text"
                        name="username"
                        placeholder="Ingresa tu DNI o correo"
                        autocomplete="username"
                        required
                        autofocus>
                </div>

            </div>

            <!-- CONTRASEÑA -->
            <div class="form-group">

                <label class="auth-label">Contraseña</label>

                <div class="input-container">
                    <i class="fas fa-lock"></i>

                    <input
                        type="password"
                        name="password"
                        placeholder="Ingresa tu contraseña"
                        autocomplete="current-password"
                        required>
                </div>

            </div>

            <!-- BOTÓN -->
            <button type="submit" class="btn-login">
                Iniciar sesión
                <i class="fas fa-arrow-right"></i>
            </button>

        </form>

        <!-- PIE -->
        <div class="auth-footer">

            <p>
                ¿No tienes una cuenta?
                <a href="${pageContext.request.contextPath}/registro">
                    Regístrate aquí
                </a>
            </p>

            <p>
                <a href="${pageContext.request.contextPath}/recuperar-password">
                    <i class="fas fa-key"></i>
                    ¿Olvidaste tu contraseña?
                </a>
            </p>

        </div>

    </div>

    <div class="auth-brand-footer">
        CANCHAGO · RESERVA · JUEGA · DISFRUTA
    </div>

</div>

</body>
</html>
