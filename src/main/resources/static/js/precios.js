/**
 * SportReserve - Precios JavaScript
 * Tabla de precios y paquetes
 */

document.addEventListener('DOMContentLoaded', function() {
    initPriceHover();
    initPackageCards();
    initCalculator();
});

// Efectos hover en precios
function initPriceHover() {
    const rows = document.querySelectorAll('.precios-tabla tbody tr');
    
    rows.forEach(row => {
        row.addEventListener('mouseenter', function() {
            this.style.transition = 'all 0.3s ease';
            this.style.transform = 'scale(1.01)';
        });
        
        row.addEventListener('mouseleave', function() {
            this.style.transform = 'scale(1)';
        });
    });
}

// Efectos en tarjetas de paquetes
function initPackageCards() {
    const packages = document.querySelectorAll('.paquete-card');
    
    packages.forEach(pkg => {
        pkg.addEventListener('mouseenter', function() {
            this.style.transform = 'translateY(-10px)';
        });
        
        pkg.addEventListener('mouseleave', function() {
            if (!this.classList.contains('destacado')) {
                this.style.transform = 'translateY(0)';
            } else {
                this.style.transform = 'scale(1.02)';
            }
        });
    });
}

// Calculadora de precio por horas
function initCalculator() {
    const calculatorHtml = `
        <div class="price-calculator" style="margin-top: 2rem; padding: 1.5rem; background: rgba(0,0,0,0.3); border-radius: 25px;">
            <h3><i class="fas fa-calculator"></i> Calculadora de Precios</h3>
            <div class="calculator-form" style="display: flex; gap: 1rem; flex-wrap: wrap; margin-top: 1rem;">
                <select id="calcCancha" style="padding: 10px; border-radius: 30px; background: rgba(255,255,255,0.1); color: white; border: 1px solid rgba(0,255,255,0.3);">
                    <option value="120">Fútbol 7 - S/120/hora</option>
                    <option value="200">Fútbol 11 - S/200/hora</option>
                    <option value="90">Tenis - S/90/hora</option>
                    <option value="80">Básquet 3x3 - S/80/hora</option>
                    <option value="100">Vóley Playero - S/100/hora</option>
                </select>
                <input type="number" id="calcHoras" placeholder="Horas" min="1" max="4" value="1" style="padding: 10px; border-radius: 30px; background: rgba(255,255,255,0.1); color: white; border: 1px solid rgba(0,255,255,0.3); width: 100px;">
                <button id="calcBtn" style="background: linear-gradient(135deg,#0ff,#0a7); border: none; padding: 10px 25px; border-radius: 30px; color: #000; font-weight: 600; cursor: pointer;">Calcular</button>
                <div id="calcResultado" style="display: flex; align-items: center; color: #0ff; font-size: 1.2rem;"></div>
            </div>
        </div>
    `;
    
    const preciosSection = document.querySelector('.paquetes-section');
    if (preciosSection && !document.querySelector('.price-calculator')) {
        preciosSection.insertAdjacentHTML('afterend', calculatorHtml);
        
        const calcBtn = document.getElementById('calcBtn');
        if (calcBtn) {
            calcBtn.addEventListener('click', function() {
                const canchaSelect = document.getElementById('calcCancha');
                const horasInput = document.getElementById('calcHoras');
                const resultado = document.getElementById('calcResultado');
                
                const precioHora = parseFloat(canchaSelect.value);
                const horas = parseInt(horasInput.value);
                
                if (!isNaN(precioHora) && !isNaN(horas) && horas > 0 && horas <= 4) {
                    const total = precioHora * horas;
                    resultado.innerHTML = `<i class="fas fa-dollar-sign"></i> Total: S/${total.toFixed(2)}`;
                    resultado.style.animation = 'fadeInUp 0.3s ease';
                    setTimeout(() => resultado.style.animation = '', 300);
                } else {
                    resultado.innerHTML = '<i class="fas fa-exclamation-circle"></i> Máximo 4 horas';
                    resultado.style.color = '#ff4757';
                    setTimeout(() => {
                        resultado.innerHTML = '';
                        resultado.style.color = '#0ff';
                    }, 2000);
                }
            });
        }
    }
}
