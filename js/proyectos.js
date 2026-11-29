/**
 * proyectos.js - DevFolio
 * Comportamiento en cliente de las páginas de proyectos:
 * confirmación antes de eliminar, contador de caracteres y límite de etiquetas.
 */

"use strict";

class GestorProyectos {
    constructor() {
        // Máximo de etiquetas por proyecto (el mismo límite que comprueba el servidor)
        this.maxEtiquetas = 5;

        // Ids de las etiquetas marcadas en este momento
        this.etiquetasMarcadas = [];
    }

    /** Activa cada funcionalidad. Las que no encuentran su elemento en la página no hacen nada. */
    iniciar() {
        this.activarConfirmacionEliminar();
        this.activarContador();
    }

    /**
     * Pide confirmación antes de enviar el formulario de eliminar un proyecto.
     * Si la persona cancela, se bloquea el envío y no se borra nada.
     */
    activarConfirmacionEliminar() {
        const formularios = document.querySelectorAll(".form-eliminar");

        for (const formulario of formularios) {
            formulario.addEventListener("submit", (evento) => {
                // El título está en el enlace de la primera celda de la fila
                const fila = formulario.closest("tr");
                const enlace = fila ? fila.querySelector("td a") : null;
                const titulo = enlace ? enlace.textContent : "este proyecto";

                if (!window.confirm(`¿Seguro que quieres eliminar "${titulo}"? Esta acción no se puede deshacer.`)) {
                    evento.preventDefault();
                }
            });
        }
    }
    /**
     * Muestra bajo la descripción cuántos caracteres lleva escritos del máximo permitido.
     */
    activarContador() {
        const campo = document.getElementById("descripcion");

        // Este campo solo existe en la página del formulario de proyecto
        if (!campo) {
            return;
        }

        // Se crea el texto del contador y se inserta justo debajo del campo
        const contador = document.createElement("div");
        contador.className = "form-text text-end";
        campo.insertAdjacentElement("afterend", contador);

        // El máximo se lee del atributo maxlength del propio HTML
        const maximo = campo.maxLength;

        const actualizar = () => {
            const escritos = campo.value.length;
            contador.textContent = `${escritos} / ${maximo} caracteres`;
            // Aviso visual cuando quedan menos de 100 caracteres
            contador.classList.toggle("text-danger", maximo - escritos < 100);
        };

        campo.addEventListener("input", actualizar);

        // Valor inicial: al editar un proyecto, el campo ya trae texto
        actualizar();
    }
}

// Los scripts se cargan con defer, así que cuando se ejecuta, el HTML ya está analizado
new GestorProyectos().iniciar();