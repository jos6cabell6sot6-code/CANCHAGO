
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<footer class="main-footer cg-footer">
    <div class="footer-content">

        <!-- Información de la marca -->
        <div class="footer-col">
            <h4 class="footer-brand">Cancha<span>GO</span></h4>
            <p>Reserva tu cancha, organiza tu partido y disfruta del deporte.</p>

            <div class="social-icons">
                <a href="#" aria-label="Facebook"><i class="fab fa-facebook-f"></i></a>
                <a href="#" aria-label="Instagram"><i class="fab fa-instagram"></i></a>
                <a href="#" aria-label="WhatsApp"><i class="fab fa-whatsapp"></i></a>
                <a href="#" aria-label="TikTok"><i class="fab fa-tiktok"></i></a>
            </div>
        </div>

        <!-- Enlaces rápidos -->
        <div class="footer-col">
            <h4>Enlaces rápidos</h4>
            <ul>
                <li><a href="<%=request.getContextPath()%>/">Inicio</a></li>
                <li><a href="<%=request.getContextPath()%>/canchas">Canchas</a></li>
                <li><a href="<%=request.getContextPath()%>/eventos">Eventos</a></li>
                <li><a href="<%=request.getContextPath()%>/precios">Precios</a></li>
                <li><a href="<%=request.getContextPath()%>/contacto">Contacto</a></li>
            </ul>
        </div>

        <!-- Información de contacto -->
        <div class="footer-col">
            <h4>Contáctanos</h4>
            <p><i class="fas fa-phone"></i> Información telefónica</p>
            <p><i class="fas fa-envelope"></i> Correo de contacto</p>
            <p><i class="fas fa-map-marker-alt"></i> Perú</p>
        </div>

    </div>

    <div class="footer-bottom">
        <p>&copy; 2026 CanchaGO. Todos los derechos reservados.</p>
        <p>Reserva · Juega · Disfruta</p>
    </div>
</footer>

<script src="<%=request.getContextPath()%>/js/main.js"></script>

</body>
</html>
