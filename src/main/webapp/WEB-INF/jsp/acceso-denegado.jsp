<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SportReserve - Acceso Denegado</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/vistas/acceso-denegado-1.css">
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
