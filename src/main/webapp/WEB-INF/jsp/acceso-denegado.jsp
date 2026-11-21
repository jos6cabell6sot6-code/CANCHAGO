<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SportReserve - Acceso Denegado</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #0a0f1e 0%, #0f172a 100%);
            color: #fff;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .error-container { text-align: center; padding: 2rem; }
        .error-card {
            background: rgba(20, 30, 55, 0.95);
            backdrop-filter: blur(12px);
            border-radius: 40px;
            padding: 3rem;
            border: 1px solid rgba(0, 255, 255, 0.3);
            max-width: 500px;
        }
        .error-icon { font-size: 5rem; color: #ff4757; margin-bottom: 1.5rem; animation: pulse 2s infinite; }
        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.1); text-shadow: 0 0 20px #ff4757; }
            100% { transform: scale(1); }
        }
        .error-code { font-size: 6rem; font-weight: 800; background: linear-gradient(135deg, #ff4757, #ff6b81); -webkit-background-clip: text; background-clip: text; color: transparent; }
        .error-card h2 { font-size: 2rem; margin: 1rem 0; color: #ff4757; }
        .error-card p { color: #ccc; margin-bottom: 0.5rem; }
        .error-buttons { display: flex; gap: 1rem; justify-content: center; margin-top: 2rem; }
        .btn-home, .btn-contact {
            padding: 12px 25px;
            border-radius: 40px;
            text-decoration: none;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 10px;
        }
        .btn-home { background: linear-gradient(135deg, #0ff, #0a7); color: #000; }
        .btn-contact { background: rgba(255,255,255,0.1); color: #fff; border: 1px solid rgba(0,255,255,0.3); }
        .btn-home:hover, .btn-contact:hover { transform: translateY(-3px); }
        @media (max-width: 480px) {
            .error-card { padding: 2rem; }
            .error-buttons { flex-direction: column; }
        }
    </style>
</head>
<body>
<div class="error-container">
    <div class="error-card">
        <div class="error-icon"><i class="fas fa-ban"></i></div>
        <div class="error-code">403</div>
        <h2>Acceso Denegado</h2>
        <p>No tienes permisos para acceder a esta página.</p>
        <p>Esta área está restringida para administradores.</p>
        <div class="error-buttons">
            <a href="${pageContext.request.contextPath}/" class="btn-home"><i class="fas fa-home"></i> Volver al Inicio</a>
            <a href="${pageContext.request.contextPath}/contacto" class="btn-contact"><i class="fas fa-envelope"></i> Contactar</a>
        </div>
    </div>
</div>
</body>
</html>