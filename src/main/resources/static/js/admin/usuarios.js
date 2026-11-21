/**
 * SportReserve - Usuario Cliente JavaScript
 * Funciones para la vista de usuario/cliente
 */

document.addEventListener('DOMContentLoaded', function() {
    initUserMenu();
    initQuickActions();
    initDashboardStats();
    initWelcomeMessage();
});

// Menú de usuario
function initUserMenu() {
    const userMenuBtn = document.querySelector('.user-menu-btn');
    const userDropdown = document.querySelector('.user-dropdown');
    
    if (userMenuBtn && userDropdown) {
        userMenuBtn.addEventListener('click', function(e) {
            e.stopPropagation();
            userDropdown.classList.toggle('show');
        });
        
        document.addEventListener('click', function() {
            userDropdown.classList.remove('show');
        });
    }
}

// Acciones rápidas para el usuario
function initQuickActions() {
    const quickReserveBtn = document.querySelector('.quick-reserve');
    const quickHistoryBtn = document.querySelector('.quick-history');
    
    if (quickReserveBtn) {
        quickReserveBtn.addEventListener('click', function() {
            window.location.href = '/reservas';
        });
    }
    
    if (quickHistoryBtn) {
        quickHistoryBtn.addEventListener('click', function() {
            window.location.href = '/mis-reservas';
        });
    }
}

// Estadísticas del dashboard de usuario
function initDashboardStats() {
    const stats = document.querySelectorAll('.user-stat-number');
    
    stats.forEach(stat => {
        const target = parseInt(stat.textContent);
        if (!isNaN(target)) {
            let current = 0;
            const increment = target / 50;
            const updateNumber = () => {
                current += increment;
                if (current < target) {
                    stat.textContent = Math.floor(current);
                    requestAnimationFrame(updateNumber);
                } else {
                    stat.textContent = target;
                }
            };
            updateNumber();
        }
    });
}

// Mensaje de bienvenida personalizado
function initWelcomeMessage() {
    const welcomeElement = document.querySelector('.welcome-message');
    if (welcomeElement) {
        const hour = new Date().getHours();
        let greeting = '';
        
        if (hour < 12) {
            greeting = 'Buenos días';
        } else if (hour < 18) {
            greeting = 'Buenas tardes';
        } else {
            greeting = 'Buenas noches';
        }
        
        welcomeElement.innerHTML = `${greeting}, <span class="user-name">${getUserName()}</span>`;
    }
}

// Obtener nombre del usuario desde el DOM o localStorage
function getUserName() {
    const nameElement = document.querySelector('.user-name-display');
    if (nameElement) {
        return nameElement.textContent;
    }
    
    // Intentar obtener de localStorage
    const savedName = localStorage.getItem('user_name');
    if (savedName) {
        return savedName;
    }
    
    return 'Deportista';
}

// Guardar preferencias del usuario
function saveUserPreferences() {
    const theme = document.querySelector('input[name="theme"]:checked')?.value;
    const notifications = document.querySelector('input[name="notifications"]')?.checked;
    
    if (theme) {
        localStorage.setItem('user_theme', theme);
        applyTheme(theme);
    }
    
    if (notifications !== undefined) {
        localStorage.setItem('user_notifications', notifications);
    }
}

// Aplicar tema seleccionado
function applyTheme(theme) {
    if (theme === 'dark') {
        document.body.classList.add('dark-theme');
        document.body.classList.remove('light-theme');
    } else if (theme === 'light') {
        document.body.classList.add('light-theme');
        document.body.classList.remove('dark-theme');
    }
}

// Cargar preferencias guardadas
function loadUserPreferences() {
    const savedTheme = localStorage.getItem('user_theme');
    if (savedTheme) {
        applyTheme(savedTheme);
        const themeRadio = document.querySelector(`input[name="theme"][value="${savedTheme}"]`);
        if (themeRadio) themeRadio.checked = true;
    }
    
    const savedNotifications = localStorage.getItem('user_notifications');
    if (savedNotifications !== null) {
        const notificationsCheckbox = document.querySelector('input[name="notifications"]');
        if (notificationsCheckbox) {
            notificationsCheckbox.checked = savedNotifications === 'true';
        }
    }
}

// Función para mostrar notificaciones al usuario
function showUserNotification(message, type = 'info') {
    const notification = document.createElement('div');
    notification.className = `user-notification user-notification-${type}`;
    notification.innerHTML = `
        <i class="fas ${type === 'success' ? 'fa-check-circle' : type === 'error' ? 'fa-exclamation-circle' : 'fa-info-circle'}"></i>
        <span>${message}</span>
        <button class="notification-close">&times;</button>
    `;
    notification.style.cssText = `
        position: fixed;
        bottom: 20px;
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
        box-shadow: 0 5px 20px rgba(0,0,0,0.3);
    `;
    
    const closeBtn = notification.querySelector('.notification-close');
    closeBtn.style.cssText = `
        background: none;
        border: none;
        color: inherit;
        font-size: 1.2rem;
        cursor: pointer;
        margin-left: 10px;
    `;
    
    closeBtn.addEventListener('click', () => notification.remove());
    
    document.body.appendChild(notification);
    
    setTimeout(() => {
        if (notification.parentElement) {
            notification.style.animation = 'slideOutRight 0.5s ease';
            setTimeout(() => notification.remove(), 500);
        }
    }, 4000);
}

// Inicializar eventos del perfil de usuario
function initUserProfileEvents() {
    const editProfileBtn = document.querySelector('.edit-profile-btn');
    if (editProfileBtn) {
        editProfileBtn.addEventListener('click', function() {
            window.location.href = '/perfil';
        });
    }
    
    const changePasswordBtn = document.querySelector('.change-password-btn');
    if (changePasswordBtn) {
        changePasswordBtn.addEventListener('click', function() {
            window.location.href = '/recuperar-password';
        });
    }
}

// Estilos para usuario
const userStyles = document.createElement('style');
userStyles.textContent = `
    .user-menu-btn {
        display: flex;
        align-items: center;
        gap: 10px;
        background: rgba(0, 255, 255, 0.1);
        padding: 8px 15px;
        border-radius: 30px;
        cursor: pointer;
        transition: all 0.3s ease;
    }
    .user-menu-btn:hover {
        background: rgba(0, 255, 255, 0.2);
    }
    .user-dropdown {
        position: absolute;
        top: 100%;
        right: 0;
        width: 250px;
        background: rgba(20, 30, 55, 0.95);
        backdrop-filter: blur(10px);
        border-radius: 15px;
        border: 1px solid rgba(0, 255, 255, 0.3);
        display: none;
        z-index: 1000;
    }
    .user-dropdown.show {
        display: block;
    }
    .user-dropdown a {
        display: flex;
        align-items: center;
        gap: 10px;
        padding: 12px 15px;
        color: #fff;
        text-decoration: none;
        transition: background 0.3s;
    }
    .user-dropdown a:hover {
        background: rgba(0, 255, 255, 0.1);
    }
    .user-dropdown a i {
        width: 20px;
        color: #0ff;
    }
    .user-dropdown .divider {
        height: 1px;
        background: rgba(255, 255, 255, 0.1);
        margin: 5px 0;
    }
    .user-stat-card {
        background: rgba(20, 30, 55, 0.7);
        backdrop-filter: blur(10px);
        border-radius: 20px;
        padding: 1.2rem;
        text-align: center;
        border: 1px solid rgba(0, 255, 255, 0.2);
        transition: all 0.3s ease;
    }
    .user-stat-card:hover {
        transform: translateY(-5px);
        border-color: rgba(0, 255, 255, 0.5);
    }
    .user-stat-number {
        font-size: 2rem;
        font-weight: 700;
        color: #0ff;
    }
    .user-stat-label {
        font-size: 0.8rem;
        color: #aaa;
        margin-top: 5px;
    }
    .welcome-message {
        font-size: 1.2rem;
        margin-bottom: 1rem;
    }
    .welcome-message .user-name {
        color: #0ff;
        font-weight: 600;
    }
`;
document.head.appendChild(userStyles);

// Exportar funciones para uso global
window.showUserNotification = showUserNotification;
window.saveUserPreferences = saveUserPreferences;
window.loadUserPreferences = loadUserPreferences;