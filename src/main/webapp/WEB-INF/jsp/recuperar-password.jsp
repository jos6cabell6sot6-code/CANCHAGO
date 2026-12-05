<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CANCHA LA 10 - Recuperar Contraseña</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/styles.css">

    <style>

        /* ==========================================
           CANCHA LA 10 - RECUPERAR CONTRASEÑA
           ========================================== */

        .auth-body {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 35px 18px;
            font-family: 'Poppins', 'Segoe UI', sans-serif;

            background:
                linear-gradient(rgba(15, 15, 15, .85),
                                rgba(15, 15, 15, .95)),
                url('../img/canchas/banner.jpg') center / cover fixed no-repeat,
                #202020;
        }

        .auth-container {
            width: 100%;
            max-width: 480px;
            margin: auto;
        }

        .auth-card {
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-top: 5px solid #e5232e;
            border-radius: 16px;
            padding: clamp(25px, 5vw, 42px);
            box-shadow: 0 20px 60px rgba(0, 0, 0, .35);
            animation: aparecer .45s ease both;
        }

        /* ENCABEZADO */

        .auth-header {
            text-align: center;
            margin-bottom: 28px;
        }

        .auth-header .logo-icon {
            display: inline-flex;
            align-items: center;
            justify-content: center;

            width: 65px;
            height: 65px;

            margin-bottom: 10px;

            border-radius: 16px;

            background: #fff0f0;
            color: #e5232e;

            font-size: 2rem;
        }

        .auth-header h1 {
            margin: 0;
            color: #171717;

            font-size: 2rem;
            font-weight: 800;
        }

        .auth-header h1 span {
            color: #e5232e;
        }

        .auth-header p {
            margin-top: 8px;
            color: #656565;
            font-size: .95rem;
        }

        /* MENSAJE INFORMATIVO */

        .info-recuperacion {
            text-align: center;
            color: #656565;
            font-size: .90rem;
            line-height: 1.6;
            margin-bottom: 25px;
        }

        /* FORMULARIO */

        .form-group {
            margin-bottom: 18px;
        }

        .form-group label {
            display: block;
            margin-bottom: 7px;

            color: #292929;
            font-size: .91rem;
            font-weight: 600;
        }

        .form-group label i {
            color: #e5232e;
            margin-right: 5px;
        }

        .form-group input {
            display: block;
            width: 100%;
            min-height: 50px;

            padding: 12px 14px;

            border: 1px solid #d1d5db;
            border-radius: 8px;

            background: #ffffff;
            color: #171717;

            font-family: inherit;
            font-size: .95rem;

            box-sizing: border-box;

            transition: border-color .2s, box-shadow .2s;
        }

        .form-group input::placeholder {
            color: #9ca3af;
        }

        .form-group input:focus {
            outline: none;
            border-color: #e5232e;

            box-shadow: 0 0 0 3px
                        rgba(229, 35, 46, .12);
        }

        /* BOTÓN */

        .btn-login {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;

            width: 100%;
            min-height: 52px;

            margin-top: 10px;

            padding: 13px 20px;

            border: none;
            border-radius: 8px;

            background: #e5232e;
            color: #ffffff;

            font-family: inherit;
            font-size: 1rem;
            font-weight: 700;

            cursor: pointer;

            transition: background .2s, transform .2s;
        }

        .btn-login:hover {
            background: #bd1722;
            transform: translateY(-1px);
        }

        /* MENSAJE DE ÉXITO */

        .alert {
            padding: 13px 15px;
            border-radius: 8px;

            margin-top: 20px;

            text-align: center;

            font-size: .90rem;

            display: none;
        }

        .alert-success {
            background: #eaf8ef;
            border: 1px solid #a8dfb8;
            color: #176b38;
        }

        /* PIE */

        .auth-footer {
            text-align: center;

            margin-top: 23px;
            padding-top: 20px;

            border-top: 1px solid #e5e7eb;
        }

        .auth-footer a {
            color: #d91f2a;

            font-size: .92rem;
            font-weight: 700;

            text-decoration: none;
        }

        .auth-footer a:hover {
            text-decoration: underline;
        }

        /* ANIMACIÓN */

        @keyframes aparecer {

            from {
                opacity: 0;
                transform: translateY(15px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }

        }

        /* RESPONSIVE */

        @media (max-width: 600px) {

            .auth-body {
                padding: 18px 12px;
                background-attachment: scroll;
            }

            .auth-card {
                padding: 25px 20px;
                border-radius: 12px;
            }

            .auth-header .logo-icon {
                width: 58px;
                height: 58px;
                font-size: 1.7rem;
            }

        }

    </style>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/canchago-ui.css">
</head>

<body class="auth-body cg-auth-page">

<div class="auth-container">

    <div class="auth-card">

        <!-- ENCABEZADO -->

        <div class="auth-header">

            <i class="fas fa-futbol logo-icon"></i>

            <h1>CANCHA<span> LA 10</span></h1>

            <p>Recupera el acceso a tu cuenta</p>

        </div>


        <!-- INFORMACIÓN -->

        <div class="info-recuperacion">

            Ingresa tu correo electrónico o DNI y te enviaremos
            las instrucciones para recuperar tu contraseña.

        </div>


        <!-- FORMULARIO -->

        <form id="recuperarForm">

            <div class="form-group">

                <label>
                    <i class="fas fa-envelope"></i>
                    Email o DNI
                </label>

                <input
                    type="text"
                    id="userIdentifier"
                    placeholder="Ingresa tu correo o DNI"
                    required>

            </div>


            <button type="submit" class="btn-login">

                Enviar instrucciones

                <i class="fas fa-paper-plane"></i>

            </button>

        </form>


        <!-- MENSAJE -->

        <div id="mensajeExito" class="alert alert-success">

            <i class="fas fa-check-circle"></i>

            Se han enviado las instrucciones para recuperar tu contraseña.

        </div>


        <!-- PIE -->

        <div class="auth-footer">

            <a href="${pageContext.request.contextPath}/login">

                <i class="fas fa-arrow-left"></i>

                Volver al inicio de sesión

            </a>

        </div>

    </div>

</div>


<script>

document.getElementById('recuperarForm')
.addEventListener('submit', function(e) {

    e.preventDefault();

    const identifier =
        document.getElementById('userIdentifier').value;

    if (identifier) {

        document.getElementById('mensajeExito')
            .style.display = 'block';

        setTimeout(() => {

            window.location.href =
                '${pageContext.request.contextPath}/login';

        }, 3000);

    }

});

</script>

</body>
</html>
