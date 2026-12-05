document.querySelectorAll('[data-cg-nav] .cg-nav-menu a').forEach(link => {
    const ruta = path => path.replace(/\/$/, '') || '/';
    const actual = ruta(window.location.pathname);
    const destino = ruta(link.pathname);
    if (actual === destino) link.setAttribute('aria-current', 'page');
});
