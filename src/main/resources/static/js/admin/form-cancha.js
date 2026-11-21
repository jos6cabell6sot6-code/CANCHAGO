/**
 * SportReserve - Admin Form Cancha JavaScript
 */

document.addEventListener('DOMContentLoaded', function() {
    initImagePreview();
    initPriceFormat();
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
                    <img src="${url}" alt="Vista previa" onerror="this.src='/img/canchas/default.jpg'">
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

// Formato de precio
function initPriceFormat() {
    const priceInput = document.querySelector('input[name="precioHora"]');
    
    if (priceInput) {
        priceInput.addEventListener('input', function() {
            let value = this.value.replace(/[^0-9.]/g, '');
            const parts = value.split('.');
            if (parts.length > 2) value = parts[0] + '.' + parts.slice(1).join('');
            this.value = value;
        });
        
        priceInput.addEventListener('blur', function() {
            let value = parseFloat(this.value);
            if (!isNaN(value)) {
                this.value = value.toFixed(2);
            }
        });
    }
}

// Validación del formulario
function initFormValidation() {
    const form = document.querySelector('.admin-form');
    
    if (form) {
        form.addEventListener('submit', function(e) {
            const nombre = document.querySelector('input[name="nombre"]')?.value;
            const tipo = document.querySelector('select[name="tipo"]')?.value;
            const precio = document.querySelector('input[name="precioHora"]')?.value;
            const capacidad = document.querySelector('input[name="capacidad"]')?.value;
            
            if (!nombre || nombre.trim().length < 3) {
                e.preventDefault();
                showAlert('El nombre de la cancha es requerido (mínimo 3 caracteres)', 'error');
                return;
            }
            
            if (!tipo) {
                e.preventDefault();
                showAlert('Selecciona un tipo de deporte', 'error');
                return;
            }
            
            if (!precio || parseFloat(precio) <= 0) {
                e.preventDefault();
                showAlert('El precio por hora debe ser mayor a 0', 'error');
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