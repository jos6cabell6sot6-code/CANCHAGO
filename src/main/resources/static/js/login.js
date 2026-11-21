/**
 * SportReserve - Login JavaScript
 */

document.addEventListener('DOMContentLoaded', function() {
    initPasswordToggle();
    initRememberMe();
    initFormValidation();
});

// Mostrar/ocultar contraseña
function initPasswordToggle() {
    const toggleBtn = document.querySelector('.toggle-password');
    if (toggleBtn) {
        toggleBtn.addEventListener('click', function() {
            const input = this.parentElement.querySelector('input');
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

// Recordar usuario
function initRememberMe() {
    const checkbox = document.querySelector('input[name="remember-me"]');
    const usernameInput = document.querySelector('input[name="username"]');
    
    if (checkbox && usernameInput) {
        const savedUsername = localStorage.getItem('saved_username');
        if (savedUsername) {
            usernameInput.value = savedUsername;
            checkbox.checked = true;
        }
        
        checkbox.addEventListener('change', function() {
            if (this.checked) {
                localStorage.setItem('saved_username', usernameInput.value);
            } else {
                localStorage.removeItem('saved_username');
            }
        });
        
        usernameInput.addEventListener('change', function() {
            if (checkbox.checked) {
                localStorage.setItem('saved_username', this.value);
            }
        });
    }
}

// Validación de formulario
function initFormValidation() {
    const form = document.querySelector('.auth-form');
    if (form) {
        form.addEventListener('submit', function(e) {
            const username = document.querySelector('input[name="username"]');
            const password = document.querySelector('input[name="password"]');
            let isValid = true;
            
            if (!username.value.trim()) {
                showFieldError(username, 'Ingresa tu DNI o email');
                isValid = false;
            } else {
                clearFieldError(username);
            }
            
            if (!password.value) {
                showFieldError(password, 'Ingresa tu contraseña');
                isValid = false;
            } else if (password.value.length < 4) {
                showFieldError(password, 'La contraseña debe tener al menos 4 caracteres');
                isValid = false;
            } else {
                clearFieldError(password);
            }
            
            if (!isValid) {
                e.preventDefault();
            }
        });
    }
}

function showFieldError(input, message) {
    input.style.borderColor = '#dc3545';
    let error = input.parentElement.querySelector('.field-error');
    if (!error) {
        error = document.createElement('small');
        error.className = 'field-error';
        error.style.cssText = 'color: #dc3545; font-size: 0.7rem; margin-top: 0.3rem; display: block;';
        input.parentElement.appendChild(error);
    }
    error.textContent = message;
}

function clearFieldError(input) {
    input.style.borderColor = '';
    const error = input.parentElement.querySelector('.field-error');
    if (error) error.remove();
}