/**
 * proyectos.js - DevFolio
 * Comportamiento en cliente de las páginas de proyectos:
 * confirmación antes de eliminar, contador de caracteres y límite de etiquetas.
 */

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
        this.activarLimiteEtiquetas();
    }

    /**
     * Pide confirmación antes de enviar el formulario de eliminar un proyecto.
     * Si la persona cancela, se bloquea el envío y no se borra nada.
     */
    activarConfirmacionEliminar() {
        const formularios = document.querySelectorAll(".form-eliminar");

        for (const formulario of formularios) {
            formulario.addEventListener("submit", (evento) => {
                // El id del proyecto está en el campo oculto del formulario y sirve para encontrar su título
                const id = formulario.querySelector('input[name="id"]').value;
                const enlace = document.getElementById("titulo-proyecto-" + id);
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

        // Se crea el texto del contador y se añade al final del bloque del campo, justo debajo
        const contador = document.createElement("div");
        contador.className = "form-text text-end";
        document.getElementById("grupo-descripcion").appendChild(contador);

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

    /**
     * Guarda en un array los ids de las etiquetas marcadas y no deja marcar más del máximo.
     * El servidor también lo comprueba: esto solo avisa antes de enviar el formulario.
     */
    activarLimiteEtiquetas() {
        const casillas = document.querySelectorAll('input[name="etiquetas[]"]');

        // Estas casillas solo existen en el formulario de proyecto
        if (casillas.length === 0) {
            return;
        }

        // Aviso con el recuento, dentro del fieldset de las etiquetas
        const aviso = document.createElement("div");
        aviso.className = "form-text";
        document.getElementById("grupo-etiquetas").appendChild(aviso);

        const actualizarAviso = (extra) => {
            aviso.textContent = `Etiquetas marcadas: ${this.etiquetasMarcadas.length} de ${this.maxEtiquetas}`
                + (extra ? `. ${extra}` : "");
            aviso.classList.toggle("text-danger", Boolean(extra));
        };

        // Se rellena el array con las que ya vienen marcadas (al editar un proyecto)
        this.etiquetasMarcadas = [];
        for (const casilla of casillas) {
            if (casilla.checked) {
                this.etiquetasMarcadas.push(casilla.value);
            }
        }

        for (const casilla of casillas) {
            casilla.addEventListener("change", () => {
                if (casilla.checked) {
                    // Si ya hay el máximo, se desmarca la que se acaba de marcar
                    if (this.etiquetasMarcadas.length >= this.maxEtiquetas) {
                        casilla.checked = false;
                        actualizarAviso(`No puedes marcar más de ${this.maxEtiquetas} etiquetas.`);
                        return;
                    }
                    this.etiquetasMarcadas.push(casilla.value);
                } else {
                    // Se quita del array la etiqueta desmarcada
                    this.etiquetasMarcadas = this.etiquetasMarcadas.filter((id) => id !== casilla.value);
                }
                actualizarAviso("");
            });
        }

        actualizarAviso("");
    }
}

// Los scripts se cargan con defer, así que cuando se ejecuta, el HTML ya está analizado
const gestorProyectos = new GestorProyectos();
gestorProyectos.iniciar();