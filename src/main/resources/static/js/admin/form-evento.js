/**
 * SportReserve - Admin Form Evento JavaScript
 */

document.addEventListener('DOMContentLoaded', function() {
    initImagePreview();
    initDateTimeValidation();
    initFormValidation();
});

// Vista previa de imagen
function initImagePreview() {
    const imagenUrlInput = document.querySelector('input[name="imagenUrl"]');
    const previewContainer = document.querySelector('.image-preview');
    
    if (imagenUrlInput && previewContainer) {
        imagenUrlInput.addEventListener('input', function() {
            const url = this.value;
            if (url && (url.startsWith('http') || url.startsWith('/img'))) {
                previewContainer.innerHTML = `
                    <img src="${url}" alt="Vista previa" onerror="this.src='/img/eventos/default.jpg'">
                    <button type="button" class="remove-preview" style="position: absolute; top: -5px; right: -5px; background: #dc3545; color: white; border: none; border-radius: 50%; width: 25px; height: 25px; cursor: pointer;">&times;</button>
                `;
                
                const removeBtn = previewContainer.querySelector('.remove-preview');
                if (removeBtn) {
                    removeBtn.addEventListener('click', function() {
                        previewContainer.innerHTML = '';
                        imagenUrlInput.value = '';
                    });
                }
            } else {
                previewContainer.innerHTML = '';
            }
        });
    }
}

// Validación de fechas y horas
function initDateTimeValidation() {
    const fechaInput = document.querySelector('input[name="fechaEvento"]');
    const horaInicio = document.querySelector('input[name="horaInicio"]');
    const horaFin = document.querySelector('input[name="horaFin"]');
    
    if (fechaInput) {
        const hoy = new Date().toISOString().split('T')[0];
        fechaInput.min = hoy;
    }
    
    if (horaInicio && horaFin) {
        horaInicio.addEventListener('change', function() {
            if (horaFin.value && this.value >= horaFin.value) {
                horaFin.value = '';
                showAlert('La hora de fin debe ser mayor a la hora de inicio', 'warning');
            }
        });
        
        horaFin.addEventListener('change', function() {
            if (horaInicio.value && this.value <= horaInicio.value) {
                this.value = '';
                showAlert('La hora de fin debe ser mayor a la hora de inicio', 'warning');
            }
        });
    }
}

// Validación del formulario
function initFormValidation() {
    const form = document.querySelector('.admin-form');
    
    if (form) {
        form.addEventListener('submit', function(e) {
            const titulo = document.querySelector('input[name="titulo"]')?.value;
            const descripcion = document.querySelector('textarea[name="descripcion"]')?.value;
            const fecha = document.querySelector('input[name="fechaEvento"]')?.value;
            const capacidad = document.querySelector('input[name="capacidad"]')?.value;
            
            if (!titulo || titulo.trim().length < 5) {
                e.preventDefault();
                showAlert('El título debe tener al menos 5 caracteres', 'error');
                return;
            }
            
            if (!descripcion || descripcion.trim().length < 20) {
                e.preventDefault();
                showAlert('La descripción debe tener al menos 20 caracteres', 'error');
                return;
            }
            
            if (!fecha) {
                e.preventDefault();
                showAlert('Selecciona una fecha para el evento', 'error');
                return;
            }
            
            if (!capacidad || parseInt(capacidad) <= 0) {
                e.preventDefault();
                showAlert('La capacidad debe ser mayor a 0', 'error');
                return;
            }
        });
    }
}

function showAlert(message, type) {
    const alertDiv = document.createElement('div');
    alertDiv.className = `alert alert-${type}`;
    alertDiv.innerHTML = `<i class="fas ${type === 'success' ? 'fa-check-circle' : type === 'warning' ? 'fa-exclamation-triangle' : 'fa-exclamation-circle'}"></i>${message}`;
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
    `;
    document.body.appendChild(alertDiv);
    setTimeout(() => alertDiv.remove(), 3000);
}