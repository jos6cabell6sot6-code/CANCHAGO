/**
 * SportReserve - Admin Canchas JavaScript
 */

document.addEventListener('DOMContentLoaded', function() {
    initCanchaSearch();
    initDeleteConfirmation();
    initStatusBadges();
});

// Búsqueda de canchas
function initCanchaSearch() {
    const searchInput = document.getElementById('searchCancha');
    
    if (searchInput) {
        searchInput.addEventListener('keyup', function() {
            const searchTerm = this.value.toLowerCase();
            const cards = document.querySelectorAll('.cancha-admin-card');
            
            cards.forEach(card => {
                const title = card.querySelector('h3')?.textContent.toLowerCase() || '';
                const tipo = card.querySelector('.cancha-admin-tipo')?.textContent.toLowerCase() || '';
                
                if (title.includes(searchTerm) || tipo.includes(searchTerm)) {
                    card.style.display = 'block';
                    setTimeout(() => card.style.opacity = '1', 10);
                } else {
                    card.style.opacity = '0';
                    setTimeout(() => card.style.display = 'none', 300);
                }
            });
        });
    }
}

// Confirmación de eliminación
function initDeleteConfirmation() {
    const deleteBtns = document.querySelectorAll('.btn-admin-delete');
    
    deleteBtns.forEach(btn => {
        btn.addEventListener('click', function(e) {
            const confirmDelete = confirm('¿Estás seguro de eliminar esta cancha? Esta acción no se puede deshacer.');
            if (!confirmDelete) {
                e.preventDefault();
            }
        });
    });
}

// Badges de estado
function initStatusBadges() {
    const statusSpans = document.querySelectorAll('.cancha-admin-status');
    
    statusSpans.forEach(span => {
        const status = span.textContent.toLowerCase();
        span.classList.add(status);
    });
}