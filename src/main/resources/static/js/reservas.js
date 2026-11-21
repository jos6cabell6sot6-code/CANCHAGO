/**
 * SportReserve - Reservas JavaScript
 * Validación y cálculo de precios
 */

document.addEventListener('DOMContentLoaded', function() {
    initReservaForm();
    initDateTimeValidation();
    initPriceCalculator();
});

// Inicializar formulario de reserva
function initReservaForm() {
    const form = document.getElementById('reservaForm');
    if (form) {
        form.addEventListener('submit', function(e) {
            const canchaId = document.getElementById('canchaSelect')?.value;
            const fecha = document.getElementById('fechaReserva')?.value;
            const horaInicio = document.getElementById('horaInicio')?.value;
            const horaFin = document.getElementById('horaFin')?.value;
            
            if (!canchaId) {
                e.preventDefault();
                showAlert('Selecciona una cancha', 'error');
                return;
            }
            
            if (!fecha) {
                e.preventDefault();
                showAlert('Selecciona una fecha', 'error');
                return;
            }
            
            if (!horaInicio || !horaFin) {
                e.preventDefault();
                showAlert('Selecciona un horario', 'error');
                return;
            }
            
            if (horaInicio >= horaFin) {
                e.preventDefault();
                showAlert('La hora de fin debe ser mayor a la hora de inicio', 'error');
                return;
            }
        });
    }
}

// Validación de fecha y horario
function initDateTimeValidation() {
    const fechaInput = document.getElementById('fechaReserva');
    const horaInicio = document.getElementById('horaInicio');
    const horaFin = document.getElementById('horaFin');
    
    if (fechaInput) {
        // Deshabilitar fechas pasadas
        const hoy = new Date().toISOString().split('T')[0];
        fechaInput.min = hoy;
        
        // Deshabilitar domingos
        fechaInput.addEventListener('change', function() {
            const selectedDate = new Date(this.value);
            if (selectedDate.getDay() === 0) {
                showAlert('Los domingos las canchas están cerradas por mantenimiento', 'warning');
                this.value = '';
            }
        });
    }
    
    if (horaInicio && horaFin) {
        horaInicio.addEventListener('change', function() {
            if (horaFin.value && this.value >= horaFin.value) {
                horaFin.value = '';
                showAlert('La hora de fin debe ser mayor a la hora de inicio', 'warning');
            }
            updateResumen();
        });
        
        horaFin.addEventListener('change', function() {
            if (horaInicio.value && this.value <= horaInicio.value) {
                this.value = '';
                showAlert('La hora de fin debe ser mayor a la hora de inicio', 'warning');
            }
            updateResumen();
        });
    }
}

// Actualizar resumen de reserva
function updateResumen() {
    const canchaSelect = document.getElementById('canchaSelect');
    const fechaReserva = document.getElementById('fechaReserva');
    const horaInicio = document.getElementById('horaInicio');
    const horaFin = document.getElementById('horaFin');
    const resumenDiv = document.getElementById('resumenReserva');
    
    if (!resumenDiv) return;
    
    const canchaNombre = canchaSelect?.options[canchaSelect.selectedIndex]?.text.split(' - ')[0] || '-';
    const fecha = fechaReserva?.value ? formatDate(fechaReserva.value) : '-';
    const horario = (horaInicio?.value && horaFin?.value) ? `${horaInicio.value} - ${horaFin.value}` : '-';
    
    document.getElementById('resumenCancha').textContent = canchaNombre;
    document.getElementById('resumenFecha').textContent = fecha;
    document.getElementById('resumenHorario').textContent = horario;
    
    if (horaInicio?.value && horaFin?.value) {
        const horas = calcularHoras(horaInicio.value, horaFin.value);
        document.getElementById('resumenDuracion').textContent = `${horas} ${horas === 1 ? 'hora' : 'horas'}`;
        
        const precioTexto = canchaSelect?.options[canchaSelect.selectedIndex]?.text;
        const precioMatch = precioTexto?.match(/S\/(\d+)/);
        const precioHora = precioMatch ? parseFloat(precioMatch[1]) : 0;
        const total = precioHora * horas;
        document.getElementById('resumenTotal').textContent = `S/ ${total.toFixed(2)}`;
        
        resumenDiv.style.display = 'block';
    } else {
        resumenDiv.style.display = 'none';
    }
}

// Calculadora de precios en tiempo real
function initPriceCalculator() {
    const canchaSelect = document.getElementById('canchaSelect');
    const horaInicio = document.getElementById('horaInicio');
    const horaFin = document.getElementById('horaFin');
    
    if (canchaSelect) {
        canchaSelect.addEventListener('change', updateResumen);
    }
    if (horaInicio) horaInicio.addEventListener('change', updateResumen);
    if (horaFin) horaFin.addEventListener('change', updateResumen);
}

function calcularHoras(horaInicio, horaFin) {
    const [h1, m1] = horaInicio.split(':').map(Number);
    const [h2, m2] = horaFin.split(':').map(Number);
    let horas = h2 - h1;
    if (m2 < m1) horas -= 1;
    return horas;
}

function formatDate(dateString) {
    const [year, month, day] = dateString.split('-');
    return `${day}/${month}/${year}`;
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