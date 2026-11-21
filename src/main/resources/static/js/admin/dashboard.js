/**
 * SportReserve - Admin Dashboard JavaScript
 * Gráficos y estadísticas
 */

document.addEventListener('DOMContentLoaded', function() {
    initCharts();
    initStatsAnimation();
    initRecentActivities();
});

// Inicializar gráficos
function initCharts() {
    // Verificar si Chart.js está disponible
    if (typeof Chart === 'undefined') {
        console.log('Chart.js no cargado');
        return;
    }
    
    // Gráfico de reservas por mes
    const reservasCtx = document.getElementById('reservasChart');
    if (reservasCtx) {
        new Chart(reservasCtx, {
            type: 'line',
            data: {
                labels: ['Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun', 'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'],
                datasets: [{
                    label: 'Reservas',
                    data: [45, 52, 68, 74, 82, 95, 110, 125, 118, 132, 145, 156],
                    borderColor: '#0ff',
                    backgroundColor: 'rgba(0, 255, 255, 0.1)',
                    borderWidth: 2,
                    fill: true,
                    tension: 0.4,
                    pointBackgroundColor: '#0ff',
                    pointBorderColor: '#fff',
                    pointRadius: 4,
                    pointHoverRadius: 6
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        labels: { color: '#fff' }
                    }
                },
                scales: {
                    y: {
                        grid: { color: 'rgba(255, 255, 255, 0.1)' },
                        ticks: { color: '#ccc' }
                    },
                    x: {
                        grid: { display: false },
                        ticks: { color: '#ccc' }
                    }
                }
            }
        });
    }
    
    // Gráfico de ingresos
    const ingresosCtx = document.getElementById('ingresosChart');
    if (ingresosCtx) {
        new Chart(ingresosCtx, {
            type: 'bar',
            data: {
                labels: ['Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun', 'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'],
                datasets: [{
                    label: 'Ingresos (S/)',
                    data: [5400, 6240, 8160, 8880, 9840, 11400, 13200, 15000, 14160, 15840, 17400, 18720],
                    backgroundColor: 'rgba(0, 255, 255, 0.5)',
                    borderColor: '#0ff',
                    borderWidth: 1,
                    borderRadius: 8
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        labels: { color: '#fff' }
                    }
                },
                scales: {
                    y: {
                        grid: { color: 'rgba(255, 255, 255, 0.1)' },
                        ticks: { color: '#ccc' }
                    },
                    x: {
                        grid: { display: false },
                        ticks: { color: '#ccc' }
                    }
                }
            }
        });
    }
}

// Animación de números en estadísticas
function initStatsAnimation() {
    const stats = document.querySelectorAll('.stat-info h3');
    
    stats.forEach(stat => {
        const target = parseInt(stat.textContent);
        if (!isNaN(target)) {
            let current = 0;
            const increment = target / 50;
            const updateNumber = () => {
                current += increment;
                if (current < target) {
                    stat.textContent = Math.floor(current);
                    requestAnimationFrame(updateNumber);
                } else {
                    stat.textContent = target;
                }
            };
            updateNumber();
        }
    });
}

// Actividades recientes - actualización periódica
function initRecentActivities() {
    // Simular actividades recientes cada 30 segundos
    setInterval(() => {
        const recentList = document.querySelector('.recent-list');
        if (recentList) {
            const newActivity = document.createElement('div');
            newActivity.className = 'recent-item';
            newActivity.innerHTML = `
                <div class="recent-info">
                    <span class="recent-title">Nueva reserva</span>
                    <span class="recent-date">Hace un momento</span>
                </div>
                <span class="recent-status pendiente">Pendiente</span>
            `;
            newActivity.style.opacity = '0';
            recentList.insertBefore(newActivity, recentList.firstChild);
            setTimeout(() => newActivity.style.opacity = '1', 10);
            
            // Mantener solo 5 elementos
            while (recentList.children.length > 5) {
                recentList.removeChild(recentList.lastChild);
            }
        }
    }, 30000);
}