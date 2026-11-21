/**
 * SportReserve - Acceso Denegado JavaScript
 */

document.addEventListener('DOMContentLoaded', function() {
    initRedirectCountdown();
    initGlitchEffect();
});

// Contador de redirección
function initRedirectCountdown() {
    const countdownElement = document.createElement('div');
    countdownElement.className = 'redirect-countdown';
    countdownElement.style.cssText = `
        margin-top: 1.5rem;
        font-size: 0.9rem;
        color: #aaa;
    `;
    
    const errorCard = document.querySelector('.error-card');
    if (errorCard) {
        errorCard.appendChild(countdownElement);
        
        let seconds = 5;
        countdownElement.innerHTML = `Redirigiendo a la página principal en ${seconds} segundos...`;
        
        const interval = setInterval(() => {
            seconds--;
            if (seconds > 0) {
                countdownElement.innerHTML = `Redirigiendo a la página principal en ${seconds} segundos...`;
            } else {
                clearInterval(interval);
                window.location.href = '/';
            }
        }, 1000);
    }
}

// Efecto glitch para el código de error
function initGlitchEffect() {
    const errorCode = document.querySelector('.error-code');
    if (errorCode) {
        const originalText = errorCode.textContent;
        const glitchChars = ['4', '0', '3', '3', '7', '8', '9', '2', '1', '5', '6'];
        
        setInterval(() => {
            if (Math.random() > 0.7) {
                const randomIndex = Math.floor(Math.random() * glitchChars.length);
                errorCode.style.opacity = '0.5';
                errorCode.textContent = glitchChars[randomIndex];
                
                setTimeout(() => {
                    errorCode.style.opacity = '1';
                    errorCode.textContent = originalText;
                }, 100);
            }
        }, 2000);
    }
}