/**
 * SportReserve - Pago JavaScript
 * Métodos de pago y QR
 */

document.addEventListener('DOMContentLoaded', function() {
    initPaymentMethods();
    initFormValidation();
    initCopyReference();
});

// Métodos de pago
function initPaymentMethods() {
    const metodoInputs = document.querySelectorAll('input[name="metodoPago"]');
    const qrYape = document.getElementById('qrYape');
    const qrPlin = document.getElementById('qrPlin');
    const datosBancarios = document.getElementById('datosBancarios');
    
    if (metodoInputs.length) {
        metodoInputs.forEach(input => {
            input.addEventListener('change', function() {
                // Ocultar todos
                if (qrYape) qrYape.style.display = 'none';
                if (qrPlin) qrPlin.style.display = 'none';
                if (datosBancarios) datosBancarios.style.display = 'none';
                
                // Mostrar según selección
                if (this.value === 'YAPE' && qrYape) {
                    qrYape.style.display = 'block';
                } else if (this.value === 'PLIN' && qrPlin) {
                    qrPlin.style.display = 'block';
                } else if (this.value === 'TRANSFERENCIA' && datosBancarios) {
                    datosBancarios.style.display = 'block';
                }
            });
        });
    }
}

// Validación del formulario de pago
function initFormValidation() {
    const form = document.querySelector('.pago-opciones form');
    
    if (form) {
        form.addEventListener('submit', function(e) {
            const metodoSeleccionado = document.querySelector('input[name="metodoPago"]:checked');
            
            if (!metodoSeleccionado) {
                e.preventDefault();
                showAlert('Selecciona un método de pago', 'error');
                return;
            }
            
            // Mostrar loading
            const submitBtn = this.querySelector('button[type="submit"]');
            if (submitBtn) {
                const originalText = submitBtn.innerHTML;
                submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Procesando...';
                submitBtn.disabled = true;
                
                setTimeout(() => {
                    submitBtn.innerHTML = originalText;
                    submitBtn.disabled = false;
                }, 3000);
            }
        });
    }
}

// Copiar referencia bancaria
function initCopyReference() {
    const copyBtn = document.getElementById('copyReferencia');
    const referenciaSpan = document.getElementById('referenciaTexto');
    
    if (copyBtn && referenciaSpan) {
        copyBtn.addEventListener('click', function() {
            const textToCopy = referenciaSpan.textContent;
            navigator.clipboard.writeText(textToCopy).then(() => {
                showAlert('Referencia copiada al portapapeles', 'success');
            });
        });
    }
}

// Función para generar referencia de pago
function generarReferencia(reservaId) {
    const fecha = new Date();
    const random = Math.floor(Math.random() * 10000);
    return `SPORT-${reservaId}-${fecha.getFullYear()}${fecha.getMonth() + 1}${random}`;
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