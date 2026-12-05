"use strict";

const formatoCierre = new Intl.NumberFormat("es-PE", {minimumFractionDigits: 2, maximumFractionDigits: 2});
document.querySelectorAll("input[data-registrado]").forEach((campo) => {
    campo.addEventListener("input", () => {
        const celda = campo.closest("tr").querySelector("[data-diferencia]");
        if (!campo.value || !campo.validity.valid) {
            celda.textContent = "—";
            celda.classList.remove("cg-diferencia");
            return;
        }
        const centimos = Math.round(campo.valueAsNumber * 100) - Math.round(Number(campo.dataset.registrado) * 100);
        celda.textContent = formatoCierre.format(centimos / 100);
        celda.classList.toggle("cg-diferencia", centimos !== 0);
    });
});
