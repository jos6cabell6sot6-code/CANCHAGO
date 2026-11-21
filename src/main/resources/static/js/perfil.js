/**
 * SportReserve - Perfil JavaScript
 * Edición de datos personales
 */

document.addEventListener('DOMContentLoaded', function() {
    initProfileForm();
    initPhoneValidation();
    initPasswordToggle();
});

// Formulario de perfil
function initProfileForm() {
    const form = document.querySelector('.perfil-form');
    
    if (form) {
        form.addEventListener('submit', function(e) {
            const email = document.querySelector('input[name="email"]')?.value;
            const telefono = document.querySelector('input[name="telefono"]')?.value;
            const password = document.querySelector('input[name="password"]')?.value;
            let isValid = true;
            
            if (!email || !isValidEmail(email)) {
                showFieldError(document.querySelector('input[name="email"]'), 'Email inválido');
                isValid = false;
            }
            
            if (telefono && !isValidPhone(telefono)) {
                showFieldError(document.querySelector('input[name="telefono"]'), 'Teléfono inválido (9 dígitos)');
                isValid = false;
            }
            
            if (password && password.length < 6) {
                showFieldError(document.querySelector('input[name="password"]'), 'La contraseña debe tener al menos 6 caracteres');
                isValid = false;
            }
            
            if (!isValid) {
                e.preventDefault();
            } else if (password) {
                const confirmChange = confirm('¿Estás seguro de cambiar tu contraseña?');
                if (!confirmChange) {
                    e.preventDefault();
                }
            }
        });
        
        // Limpiar errores al escribir
        const inputs = form.querySelectorAll('input');
        inputs.forEach(input => {
            input.addEventListener('input', function() {
                clearFieldError(this);
            });
        });
    }
}

// Validación de teléfono en tiempo real
function initPhoneValidation() {
    const phoneInput = document.querySelector('input[name="telefono"]');
    
    if (phoneInput) {
        phoneInput.addEventListener('input', function() {
            this.value = this.value.replace(/[^0-9]/g, '').slice(0, 9);
        });
    }
}

// Mostrar/ocultar contraseña
function initPasswordToggle() {
    const toggleBtn = document.querySelector('.toggle-password');
    if (toggleBtn) {
        toggleBtn.addEventListener('click', function() {
            const input = document.querySelector('input[name="password"]');
            const icon = this.querySelector('i');
            
            if (input.type === 'password') {
                input.type = 'text';
                icon.classList.remove('fa-eye');
                icon.classList.add('fa-eye-slash');
            } else {
                input.type = 'password';
                icon.classList.remove('fa-eye-slash');
                icon.classList.add('fa-eye');
            }
        });
    }
}

function isValidEmail(email) {
    return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
}

function isValidPhone(phone) {
    return /^\d{9}$/.test(phone);
}

function showFieldError(input, message) {
    if (!input) return;
    input.style.borderColor = '#dc3545';
    let error = input.parentElement?.querySelector('.field-error');
    if (!error && input.parentElement) {
        error = document.createElement('small');
        error.className = 'field-error';
        error.style.cssText = 'color: #dc3545; font-size: 0.7rem; margin-top: 0.3rem; display: block;';
        input.parentElement.appendChild(error);
    }
    if (error) error.textContent = message;
}

function clearFieldError(input) {
    if (input) {
        input.style.borderColor = '';
        const error = input.parentElement?.querySelector('.field-error');
        if (error) error.remove();
    }
}