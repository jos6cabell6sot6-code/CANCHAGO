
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
            padding: 25px;
            font-family: 'Poppins', sans-serif;
            background:
                radial-gradient(circle at top right, rgba(34, 197, 94, 0.20), transparent 35%),
                radial-gradient(circle at bottom left, rgba(22, 163, 74, 0.12), transparent 35%),
                linear-gradient(135deg, #050D08, #101C14);
        }

        .auth-container {
            width: 100%;
            max-width: 460px;
        }

        .auth-card {
            background: #ffffff;
            border-radius: 22px;
            padding: 42px 38px;
            border-top: 5px solid #16A34A;
            box-shadow: 0 25px 70px rgba(0, 0, 0, 0.45);
            animation: authAppear 0.6s ease;
        }

        @keyframes authAppear {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .auth-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .auth-header .logo-icon {
            width: 68px;
            height: 68px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
            border-radius: 20px;
            background: #E9F9EF;
            color: #16A34A;
            font-size: 32px;
            box-shadow: 0 6px 18px rgba(22, 163, 74, 0.12);
        }

        .auth-header h1 {
            margin: 0;
            font-size: 31px;
            font-weight: 800;
            color: #111B14;
            letter-spacing: -1px;
        }

        .auth-header h1 span {
            color: #16A34A;
        }

        .auth-header p {
            margin-top: 9px;
            color: #737B75;
            font-size: 13px;
        }

        .auth-label {
            display: block;
            margin-bottom: 8px;
            color: #25342A;
            font-size: 13px;
            font-weight: 600;
        }

        .alert {
            padding: 13px 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            text-align: center;
            font-size: 13px;
        }

        .alert-error {
            background: #FFF0F0;
            border: 1px solid #F5B8B8;
            color: #C62828;
        }

        .alert-success {
            background: #EAF9EF;
            border: 1px solid #A5DFB6;
            color: #16803B;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .input-container {
            position: relative;
        }

        .input-container > i {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: #16A34A;
            font-size: 15px;
        }

        .form-group input {
            width: 100%;
            padding: 14px 15px 14px 45px;
            border-radius: 11px;
            border: 1px solid #DCE4DE;
            background: #F8FAF8;
            color: #1B2A20;
            font-family: 'Poppins', sans-serif;
            font-size: 13px;
            transition: all 0.3s ease;
        }

        .form-group input:focus {
            outline: none;
            border-color: #16A34A;
            background: #ffffff;
            box-shadow: 0 0 0 4px rgba(22, 163, 74, 0.10);
        }

        .form-group input::placeholder {
            color: #A0AAA3;
        }

        .btn-login {
            width: 100%;
            border: none;
            padding: 15px;
            border-radius: 11px;
            background: linear-gradient(135deg, #16A34A, #15803D);
            color: #ffffff;
            font-family: 'Poppins', sans-serif;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            margin-top: 7px;
            transition: all 0.3s ease;
        }

        .btn-login i {
            margin-left: 8px;
        }

        .btn-login:hover {
            background: linear-gradient(135deg, #15803D, #166534);
            transform: translateY(-2px);
            box-shadow: 0 9px 22px rgba(22, 163, 74, 0.28);
        }

        .auth-footer {
            text-align: center;
            margin-top: 25px;
            padding-top: 20px;
            border-top: 1px solid #E7ECE8;
        }

        .auth-footer p {
            margin: 10px 0;
            color: #707A73;
            font-size: 12px;
        }

        .auth-footer a {
            color: #15803D;
            font-weight: 700;
            text-decoration: none;
            transition: color 0.3s ease;
        }

        .auth-footer a:hover {
            color: #16A34A;
            text-decoration: underline;
        }

        .auth-brand-footer {
            text-align: center;
            margin-top: 22px;
            color: #829187;
            font-size: 11px;
            letter-spacing: 1px;
        }

        @media (max-width: 600px) {
            body.auth-body {
                padding: 15px;
            }

            .auth-card {
                padding: 35px 23px;
            }

            .auth-header h1 {
                font-size: 27px;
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
