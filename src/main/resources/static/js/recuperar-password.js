/**
 * SportReserve - Recuperar Password JavaScript
 */

document.addEventListener('DOMContentLoaded', function() {
    initRecoverForm();
    initPasswordStrength();
});

// Formulario de recuperación
function initRecoverForm() {
    const form = document.getElementById('recuperarForm');
    
    if (form) {
        form.addEventListener('submit', function(e) {
            e.preventDefault();
            
            const identifier = document.getElementById('userIdentifier')?.value;
            
            if (!identifier || identifier.trim().length < 3) {
                showAlert('Ingresa tu email o DNI', 'error');
                return;
            }
            
            // Mostrar loading
            const submitBtn = this.querySelector('button[type="submit"]');
            const originalText = submitBtn.innerHTML;
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Enviando...';
            submitBtn.disabled = true;
            
            // Simular envío
            setTimeout(() => {
                showAlert('Se ha enviado un enlace de recuperación a tu correo electrónico.', 'success');
                submitBtn.innerHTML = originalText;
                submitBtn.disabled = false;
                
                // Redirigir después de 3 segundos
                setTimeout(() => {
                    window.location.href = '/login';
                }, 3000);
            }, 1500);
        });
    }
}

// Indicador de fuerza de contraseña (para nueva contraseña)
function initPasswordStrength() {
    const passwordInput = document.querySelector('input[type="password"]');
    
    if (passwordInput && !document.querySelector('.password-strength')) {
        const strengthIndicator = document.createElement('div');
        strengthIndicator.className = 'password-strength';
        strengthIndicator.style.cssText = 'margin-top: 5px; font-size: 0.7rem;';
        passwordInput.parentElement?.appendChild(strengthIndicator);
        
        passwordInput.addEventListener('input', function() {
            const password = this.value;
            const strength = calculatePasswordStrength(password);
            
            let color, text;
            switch(strength) {
                case 0:
                    color = '#dc3545';
                    text = 'Muy débil';
                    break;
                case 1:
                    color = '#ffc107';
                    text = 'Débil';
                    break;
                case 2:
                    color = '#17a2b8';
                    text = 'Media';
                    break;
                case 3:
                    color = '#28a745';
                    text = 'Fuerte';
                    break;
                default:
                    color = '#6c757d';
                    text = '';
            }
            
            strengthIndicator.innerHTML = `<span style="color: ${color};">${text}</span>`;
            if (strength === 0) strengthIndicator.innerHTML = '';
        });
    }
}

function calculatePasswordStrength(password) {
    let strength = 0;
    if (password.length >= 8) strength++;
    if (password.match(/[a-z]/)) strength++;
    if (password.match(/[A-Z]/)) strength++;
    if (password.match(/[0-9]/)) strength++;
    if (password.match(/[^a-zA-Z0-9]/)) strength++;
    return Math.min(strength, 3);
}

function showAlert(message, type) {
    const alertDiv = document.createElement('div');
    alertDiv.className = `alert alert-${type}`;
    alertDiv.innerHTML = `<i class="fas ${type === 'success' ? 'fa-check-circle' : 'fa-exclamation-circle'}"></i>${message}`;
    alertDiv.style.cssText = `
        position: fixed;
        top: 20px;
        right: 20px;
        z-index: 10000;
        padding: 12px 20px;
        border-radius: 30px;
        background: ${type === 'success' ? 'rgba(40, 167, 69, 0.95)' : 'rgba(220, 53, 69, 0.95)'};
        color: white;
        animation: slideInRight 0.5s ease;
    `;
    document.body.appendChild(alertDiv);
    setTimeout(() => alertDiv.remove(), 3000);
}