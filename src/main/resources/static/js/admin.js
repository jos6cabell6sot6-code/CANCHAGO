/**
 * SportReserve - Admin Panel Principal JavaScript
 * Funciones globales del panel de administración
 */

document.addEventListener('DOMContentLoaded', function() {
    initAdminSidebar();
    initAdminNotifications();
    initAdminSearch();
    initResponsiveSidebar();
});

// Sidebar colapsable
function initAdminSidebar() {
    const sidebar = document.querySelector('.admin-sidebar');
    const toggleBtn = document.querySelector('.sidebar-toggle');
    
    if (toggleBtn && sidebar) {
        toggleBtn.addEventListener('click', function() {
            sidebar.classList.toggle('collapsed');
            
            // Guardar estado en localStorage
            const isCollapsed = sidebar.classList.contains('collapsed');
            localStorage.setItem('admin_sidebar_collapsed', isCollapsed);
        });
        
        // Restaurar estado guardado
        const savedState = localStorage.getItem('admin_sidebar_collapsed');
        if (savedState === 'true') {
            sidebar.classList.add('collapsed');
        }
    }
}

// Notificaciones del sistema
function initAdminNotifications() {
    const notificationBell = document.querySelector('.notification-bell');
    const notificationDropdown = document.querySelector('.notifications-dropdown');
    
    if (notificationBell && notificationDropdown) {
        notificationBell.addEventListener('click', function(e) {
            e.stopPropagation();
            notificationDropdown.classList.toggle('show');
        });
        
        document.addEventListener('click', function() {
            notificationDropdown.classList.remove('show');
        });
        
        // Simular notificaciones periódicas
        setInterval(() => {
            const newNotification = {
                title: 'Nueva reserva',
                message: 'Un cliente ha realizado una nueva reserva',
                time: 'Hace un momento'
            };
            
            addNotification(newNotification);
            updateNotificationBadge();
        }, 60000);
    }
}

function addNotification(notification) {
    const notificationList = document.querySelector('.notifications-list');
    if (notificationList) {
        const notificationItem = document.createElement('div');
        notificationItem.className = 'notification-item unread';
        notificationItem.innerHTML = `
            <div class="notification-icon">
                <i class="fas fa-calendar-check"></i>
            </div>
            <div class="notification-content">
                <h4>${notification.title}</h4>
                <p>${notification.message}</p>
                <span class="notification-time">${notification.time}</span>
            </div>
        `;
        
        notificationList.insertBefore(notificationItem, notificationList.firstChild);
        
        // Mantener solo 10 notificaciones
        while (notificationList.children.length > 10) {
            notificationList.removeChild(notificationList.lastChild);
        }
    }
}

function updateNotificationBadge() {
    const badge = document.querySelector('.notification-badge');
    const unreadCount = document.querySelectorAll('.notification-item.unread').length;
    
    if (badge) {
        if (unreadCount > 0) {
            badge.textContent = unreadCount > 9 ? '9+' : unreadCount;
            badge.style.display = 'flex';
        } else {
            badge.style.display = 'none';
        }
    }
}

// Búsqueda global en admin
function initAdminSearch() {
    const searchInput = document.querySelector('.admin-search input');
    
    if (searchInput) {
        searchInput.addEventListener('keyup', function(e) {
            if (e.key === 'Enter') {
                const searchTerm = this.value.toLowerCase().trim();
                if (searchTerm) {
                    performGlobalSearch(searchTerm);
                }
            }
        });
    }
}

function performGlobalSearch(term) {
    // Buscar en el contenido actual de la página
    const mainContent = document.querySelector('.admin-main');
    if (mainContent) {
        const text = mainContent.textContent.toLowerCase();
        if (text.includes(term)) {
            showAlert(`Resultados encontrados para: "${term}"`, 'info');
            
            // Resaltar resultados
            highlightSearchResults(term);
        } else {
            showAlert(`No se encontraron resultados para: "${term}"`, 'warning');
        }
    }
}

function highlightSearchResults(term) {
    const elements = document.querySelectorAll('.admin-main p, .admin-main h1, .admin-main h2, .admin-main h3, .admin-main td, .admin-main th');
    
    elements.forEach(el => {
        const originalHtml = el.innerHTML;
        const regex = new RegExp(`(${term})`, 'gi');
        const newHtml = originalHtml.replace(regex, '<mark style="background: rgba(0,255,255,0.3); color: #0ff; padding: 0 2px; border-radius: 3px;">$1</mark>');
        
        if (originalHtml !== newHtml) {
            el.innerHTML = newHtml;
            
            // Eliminar resaltado después de 3 segundos
            setTimeout(() => {
                el.innerHTML = originalHtml;
            }, 3000);
        }
    });
}

// Sidebar responsive en móvil
function initResponsiveSidebar() {
    const menuBtn = document.createElement('button');
    menuBtn.className = 'mobile-menu-btn';
    menuBtn.innerHTML = '<i class="fas fa-bars"></i>';
    menuBtn.style.cssText = `
        display: none;
        position: fixed;
        top: 15px;
        left: 15px;
        z-index: 1001;
        background: rgba(0, 255, 255, 0.2);
        border: none;
        color: #0ff;
        font-size: 1.5rem;
        padding: 10px;
        border-radius: 10px;
        cursor: pointer;
    `;
    
    const sidebar = document.querySelector('.admin-sidebar');
    const main = document.querySelector('.admin-main');
    
    if (sidebar && main) {
        document.body.appendChild(menuBtn);
        
        function checkMobile() {
            if (window.innerWidth <= 768) {
                menuBtn.style.display = 'block';
                sidebar.style.transform = 'translateX(-100%)';
                sidebar.style.position = 'fixed';
                sidebar.style.zIndex = '1000';
                main.style.marginLeft = '0';
                
                menuBtn.onclick = function() {
                    if (sidebar.style.transform === 'translateX(-100%)') {
                        sidebar.style.transform = 'translateX(0)';
                        menuBtn.innerHTML = '<i class="fas fa-times"></i>';
                    } else {
                        sidebar.style.transform = 'translateX(-100%)';
                        menuBtn.innerHTML = '<i class="fas fa-bars"></i>';
                    }
                };
            } else {
                menuBtn.style.display = 'none';
                sidebar.style.transform = '';
                sidebar.style.position = '';
                main.style.marginLeft = '';
            }
        }
        
        window.addEventListener('resize', checkMobile);
        checkMobile();
    }
}

// Función para mostrar alertas en admin
function showAlert(message, type) {
    const alertDiv = document.createElement('div');
    alertDiv.className = `alert alert-${type}`;
    alertDiv.innerHTML = `
        <i class="fas ${type === 'success' ? 'fa-check-circle' : type === 'error' ? 'fa-exclamation-circle' : 'fa-info-circle'}"></i>
        <span>${message}</span>
        <button class="alert-close">&times;</button>
    `;
    alertDiv.style.cssText = `
        position: fixed;
        top: 80px;
        right: 20px;
        z-index: 10000;
        padding: 12px 20px;
        border-radius: 30px;
        background: ${type === 'success' ? 'rgba(40, 167, 69, 0.95)' : type === 'error' ? 'rgba(220, 53, 69, 0.95)' : 'rgba(0, 255, 255, 0.95)'};
        color: ${type === 'info' ? '#000' : 'white'};
        animation: slideInRight 0.5s ease;
        display: flex;
        align-items: center;
        gap: 10px;
    `;
    
    const closeBtn = alertDiv.querySelector('.alert-close');
    closeBtn.style.cssText = `
        background: none;
        border: none;
        color: inherit;
        font-size: 1.2rem;
        cursor: pointer;
        margin-left: 10px;
    `;
    
    closeBtn.addEventListener('click', () => alertDiv.remove());
    
    document.body.appendChild(alertDiv);
    
    setTimeout(() => {
        if (alertDiv.parentElement) {
            alertDiv.style.animation = 'slideOutRight 0.5s ease';
            setTimeout(() => alertDiv.remove(), 500);
        }
    }, 5000);
}

// Estilos para animaciones
const adminStyles = document.createElement('style');
adminStyles.textContent = `
    @keyframes slideInRight {
        from { transform: translateX(100%); opacity: 0; }
        to { transform: translateX(0); opacity: 1; }
    }
    @keyframes slideOutRight {
        from { transform: translateX(0); opacity: 1; }
        to { transform: translateX(100%); opacity: 0; }
    }
    .admin-sidebar.collapsed {
        width: 80px;
    }
    .admin-sidebar.collapsed .sidebar-header h3,
    .admin-sidebar.collapsed .sidebar-header p,
    .admin-sidebar.collapsed .sidebar-nav ul li a span {
        display: none;
    }
    .admin-sidebar.collapsed .sidebar-nav ul li a {
        justify-content: center;
        padding: 12px;
    }
    .admin-sidebar.collapsed .sidebar-nav ul li a i {
        margin: 0;
        font-size: 1.3rem;
    }
    .admin-sidebar.collapsed ~ .admin-main {
        margin-left: 80px;
    }
    .notifications-dropdown {
        position: absolute;
        top: 100%;
        right: 0;
        width: 320px;
        background: rgba(20, 30, 55, 0.95);
        backdrop-filter: blur(10px);
        border-radius: 15px;
        border: 1px solid rgba(0, 255, 255, 0.3);
        display: none;
        z-index: 1000;
    }
    .notifications-dropdown.show {
        display: block;
    }
    .notification-item {
        display: flex;
        gap: 12px;
        padding: 12px;
        border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        cursor: pointer;
        transition: background 0.3s;
    }
    .notification-item:hover {
        background: rgba(0, 255, 255, 0.1);
    }
    .notification-item.unread {
        background: rgba(0, 255, 255, 0.05);
    }
    .notification-icon i {
        font-size: 1.2rem;
        color: #0ff;
    }
    .notification-content h4 {
        font-size: 0.85rem;
        margin-bottom: 3px;
    }
    .notification-content p {
        font-size: 0.75rem;
        color: #aaa;
    }
    .notification-time {
        font-size: 0.65rem;
        color: #666;
    }
    @media (max-width: 768px) {
        .admin-sidebar.collapsed ~ .admin-main {
            margin-left: 0;
        }
    }
`;
document.head.appendChild(adminStyles);