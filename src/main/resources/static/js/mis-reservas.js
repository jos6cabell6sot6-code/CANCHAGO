/**
 * SportReserve - Mis Reservas JavaScript
 */

document.addEventListener('DOMContentLoaded', function() {
    initCancelConfirmation();
    initStatusFilter();
    initAutoRefresh();
});

// Confirmación de cancelación
function initCancelConfirmation() {
    const cancelButtons = document.querySelectorAll('.btn-cancelar');
    
    cancelButtons.forEach(btn => {
        btn.addEventListener('click', function(e) {
            const confirmCancel = confirm('¿Estás seguro de que deseas cancelar esta reserva? Esta acción no se puede deshacer.');
            if (!confirmCancel) {
                e.preventDefault();
            }
        });
    });
}

// Filtro por estado
function initStatusFilter() {
    const filterSelect = document.getElementById('filtroEstado');
    const reservas = document.querySelectorAll('.reserva-item');
    
    if (filterSelect && reservas.length) {
        filterSelect.addEventListener('change', function() {
            const estado = this.value;
            
            reservas.forEach(reserva => {
                const reservaEstado = reserva.querySelector('.reserva-status span')?.textContent;
                
                if (estado === 'todas' || reservaEstado === estado) {
                    reserva.style.display = 'flex';
                    setTimeout(() => reserva.style.opacity = '1', 10);
                } else {
                    reserva.style.opacity = '0';
                    setTimeout(() => reserva.style.display = 'none', 300);
                }
            });
        });
    }
}

// Auto-refresh de estado de pagos
function initAutoRefresh() {
    const reservasPendientes = document.querySelectorAll('.reserva-status.PENDIENTE');
    
    if (reservasPendientes.length > 0) {
        // Refrescar cada 30 segundos
        setInterval(() => {
            location.reload();
        }, 30000);
    }
}

// Función para obtener badge de estado
function getEstadoBadge(estado) {
    const estados = {
        'PENDIENTE': { class: 'estado-pendiente', text: 'Pendiente' },
        'CONFIRMADA': { class: 'estado-confirmada', text: 'Confirmada' },
        'PAGADA': { class: 'estado-pagada', text: 'Pagada' },
        'CANCELADA': { class: 'estado-cancelada', text: 'Cancelada' },
        'COMPLETADA': { class: 'estado-completada', text: 'Completada' }
    };
    return estados[estado] || estados['PENDIENTE'];
}