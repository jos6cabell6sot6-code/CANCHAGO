/**
 * SportReserve - Admin Eventos JavaScript
 */

document.addEventListener('DOMContentLoaded', function() {
    initEventFilters();
    initDeleteConfirmation();
    initStatusBadges();
});

// Filtros de eventos
function initEventFilters() {
    const estadoFilter = document.getElementById('estadoFilter');
    const searchInput = document.getElementById('searchEvento');
    const cards = document.querySelectorAll('.evento-admin-card');
    
    function filterEventos() {
        const estadoValue = estadoFilter?.value || 'todos';
        const searchTerm = searchInput?.value.toLowerCase() || '';
        
        cards.forEach(card => {
            const estado = card.querySelector('.evento-admin-status')?.textContent.toLowerCase();
            const title = card.querySelector('h3')?.textContent.toLowerCase() || '';
            let show = true;
            
            if (estadoValue !== 'todos' && estado !== estadoValue) show = false;
            if (searchTerm && !title.includes(searchTerm)) show = false;
            
            card.style.display = show ? 'block' : 'none';
            if (show) setTimeout(() => card.style.opacity = '1', 10);
            else card.style.opacity = '0';
        });
    }
    
    if (estadoFilter) estadoFilter.addEventListener('change', filterEventos);
    if (searchInput) searchInput.addEventListener('keyup', filterEventos);
}

// Confirmación de eliminación
function initDeleteConfirmation() {
    const deleteBtns = document.querySelectorAll('.btn-admin-delete');
    
    deleteBtns.forEach(btn => {
        btn.addEventListener('click', function(e) {
            const confirmDelete = confirm('¿Estás seguro de eliminar este evento? Esta acción no se puede deshacer.');
            if (!confirmDelete) {
                e.preventDefault();
            }
        });
    });
}

// Badges de estado
function initStatusBadges() {
    const statusSpans = document.querySelectorAll('.evento-admin-status');
    
    statusSpans.forEach(span => {
        const status = span.textContent.toLowerCase().replace(' ', '_');
        span.classList.add(status);
    });
}