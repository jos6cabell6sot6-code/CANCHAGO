<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<jsp:include page="includes/header.jsp" />

<main>
    <section class="section-card">
        <div class="glass-card">
            <h2><i class="fas fa-plus-circle"></i> Insertar Nueva Cancha</h2>
            
            <c:if test="${not empty mensaje}">
                <div class="alert alert-success">${mensaje}</div>
            </c:if>
            <c:if test="${not empty error}">
                <div class="alert alert-error">${error}</div>
            </c:if>
            
            <form action="${pageContext.request.contextPath}/admin/insertar-cancha" method="post" class="admin-form">
                <div class="form-row">
                    <div class="form-group">
                        <label>Nombre de la Cancha:</label>
                        <input type="text" name="nombre" required>
                    </div>
                    <div class="form-group">
                        <label>Tipo de Deporte:</label>
                        <select name="tipo" required>
                            <option value="Fútbol">Fútbol</option>
                            <option value="Tenis">Tenis</option>
                            <option value="Básquet">Básquet</option>
                            <option value="Vóley">Vóley</option>
                            <option value="Paddle">Paddle</option>
                            <option value="Frontón">Frontón</option>
                        </select>
                    </div>
                </div>
                
                <div class="form-group">
                    <label>Descripción:</label>
                    <textarea name="descripcion" rows="3" placeholder="Descripción de la cancha..."></textarea>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label>Precio por Hora (S/):</label>
                        <input type="number" step="0.01" name="precioHora" required>
                    </div>
                    <div class="form-group">
                        <label>Capacidad (personas):</label>
                        <input type="number" name="capacidad" value="10" required>
                    </div>
                </div>
                
                <div class="form-group">
                    <label>URL de Imagen:</label>
                    <input type="text" name="imagenUrl" placeholder="/img/canchas/nombre.jpg">
                    <small>Ejemplo: /img/canchas/futbol7.jpg</small>
                </div>
                
                <div class="form-group">
                    <label>Estado:</label>
                    <select name="estado">
                        <option value="DISPONIBLE">Disponible</option>
                        <option value="MANTENIMIENTO">Mantenimiento</option>
                    </select>
                </div>
                
                <div class="form-actions">
                    <button type="submit" class="btn-primary"><i class="fas fa-save"></i> Guardar Cancha</button>
                    <a href="${pageContext.request.contextPath}/admin/listar-canchas" class="btn-secondary">Ver Canchas</a>
                </div>
            </form>
        </div>
    </section>
</main>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/vistas/insertar-cancha-1.css">

<jsp:include page="includes/footer.jsp" />
