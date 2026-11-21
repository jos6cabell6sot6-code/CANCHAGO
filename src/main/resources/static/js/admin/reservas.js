/**
 * SportReserve - Admin Reservas JavaScript
 */

document.addEventListener('DOMContentLoaded', function() {
    initReservaFilters();
    initStatusChangeConfirmation();
    initExportFunction();
});

// Filtros de reservas
function initReservaFilters() {
    const fechaFilter = document.getElementById('fechaFilter');
    const estadoFilter = document.getElementById('estadoFilter');
    const rows = document.querySelectorAll('.reservas-table tbody tr');
    
    function filterReservas() {
        const fechaValue = fechaFilter?.value || '';
        const estadoValue = estadoFilter?.value || 'todos';
        
        rows.forEach(row => {
            const fechaReserva = row.querySelector('.reserva-fecha')?.textContent;
            const estadoReserva = row.querySelector('.badge-estado-reserva')?.textContent;
            let show = true;
            
            if (fechaValue && fechaReserva !== fechaValue) show = false;
            if (estadoValue !== 'todos' && estadoReserva !== estadoValue) show = false;
            
            row.style.display = show ? '' : 'none';
        });
    }
    
    if (fechaFilter) fechaFilter.addEventListener('change', filterReservas);
    if (estadoFilter) estadoFilter.addEventListener('change', filterReservas);
}

// Confirmación de cambio de estado
function initStatusChangeConfirmation() {
    const statusSelects = document.querySelectorAll('.reserva-actions select');
    
    statusSelects.forEach(select => {
        select.addEventListener('change', function(e) {
            const oldValue = this.getAttribute('data-old-value') || this.options[0].value;
            const newValue = this.value;
            
            if (oldValue !== newValue) {
                const confirmChange = confirm(`¿Cambiar estado de "${oldValue}" a "${newValue}"?`);
                if (!confirmChange) {
                    this.value = oldValue;
                    e.preventDefault();
                } else {
                    this.setAttribute('data-old-value', newValue);
                }
            }
        });
        
        select.setAttribute('data-old-value', select.value);
    });
}

// Exportar a Excel/CSV
function initExportFunction() {
    const exportBtn = document.getElementById('exportBtn');
    
    if (exportBtn) {
        exportBtn.addEventListener('click', function() {
            const rows = document.querySelectorAll('.reservas-table tbody tr');
            let csvContent = 'ID,Cliente,Cancha,Fecha,Horario,Monto,Estado\n';
            
            rows.forEach(row => {
                if (row.style.display !== 'none') {
                    const cells = row.querySelectorAll('td');
                    const rowData = Array.from(cells).slice(0, 7).map(cell => {
                        return `"${cell.textContent.trim()}"`;
                    }).join(',');
                    csvContent += rowData + '\n';
                }
            });
            
            const blob = new Blob([csvContent], { type: 'text/csv;charset=utf-8;' });
            const link = document.createElement('a');
            const url = URL.createObjectURL(blob);
            link.href = url;
            link.setAttribute('download', `reservas_${new Date().toISOString().split('T')[0]}.csv`);
            document.body.appendChild(link);
            link.click();
            document.body.removeChild(link);
            URL.revokeObjectURL(url);
            
            showAlert('Exportación completada', 'success');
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