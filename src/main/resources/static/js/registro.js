/**
 * SportReserve - Registro JavaScript con API DNI
 */

document.addEventListener('DOMContentLoaded', function() {
    initDNIConsult();
    initPasswordMatch();
    initFormValidation();
});

// Consulta de DNI a la API
function initDNIConsult() {
    const consultBtn = document.querySelector('.btn-consultar');
    const dniInput = document.getElementById('dniInput');
    const nombresInput = document.getElementById('nombresInput');
    const apellidosInput = document.getElementById('apellidosInput');
    const emailInput = document.querySelector('input[name="email"]');
    const telefonoInput = document.querySelector('input[name="telefono"]');
    
    if (consultBtn && dniInput) {
        consultBtn.addEventListener('click', async function() {
            const dni = dniInput.value.trim();
            
            // Validar DNI
            if (!dni || dni.length !== 8 || !/^\d+$/.test(dni)) {
                showAlert('Ingrese un DNI válido de 8 dígitos', 'error');
                return;
            }
            
            // Mostrar loading
            const originalText = consultBtn.innerHTML;
            consultBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Consultando...';
            consultBtn.disabled = true;
            
            try {
                console.log('Consultando DNI:', dni);
                
                const response = await fetch('/api/consultar-dni?dni=' + dni, {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json'
                    }
                });
                
                const data = await response.json();
                console.log('Respuesta de API:', data);
                
                if (data && data.nombres) {
                    // Llenar campos automáticamente
                    if (nombresInput) {
                        nombresInput.value = data.nombres || '';
                    }
                    
                    if (apellidosInput) {
                        const apellidoPaterno = data.apellidoPaterno || '';
                        const apellidoMaterno = data.apellidoMaterno || '';
                        apellidosInput.value = (apellidoPaterno + ' ' + apellidoMaterno).trim();
                    }
                    
                    // Auto-generar email sugerido
                    if (emailInput && !emailInput.value) {
                        const nombreSinEspacios = (data.nombres || '').split(' ')[0] || '';
                        const apellidoSinEspacios = (data.apellidoPaterno || '').split(' ')[0] || '';
                        if (nombreSinEspacios && apellidoSinEspacios) {
                            const emailSugerido = `${nombreSinEspacios.toLowerCase()}.${apellidoSinEspacios.toLowerCase()}@email.com`;
                            emailInput.value = emailSugerido;
                        }
                    }
                    
                    showAlert('Datos cargados correctamente desde Reniec', 'success');
                    
                    // Enfocar en email
                    if (emailInput) emailInput.focus();
                    
                } else if (data && data.mensaje) {
                    showAlert(data.mensaje, 'error');
                } else {
                    showAlert('No se encontraron datos para este DNI. Por favor complete manualmente.', 'warning');
                }
                
            } catch (error) {
                console.error('Error en consulta DNI:', error);
                showAlert('Error al consultar el DNI. Verifique su conexión o complete manualmente.', 'error');
            } finally {
                consultBtn.innerHTML = originalText;
                consultBtn.disabled = false;
            }
        });
    }
}

// Mostrar/ocultar contraseña
function initPasswordMatch() {
    const passwordInput = document.getElementById('passwordInput');
    const confirmInput = document.getElementById('confirmPasswordInput');
    const submitBtn = document.getElementById('registroBtn');
    
    if (passwordInput && confirmInput && submitBtn) {
        function validateMatch() {
            if (passwordInput.value !== confirmInput.value) {
                confirmInput.setCustomValidity('Las contraseñas no coinciden');
                confirmInput.style.borderColor = '#dc3545';
                return false;
            } else {
                confirmInput.setCustomValidity('');
                confirmInput.style.borderColor = '';
                return true;
            }
        }
        
        passwordInput.addEventListener('input', validateMatch);
        confirmInput.addEventListener('input', validateMatch);
        
        submitBtn.addEventListener('click', function(e) {
            if (!validateMatch()) {
                e.preventDefault();
                showAlert('Las contraseñas no coinciden', 'error');
            }
        });
    }
}

// Validación de formulario completa
function initFormValidation() {
    const form = document.querySelector('.auth-form');
    if (form) {
        form.addEventListener('submit', function(e) {
            const dni = document.querySelector('input[name="dni"]');
            const nombres = document.querySelector('input[name="nombres"]');
            const apellidos = document.querySelector('input[name="apellidos"]');
            const email = document.querySelector('input[name="email"]');
            const telefono = document.querySelector('input[name="telefono"]');
            const password = document.querySelector('input[name="password"]');
            let isValid = true;
            
            if (!dni || !/^\d{8}$/.test(dni.value)) {
                showFieldError(dni, 'DNI inválido (8 dígitos)');
                isValid = false;
            }
            
            if (!nombres || nombres.value.trim().length < 2) {
                showFieldError(nombres, 'Ingresa tus nombres');
                isValid = false;
            }
            
            if (!apellidos || apellidos.value.trim().length < 2) {
                showFieldError(apellidos, 'Ingresa tus apellidos');
                isValid = false;
            }
            
            if (!email || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email.value)) {
                showFieldError(email, 'Email inválido');
                isValid = false;
            }
            
            if (telefono && telefono.value && !/^\d{9}$/.test(telefono.value)) {
                showFieldError(telefono, 'Teléfono inválido (9 dígitos)');
                isValid = false;
            }
            
            if (!password || password.value.length < 6) {
                showFieldError(password, 'La contraseña debe tener al menos 6 caracteres');
                isValid = false;
            }
            
            if (!isValid) {
                e.preventDefault();
            }
        });
    }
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

function showAlert(message, type) {
    const alertDiv = document.createElement('div');
    alertDiv.className = `alert alert-${type}`;
    const icon = type === 'success' ? 'fa-check-circle' : type === 'warning' ? 'fa-exclamation-triangle' : 'fa-exclamation-circle';
    alertDiv.innerHTML = `<i class="fas ${icon}"></i>${message}`;
    alertDiv.style.cssText = `
        position: fixed;
        top: 20px;
        right: 20px;
        z-index: 10000;
        padding: 12px 20px;
        border-radius: 30px;
        background: ${type === 'success' ? 'rgba(40, 167, 69, 0.95)' : type === 'warning' ? 'rgba(255, 193, 7, 0.95)' : 'rgba(220, 53, 69, 0.95)'};
        color: ${type === 'warning' ? '#000' : 'white'};
        animation: slideInRight 0.5s ease;
        box-shadow: 0 5px 15px rgba(0,0,0,0.3);
    `;
    document.body.appendChild(alertDiv);
    setTimeout(() => {
        if (alertDiv.parentElement) {
            alertDiv.style.animation = 'slideOutRight 0.5s ease';
            setTimeout(() => alertDiv.remove(), 500);
        }
    }, 4000);
}