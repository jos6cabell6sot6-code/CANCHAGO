/**
 * SportReserve - Galería JavaScript
 * Modal y filtros para imágenes
 */

document.addEventListener('DOMContentLoaded', function() {
    initGalleryFilters();
    initGalleryModal();
    initLightbox();
});

// Filtros de galería
function initGalleryFilters() {
    const filterBtns = document.querySelectorAll('.galeria-filtro');
    const items = document.querySelectorAll('.galeria-item');
    
    if (filterBtns.length && items.length) {
        filterBtns.forEach(btn => {
            btn.addEventListener('click', function() {
                filterBtns.forEach(b => b.classList.remove('active'));
                this.classList.add('active');
                
                const categoria = this.getAttribute('data-categoria');
                
                items.forEach(item => {
                    const itemCategoria = item.getAttribute('data-categoria');
                    if (categoria === 'todas' || itemCategoria === categoria) {
                        item.style.display = 'block';
                        setTimeout(() => item.style.opacity = '1', 10);
                    } else {
                        item.style.opacity = '0';
                        setTimeout(() => item.style.display = 'none', 300);
                    }
                });
            });
        });
    }
}

// Modal para imágenes
function initGalleryModal() {
    const modal = document.getElementById('imageModal');
    const modalImg = document.getElementById('modalImage');
    const modalCaption = document.getElementById('modalCaption');
    const closeBtn = document.querySelector('.modal-close');
    
    if (!modal) return;
    
    const images = document.querySelectorAll('.galeria-item');
    images.forEach(item => {
        item.addEventListener('click', function() {
            const img = this.querySelector('img');
            const title = this.querySelector('.galeria-overlay h3')?.textContent || '';
            const description = this.querySelector('.galeria-overlay p')?.textContent || '';
            
            if (modalImg) modalImg.src = img.src;
            if (modalCaption) modalCaption.textContent = `${title} - ${description}`;
            
            modal.style.display = 'flex';
            modal.classList.add('show');
            document.body.style.overflow = 'hidden';
        });
    });
    
    if (closeBtn) {
        closeBtn.addEventListener('click', closeModal);
    }
    
    modal.addEventListener('click', function(e) {
        if (e.target === modal) closeModal();
    });
    
    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape' && modal.style.display === 'flex') {
            closeModal();
        }
    });
}

function closeModal() {
    const modal = document.getElementById('imageModal');
    if (modal) {
        modal.style.display = 'none';
        modal.classList.remove('show');
        document.body.style.overflow = '';
    }
}

// Lightbox efectos
function initLightbox() {
    const items = document.querySelectorAll('.galeria-item');
    
    items.forEach(item => {
        item.addEventListener('mouseenter', function() {
            const overlay = this.querySelector('.galeria-overlay');
            if (overlay) {
                overlay.style.transform = 'translateY(0)';
            }
        });
        
        item.addEventListener('mouseleave', function() {
            const overlay = this.querySelector('.galeria-overlay');
            if (overlay) {
                overlay.style.transform = 'translateY(100%)';
            }
        });
    });
}