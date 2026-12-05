"use strict";

document.querySelectorAll(".cg-agenda-elegir").forEach((boton) => {
    boton.addEventListener("click", () => {
        const turno = boton.dataset;
        document.getElementById("r-fecha").value = turno.fecha;
        document.getElementById("r-cancha").value = turno.cancha;
        document.getElementById("r-inicio").value = turno.inicio.slice(0, 5);
        document.getElementById("r-fin").value = turno.fin.slice(0, 5);
        const seleccion = document.getElementById("r-seleccion");
        seleccion.hidden = false;
        seleccion.textContent = "Turno seleccionado: " + turno.nombre + " · " + turno.inicio.slice(0, 5) + "–" + turno.fin.slice(0, 5);
        document.getElementById("reserva-presencial").scrollIntoView({block: "start"});
        document.getElementById("r-nombre").focus();
    });
});

["r-fecha", "r-cancha", "r-inicio", "r-fin"].forEach((id) => {
    document.getElementById(id).addEventListener("change", () => {
        document.getElementById("r-seleccion").hidden = true;
    });
});
