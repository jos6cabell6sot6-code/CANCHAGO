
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

    <style>
        * {
            box-sizing: border-box;
        }

        body.auth-body {
            min-height: 100vh;
            margin: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 35px 18px;
            font-family: 'Poppins', sans-serif;
            color: #171717;
            background:
                radial-gradient(circle at top right, rgba(34, 197, 94, .18), transparent 35%),
                radial-gradient(circle at bottom left, rgba(22, 163, 74, .12), transparent 35%),
                linear-gradient(135deg, #050D08, #101C14);
        }

        .auth-container {
            width: 100%;
            max-width: 760px;
            margin: auto;
        }

        .auth-card {
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-top: 5px solid #16A34A;
            border-radius: 20px;
            padding: clamp(22px, 5vw, 42px);
            box-shadow: 0 20px 60px rgba(0, 0, 0, .35);
            animation: registroEntrada .45s ease both;
        }

        .auth-header {
            text-align: center;
            margin-bottom: 28px;
        }

        .auth-header .logo-icon {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 65px;
            height: 65px;
            margin: 0 auto 12px;
            border-radius: 18px;
            background: #E9F9EF;
            color: #16A34A;
            font-size: 30px;
        }

        .auth-header h1 {
            margin: 0;
            color: #171717;
            font-size: clamp(1.8rem, 5vw, 2.5rem);
            font-weight: 800;
            letter-spacing: -1px;
        }

        .auth-header h1 span {
            color: #16A34A;
        }

        .auth-header p {
            margin-top: 8px;
            color: #656565;
            font-size: .95rem;
        }

        /* FORMULARIO */

        .auth-card .form-row {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 0 18px;
        }

        .auth-card .form-group {
            margin-bottom: 19px;
        }

        .auth-card .form-group label {
            display: block;
            margin-bottom: 7px;
            color: #29352D;
            font-size: .91rem;
            font-weight: 600;
        }

        .auth-card .form-group label i {
            color: #16A34A;
            margin-right: 5px;
        }

        .auth-card .form-group input,
        .auth-card .form-group select {
            display: block;
            width: 100%;
            min-height: 47px;
            padding: 11px 13px;
            border: 1px solid #D5DED7;
            border-radius: 9px;
            background: #F9FBF9;
            color: #171717;
            font-family: inherit;
            font-size: .92rem;
            transition: border-color .2s, box-shadow .2s;
        }

        .auth-card .form-group input::placeholder {
            color: #9CA3AF;
        }

        .auth-card .form-group input:focus,
        .auth-card .form-group select:focus {
            outline: none;
            border-color: #16A34A;
            background: #ffffff;
            box-shadow: 0 0 0 3px rgba(22, 163, 74, .12);
        }

        /* CONSULTA DNI */

        .input-with-button {
            display: flex;
            align-items: stretch;
            gap: 9px;
        }

        .auth-card .input-with-button input {
            flex: 1;
            min-width: 0;
        }

        .btn-consultar {
            flex-shrink: 0;
            padding: 0 17px;
            border: 1px solid #16A34A;
            border-radius: 9px;
            background: #16A34A;
            color: #ffffff;
            font-family: inherit;
            font-weight: 700;
            cursor: pointer;
            transition: background .2s, transform .2s;
        }

        .btn-consultar:hover {
            background: #15803D;
            transform: translateY(-1px);
        }

        /* BOTÓN REGISTRO */

        .btn-login {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            width: 100%;
            min-height: 51px;
            margin-top: 12px;
            padding: 13px 20px;
            border: none;
            border-radius: 10px;
            background: linear-gradient(135deg, #16A34A, #15803D);
            color: #ffffff;
            font-family: inherit;
            font-size: 1rem;
            font-weight: 700;
            cursor: pointer;
            transition: background .2s, transform .2s, box-shadow .2s;
        }

        .btn-login:hover {
            background: linear-gradient(135deg, #15803D, #166534);
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(22, 163, 74, .25);
        }

        /* MENSAJES */

        .auth-card .alert {
            padding: 12px 15px;
            border-radius: 9px;
            margin-bottom: 18px;
            text-align: left;
            font-size: .92rem;
        }

        .auth-card .alert-error {
            background: #FFF0F0;
            border: 1px solid #F3B4B8;
            color: #A91F2A;
        }

        .auth-card .alert-success {
            background: #EAF9EF;
            border: 1px solid #A8DFB8;
            color: #176B38;
        }

        /* PIE */

        .auth-footer {
            text-align: center;
            margin-top: 23px;
            padding-top: 20px;
            border-top: 1px solid #E5E7EB;
        }

        .auth-footer p {
            color: #555555;
            font-size: .92rem;
        }

        .auth-footer a {
            color: #15803D;
            font-weight: 700;
            text-decoration: none;
        }

        .auth-footer a:hover {
            color: #16A34A;
            text-decoration: underline;
        }

        .auth-brand-footer {
            text-align: center;
            margin-top: 18px;
            color: #829187;
            font-size: 11px;
            letter-spacing: 1px;
        }

        @keyframes registroEntrada {
            from {
                opacity: 0;
                transform: translateY(12px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* RESPONSIVE */

        @media (max-width: 600px) {
            body.auth-body {
                padding: 18px 12px;
            }

            .auth-card {
                padding: 23px 18px;
                border-radius: 14px;
            }

            .auth-card .form-row {
                grid-template-columns: 1fr;
                gap: 0;
            }

            .auth-header {
                margin-bottom: 23px;
            }

            .auth-header .logo-icon {
                width: 55px;
                height: 55px;
                font-size: 26px;
            }

            .auth-card .form-group {
                margin-bottom: 15px;
            }

            .btn-consultar {
                padding: 0 12px;
                font-size: .84rem;
            }
        }
    </style>
</head>

<body class="auth-body">

<div class="auth-container">

    <div class="auth-card">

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

                Crear mi cuenta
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
