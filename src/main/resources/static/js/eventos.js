/**
 * SportReserve - Eventos JavaScript
 */

document.addEventListener('DOMContentLoaded', function() {
    initEventFilters();
    initNewsletterForm();
    initCountdowns();
});

// Filtros de eventos
function initEventFilters() {
    const filterSelect = document.getElementById('filtroEstado');
    const eventos = document.querySelectorAll('.evento-destacado');
    
    if (filterSelect && eventos.length) {
        filterSelect.addEventListener('change', function() {
            const estado = this.value;
            
            eventos.forEach(evento => {
                const eventoEstado = evento.querySelector('.evento-estado span')?.textContent;
                
                if (estado === 'todos' || eventoEstado === estado) {
                    evento.style.display = 'grid';
                    setTimeout(() => evento.style.opacity = '1', 10);
                } else {
                    evento.style.opacity = '0';
                    setTimeout(() => evento.style.display = 'none', 300);
                }
            });
        });
    }
}

// Newsletter subscription
function initNewsletterForm() {
    const form = document.querySelector('.newsletter-form');
    if (form) {
        form.addEventListener('submit', function(e) {
            e.preventDefault();
            const email = this.querySelector('input[type="email"]').value;
            
            if (isValidEmail(email)) {
                showAlert('¡Gracias por suscribirte! Recibirás nuestras novedades.', 'success');
                this.reset();
            } else {
                showAlert('Ingresa un email válido', 'error');
            }
        });
    }
}

// Countdown para eventos
function initCountdowns() {
    const eventos = document.querySelectorAll('.evento-destacado');
    
    eventos.forEach(evento => {
        const fechaTexto = evento.querySelector('.evento-info-item span')?.textContent;
        if (fechaTexto) {
            const fechaEvento = parseFechaEvento(fechaTexto);
            if (fechaEvento) {
                iniciarCountdown(evento, fechaEvento);
            }
        }
    });
}

function parseFechaEvento(fechaStr) {
    const partes = fechaStr.split('/');
    if (partes.length === 3) {
        return new Date(partes[2], partes[1] - 1, partes[0]);
    }
    return null;
}

function iniciarCountdown(elemento, fecha) {
    const countdownSpan = document.createElement('span');
    countdownSpan.className = 'evento-countdown';
    countdownSpan.style.cssText = 'margin-left: 10px; color: #0ff; font-size: 0.8rem;';
    elemento.querySelector('.evento-info-item:first-child')?.appendChild(countdownSpan);
    
    function updateCountdown() {
        const ahora = new Date();
        const diferencia = fecha - ahora;
        
        if (diferencia <= 0) {
            countdownSpan.textContent = ' - ¡Evento en curso!';
            return;
        }
        
        const dias = Math.floor(diferencia / (1000 * 60 * 60 * 24));
        const horas = Math.floor((diferencia % (86400000)) / (3600000));
        
        if (dias > 0) {
            countdownSpan.textContent = ` - ${dias}d ${horas}h`;
        } else if (horas > 0) {
            countdownSpan.textContent = ` - ${horas}h`;
        } else {
            countdownSpan.textContent = ' - Muy pronto';
        }
    }
    
    updateCountdown();
    setInterval(updateCountdown, 3600000);
}

function isValidEmail(email) {
    return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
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