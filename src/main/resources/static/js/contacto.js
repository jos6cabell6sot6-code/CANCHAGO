/**
 * SportReserve - Contacto JavaScript
 * Formulario de contacto y validación
 */

document.addEventListener('DOMContentLoaded', function() {
    initContactForm();
    initWhatsAppButton();
    initMapMarker();
});

// Formulario de contacto
function initContactForm() {
    const form = document.getElementById('contactoForm');
    
    if (form) {
        form.addEventListener('submit', function(e) {
            e.preventDefault();
            
            const nombre = this.querySelector('input[placeholder*="nombre"]')?.value;
            const email = this.querySelector('input[type="email"]')?.value;
            const telefono = this.querySelector('input[type="tel"]')?.value;
            const mensaje = this.querySelector('textarea')?.value;
            
            let isValid = true;
            
            if (!nombre || nombre.trim().length < 2) {
                showFieldError(this.querySelector('input[placeholder*="nombre"]'), 'Ingresa tu nombre');
                isValid = false;
            }
            
            if (!email || !isValidEmail(email)) {
                showFieldError(this.querySelector('input[type="email"]'), 'Email inválido');
                isValid = false;
            }
            
            if (telefono && !isValidPhone(telefono)) {
                showFieldError(this.querySelector('input[type="tel"]'), 'Teléfono inválido (9 dígitos)');
                isValid = false;
            }
            
            if (!mensaje || mensaje.trim().length < 10) {
                showFieldError(this.querySelector('textarea'), 'Mensaje muy corto (mínimo 10 caracteres)');
                isValid = false;
            }
            
            if (isValid) {
                // Simular envío
                const submitBtn = this.querySelector('button[type="submit"]');
                const originalText = submitBtn.innerHTML;
                submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Enviando...';
                submitBtn.disabled = true;
                
                setTimeout(() => {
                    showAlert('Mensaje enviado correctamente. Te contactaremos pronto.', 'success');
                    form.reset();
                    submitBtn.innerHTML = originalText;
                    submitBtn.disabled = false;
                    
                    // Limpiar errores
                    document.querySelectorAll('.field-error').forEach(err => err.remove());
                }, 1500);
            }
        });
        
        // Limpiar errores al escribir
        const inputs = form.querySelectorAll('input, textarea');
        inputs.forEach(input => {
            input.addEventListener('input', function() {
                clearFieldError(this);
            });
        });
    }
}

// Botón de WhatsApp flotante
function initWhatsAppButton() {
    const whatsappBtn = document.createElement('a');
    whatsappBtn.href = 'https://wa.me/51987654321?text=Hola%2C%20quiero%20m%C3%A1s%20informaci%C3%B3n%20sobre%20las%20canchas';
    whatsappBtn.target = '_blank';
    whatsappBtn.innerHTML = '<i class="fab fa-whatsapp"></i>';
    whatsappBtn.style.cssText = `
        position: fixed;
        bottom: 30px;
        left: 30px;
        width: 60px;
        height: 60px;
        border-radius: 50%;
        background: #25D366;
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 2rem;
        z-index: 999;
        transition: all 0.3s ease;
        box-shadow: 0 4px 15px rgba(37, 211, 102, 0.3);
        text-decoration: none;
    `;
    
    whatsappBtn.addEventListener('mouseenter', function() {
        this.style.transform = 'scale(1.1)';
    });
    whatsappBtn.addEventListener('mouseleave', function() {
        this.style.transform = 'scale(1)';
    });
    
    if (!document.querySelector('a[href*="wa.me"]')) {
        document.body.appendChild(whatsappBtn);
    }
}

// Inicializar mapa (placeholder)
function initMapMarker() {
    const mapIframe = document.querySelector('.mapa iframe');
    if (mapIframe && !mapIframe.src.includes('maps.google.com')) {
        // Mapa de Lima - San Borja
        mapIframe.src = 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3901.5!2d-77.016667!3d-12.083333!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x9105c5f5f5f5f5f5%3A0x0!2zLTEywrAwNCc1OS45IlMgNzjCsDAwJzIwLjAiVw!5e0!3m2!1ses!2spe!4v1234567890';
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