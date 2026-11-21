<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<jsp:include page="includes/header.jsp" />

<main>
    <section class="section-card">
        <div class="glass-card">
            <h2><i class="fas fa-list"></i> Listado de Canchas</h2>
            
            <div class="table-container" style="overflow-x: auto;">
                <table class="admin-table" style="width: 100%; border-collapse: collapse;">
                    <thead>
                        <tr>
                            <th style="padding: 12px; text-align: left; background: rgba(0,255,255,0.1);">ID</th>
                            <th style="padding: 12px; text-align: left; background: rgba(0,255,255,0.1);">Nombre</th>
                            <th style="padding: 12px; text-align: left; background: rgba(0,255,255,0.1);">Tipo</th>
                            <th style="padding: 12px; text-align: left; background: rgba(0,255,255,0.1);">Descripción</th>
                            <th style="padding: 12px; text-align: left; background: rgba(0,255,255,0.1);">Precio/hora</th>
                            <th style="padding: 12px; text-align: left; background: rgba(0,255,255,0.1);">Capacidad</th>
                            <th style="padding: 12px; text-align: left; background: rgba(0,255,255,0.1);">Estado</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="cancha" items="${canchas}">
                            <tr>
                                <td style="padding: 10px; border-bottom: 1px solid rgba(255,255,255,0.1);">${cancha.id}</td>
                                <td style="padding: 10px; border-bottom: 1px solid rgba(255,255,255,0.1);"><strong>${cancha.nombre}</strong></td>
                                <td style="padding: 10px; border-bottom: 1px solid rgba(255,255,255,0.1);"><span class="badge-tipo">${cancha.tipo}</span></td>
                                <td style="padding: 10px; border-bottom: 1px solid rgba(255,255,255,0.1);">${cancha.descripcion}</td>
                                <td style="padding: 10px; border-bottom: 1px solid rgba(255,255,255,0.1);" class="precio">S/ ${cancha.precioHora}</td>
                                <td style="padding: 10px; border-bottom: 1px solid rgba(255,255,255,0.1);"><i class="fas fa-users"></i> ${cancha.capacidad}</td>
                                <td style="padding: 10px; border-bottom: 1px solid rgba(255,255,255,0.1);">
                                    <span class="estado-badge ${cancha.estado}">${cancha.estado}</span>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty canchas}">
                            <tr>
                                <td colspan="7" style="padding: 20px; text-align: center;">No hay canchas registradas</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
            
            <div style="margin-top: 2rem; text-align: center; display: flex; gap: 1rem; justify-content: center;">
                <a href="${pageContext.request.contextPath}/admin/insertar-cancha" class="btn-primary">
                    <i class="fas fa-plus"></i> Insertar Nueva Cancha
                </a>
                <a href="${pageContext.request.contextPath}/admin/listar-usuarios" class="btn-secondary">
                    <i class="fas fa-users"></i> Ver Usuarios
                </a>
            </div>
        </div>
    </section>
</main>

<style>
.admin-table {
    width: 100%;
    border-collapse: collapse;
}
.admin-table th {
    background: rgba(0, 255, 255, 0.1);
    color: #0ff;
}
.badge-tipo {
    display: inline-block;
    padding: 4px 12px;
    border-radius: 20px;
    background: rgba(0,255,255,0.2);
    font-size: 0.8rem;
}
.estado-badge {
    display: inline-block;
    padding: 4px 12px;
    border-radius: 20px;
    font-size: 0.7rem;
    font-weight: 600;
}
.estado-badge.DISPONIBLE {
    background: rgba(40,167,69,0.2);
    color: #28a745;
}
.estado-badge.MANTENIMIENTO {
    background: rgba(255,193,7,0.2);
    color: #ffc107;
}
.precio {
    color: #0ff;
    font-weight: 600;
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
</style>

<jsp:include page="includes/footer.jsp" />