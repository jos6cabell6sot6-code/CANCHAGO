/**
 * SportReserve - Canchas JavaScript
 * Filtros y búsqueda de canchas
 */

document.addEventListener('DOMContentLoaded', function() {
    initFilters();
    initSearch();
    initCardAnimations();
});

// Filtros por tipo
function initFilters() {
    const filterBtns = document.querySelectorAll('.filtro-btn');
    const canchas = document.querySelectorAll('.cancha-card-3d');
    
    if (filterBtns.length && canchas.length) {
        filterBtns.forEach(btn => {
            btn.addEventListener('click', function() {
                // Actualizar botón activo
                filterBtns.forEach(b => b.classList.remove('active'));
                this.classList.add('active');
                
                const tipo = this.getAttribute('data-tipo');
                
                canchas.forEach(cancha => {
                    if (tipo === 'todos') {
                        cancha.style.display = 'block';
                        setTimeout(() => cancha.style.opacity = '1', 10);
                    } else {
                        const canchaTipo = cancha.getAttribute('data-tipo');
                        if (canchaTipo === tipo) {
                            cancha.style.display = 'block';
                            setTimeout(() => cancha.style.opacity = '1', 10);
                        } else {
                            cancha.style.opacity = '0';
                            setTimeout(() => cancha.style.display = 'none', 300);
                        }
                    }
                });
            });
        });
    }
}

// Búsqueda por nombre
function initSearch() {
    const searchInput = document.getElementById('searchInput');
    const canchas = document.querySelectorAll('.cancha-card-3d');
    
    if (searchInput) {
        searchInput.addEventListener('keyup', function() {
            const searchTerm = this.value.toLowerCase().trim();
            
            canchas.forEach(cancha => {
                const nombre = cancha.getAttribute('data-nombre') || 
                              cancha.querySelector('h3')?.textContent.toLowerCase() || '';
                
                if (searchTerm === '' || nombre.includes(searchTerm)) {
                    cancha.style.display = 'block';
                    setTimeout(() => cancha.style.opacity = '1', 10);
                } else {
                    cancha.style.opacity = '0';
                    setTimeout(() => cancha.style.display = 'none', 300);
                }
            });
        });
    }
}

// Animaciones de tarjetas
function initCardAnimations() {
    const cards = document.querySelectorAll('.cancha-card-3d');
    
    cards.forEach(card => {
        card.addEventListener('mouseenter', function() {
            this.style.transition = 'transform 0.4s, box-shadow 0.4s';
        });
    });
}

// Función para obtener el estado de la cancha
function getEstadoBadge(estado) {
    const estados = {
        'DISPONIBLE': { class: 'estado-disponible', text: 'Disponible' },
        'MANTENIMIENTO': { class: 'estado-mantenimiento', text: 'Mantenimiento' },
        'RESERVADO': { class: 'estado-reservado', text: 'Reservado' }
    };
    return estados[estado] || estados['DISPONIBLE'];
}