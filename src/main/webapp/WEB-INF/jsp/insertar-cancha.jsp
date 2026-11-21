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

<style>
.form-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 1rem;
}
.form-group {
    margin-bottom: 1rem;
}
.form-group label {
    display: block;
    margin-bottom: 0.3rem;
    color: #ccc;
}
.form-group input, .form-group select, .form-group textarea {
    width: 100%;
    padding: 10px 15px;
    border-radius: 30px;
    border: 1px solid rgba(0,255,255,0.2);
    background: rgba(255,255,255,0.1);
    color: white;
}
.form-group textarea {
    border-radius: 20px;
}
.alert {
    padding: 12px;
    border-radius: 30px;
    margin-bottom: 1rem;
    text-align: center;
}
.alert-success {
    background: rgba(40,167,69,0.2);
    border: 1px solid #28a745;
    color: #28a745;
}
.alert-error {
    background: rgba(220,53,69,0.2);
    border: 1px solid #dc3545;
    color: #dc3545;
}
.form-actions {
    display: flex;
    gap: 1rem;
    margin-top: 1rem;
}
.btn-primary {
    background: linear-gradient(135deg, #0ff, #0a7);
    border: none;
    padding: 12px 25px;
    border-radius: 40px;
    color: #000;
    font-weight: 600;
    cursor: pointer;
    text-decoration: none;
    display: inline-block;
}
.btn-secondary {
    background: rgba(255,255,255,0.1);
    border: 1px solid rgba(0,255,255,0.3);
    padding: 12px 25px;
    border-radius: 40px;
    color: #fff;
    text-decoration: none;
    display: inline-block;
}
@media (max-width: 600px) {
    .form-row {
        grid-template-columns: 1fr;
    }
    .form-actions {
        flex-direction: column;
    }
}
</style>

<jsp:include page="includes/footer.jsp" />