
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CanchaGO - Registro de Usuario</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/vistas/registro-1.css">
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

            <p>Crea tu cuenta y comienza a reservar tus canchas deportivas</p>

        </div>

        <!-- MENSAJES -->
        <c:if test="${not empty error}">
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i>
                ${error}
            </div>
        </c:if>

        <c:if test="${not empty success}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i>
                ${success}
            </div>
        </c:if>

        <!-- FORMULARIO -->
        <form action="${pageContext.request.contextPath}/registrar" method="post">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">

            <!-- DNI -->
            <div class="form-group">

                <label>
                    <i class="fas fa-id-card"></i> DNI
                </label>

                <div class="input-with-button">

                    <input
                        type="text"
                        name="dni"
                        id="dniInput"
                        placeholder="Ingresa los 8 dígitos"
                        maxlength="8"
                        pattern="[0-9]{8}"
                        inputmode="numeric"
                        required>

                    <button type="button"
                            class="btn-consultar"
                            id="consultarDniBtn"
                            onclick="consultarDNI()">

                        <i class="fas fa-search"></i>
                        Consultar

                    </button>

                </div>

            </div>

            <!-- NOMBRES Y APELLIDOS -->
            <div class="form-row">

                <div class="form-group">

                    <label>
                        <i class="fas fa-user"></i> Nombres
                    </label>

                    <input
                        type="text"
                        name="nombres"
                        id="nombresInput"
                        placeholder="Ingresa tus nombres"
                        required>

                </div>

                <div class="form-group">

                    <label>
                        <i class="fas fa-user-tag"></i> Apellidos
                    </label>

                    <input
                        type="text"
                        name="apellidos"
                        id="apellidosInput"
                        placeholder="Ingresa tus apellidos"
                        required>

                </div>

            </div>

            <!-- CORREO Y TELÉFONO -->
            <div class="form-row">

                <div class="form-group">

                    <label>
                        <i class="fas fa-envelope"></i> Correo electrónico
                    </label>

                    <input
                        type="email"
                        name="email"
                        placeholder="ejemplo@correo.com"
                        autocomplete="email"
                        required>

                </div>

                <div class="form-group">

                    <label>
                        <i class="fas fa-phone"></i> Teléfono
                    </label>

                    <input
                        type="tel"
                        name="telefono"
                        maxlength="9"
                        placeholder="Tu número de celular"
                        inputmode="numeric">

                </div>

            </div>

            <!-- CONTRASEÑAS -->
            <div class="form-row">

                <div class="form-group">

                    <label>
                        <i class="fas fa-lock"></i> Contraseña
                    </label>

                    <input
                        type="password"
                        name="password"
                        id="passwordInput"
                        placeholder="Crea una contraseña"
                        autocomplete="new-password"
                        required>

                </div>

                <div class="form-group">

                    <label>
                        <i class="fas fa-lock"></i> Confirmar contraseña
                    </label>

                    <input
                        type="password"
                        id="confirmPasswordInput"
                        placeholder="Repite tu contraseña"
                        autocomplete="new-password"
                        required>

                </div>

            </div>

            <!-- SELECCIÓN DE ROL PARA ADMINISTRADOR -->
            <c:if test="${sessionScope.usuarioRol == 'ADMIN'}">

                <div class="form-group" style="margin-top: 1rem;">

                    <label>
                        <i class="fas fa-user-shield"></i>
                        Asignar rol (Solo administrador)
                    </label>

                    <select name="rol">
                        <option value="CLIENTE">CLIENTE</option>
                        <option value="CAJERO">CAJERO</option>
                        <option value="ADMIN">ADMINISTRADOR</option>
                    </select>

                </div>

            </c:if>

            <!-- BOTÓN -->
            <button type="submit" class="btn-login" id="registroBtn">

                ${pageContext.request.isUserInRole('ADMIN') ? 'Crear usuario' : 'Crear mi cuenta'}
                <i class="fas fa-user-plus"></i>

            </button>

        </form>

        <!-- PIE -->
        <div class="auth-footer">

            <p>
                ¿Ya tienes una cuenta?
                <a href="${pageContext.request.contextPath}/login">
                    Inicia sesión aquí
                </a>
            </p>

        </div>

    </div>

    <div class="auth-brand-footer">
        CANCHAGO · RESERVA · JUEGA · DISFRUTA
    </div>

</div>

<script>
function consultarDNI() {

    const dni = document.getElementById('dniInput').value.trim();
    const boton = document.getElementById('consultarDniBtn');

    if (!/^\d{8}$/.test(dni)) {
        alert('Ingrese un DNI válido de 8 dígitos');
        return;
    }

    boton.disabled = true;
    boton.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Consultando';

    fetch('${pageContext.request.contextPath}/api/consultar-dni?dni=' + encodeURIComponent(dni), {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        }
    })
    .then(response => {
        if (!response.ok) {
            throw new Error('No se pudo consultar el DNI');
        }
        return response.json();
    })
    .then(data => {

        if (data && data.nombres) {

            document.getElementById('nombresInput').value = data.nombres || '';

            const apellidoPaterno = data.apellido_paterno || data.apellidoPaterno || '';
            const apellidoMaterno = data.apellido_materno || data.apellidoMaterno || '';

            document.getElementById('apellidosInput').value =
                (apellidoPaterno + ' ' + apellidoMaterno).trim();

            alert('Datos cargados correctamente');

        } else {
            alert('No se encontraron datos para este DNI');
        }

    })
    .catch(error => {
        console.error('Error:', error);
        alert('Error al consultar el DNI. Inténtelo nuevamente.');
    })
    .finally(() => {
        boton.disabled = false;
        boton.innerHTML = '<i class="fas fa-search"></i> Consultar';
    });
}

/* Validar que las contraseñas coincidan */
document.getElementById('registroBtn').addEventListener('click', function(e) {

    const password = document.getElementById('passwordInput').value;
    const confirm = document.getElementById('confirmPasswordInput').value;

    if (password !== confirm) {
        e.preventDefault();
        alert('Las contraseñas no coinciden');
    }

});
</script>

</body>
</html>
