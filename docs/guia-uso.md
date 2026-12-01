# Guía de uso — DevFolio

Esta guía describe el funcionamiento principal de **DevFolio** desde el punto de vista de la persona usuaria, incluyendo los flujos de autenticación, la gestión de proyectos y las comprobaciones realizadas en el navegador mediante JavaScript y las herramientas de desarrollo (DevTools).

---

## 1. Acceso a la aplicación y gestión de cuentas

La aplicación está pensada para ejecutarse en entorno local mediante Apache y MariaDB/MySQL (XAMPP), accediendo a través de:

```text
http://localhost/DevFolio/
```

### 1.1. Registro e inicio de sesión
* **Registro (`registro.php`):** Permite crear una nueva cuenta introduciendo nombre, correo electrónico y contraseña. Los datos se validan tanto en el navegador como en el servidor, y la contraseña se almacena cifrada mediante `password_hash()`.
* **Inicio de sesión (`login.php`):** Permite autenticarse con un correo y contraseña registrados. Para pruebas con los datos iniciales de `docs/sql/schema.sql`, se pueden utilizar cuentas ficticias como:
  * **Correo:** `lucia@devfolio.test`
  * **Contraseña:** `Prueba123`
* **Cierre de sesión (`logout.php`):** Destruye la sesión activa y redirige a la vista pública o de acceso.
* **Protección de rutas privadas:** Las páginas de gestión interna (como `mis-proyectos.php` o `proyecto-form.php`) comprueban la sesión mediante `requerirSesion()`. Si no hay sesión iniciada, redirigen automáticamente al formulario de inicio de sesión.

---

## 2. Gestión de proyectos propios

Una vez iniciada la sesión, cada usuario dispone de un panel privado para administrar los proyectos de su portfolio:

* **Listado de proyectos (`mis-proyectos.php`):** Muestra todos los proyectos del usuario autenticado (tanto públicos como privados), con acceso directo para ver su detalle, editarlos o eliminarlos.
* **Creación y edición (`proyecto-form.php`):** Permite dar de alta un nuevo proyecto o modificar uno existente indicando:
  * **Título** (obligatorio, máximo 150 caracteres).
  * **Descripción** (obligatoria, máximo 2000 caracteres).
  * **URL del repositorio** (opcional).
  * **Visibilidad** (`publico` visible en el portfolio público, o `privado` visible solo para su autor).
  * **Etiquetas** (selección múltiple de hasta un máximo de 5 etiquetas del catálogo).
  * **Imagen de portada** (opcional, formatos JPG, PNG, WEBP o GIF con límite de 2 MB). Al editar, la casilla **Quitar la portada actual** la elimina; si no hay portada, la tarjeta muestra un hueco del mismo tamaño.
* **Eliminación (`proyecto-eliminar.php`):** Permite borrar un proyecto propio mediante envío `POST` tras confirmar la acción.

---

## 3. Interactividad y validación en el cliente (JavaScript)

La interfaz incorpora mejoras de usabilidad y validación en cliente manteniendo siempre la validación definitiva en el servidor.

### 3.1. Validación de formularios (`Validador`)
En `js/validacion.js`, la clase `Validador` intercepta el evento `submit` mediante `controlarSubmit()` y valida los campos antes de enviar el formulario utilizando expresiones regulares y reglas de longitud o obligatoriedad. Si algún campo no cumple las condiciones, bloquea el envío (`preventDefault()`) y muestra mensajes claros junto al formulario.

![Validación de formulario en cliente](img/guia-validacion-formulario.png)

### 3.2. Confirmación antes de eliminar un proyecto (`GestorProyectos`)
En `mis-proyectos.php`, el método `activarConfirmacionEliminar()` de `js/proyectos.js` intercepta el envío de los formularios de borrado (`.form-eliminar`) y lanza un cuadro de diálogo `window.confirm()` indicando el título del proyecto que se va a eliminar. Si el usuario pulsa **Cancelar**, se detiene el envío y el registro permanece intacto.

![Cuadro de confirmación antes de eliminar un proyecto](img/guia-confirmar-eliminar.png)

### 3.3. Contador de caracteres en la descripción
En `proyecto-form.php`, el método `activarContador()` genera dinámicamente un indicador debajo del campo `#descripcion` leyendo el atributo `maxlength` del HTML (`2000`). Se actualiza en cada evento `input` (tanto al escribir como al pegar o borrar) y cambia su estilo a color de aviso (`text-danger`) cuando quedan menos de 100 caracteres disponibles.

![Contador de caracteres en el campo de descripción](img/guia-contador-descripcion.png)

### 3.4. Límite y control de etiquetas seleccionadas
El método `activarLimiteEtiquetas()` mantiene sincronizado un array (`this.etiquetasMarcadas`) con los identificadores de las casillas `etiquetas[]` activas. Al editar un proyecto carga las etiquetas ya guardadas, y al interactuar con las casillas impide superar el máximo de **5 etiquetas**, desmarcando automáticamente cualquier selección adicional y mostrando un mensaje informativo.

![Control del límite máximo de 5 etiquetas](img/guia-limite-etiquetas.png)

---

## 4. Evidencias de depuración en DevTools

Durante el desarrollo y las pruebas funcionales se han utilizado las herramientas de desarrollo del navegador (**DevTools**, tecla `F12`) para verificar el correcto funcionamiento de los scripts:

1. **Verificación de carga y ausencia de errores:** Se comprobó en la pestaña **Consola** que `js/validacion.js` y `js/proyectos.js` se cargan con atributo `defer` sin generar errores en rojo al interactuar con los formularios.
2. **Inspección de clases y estado interno:** Desde la consola se verificó la disponibilidad de la clase (`typeof GestorProyectos === "function"`) y el estado en tiempo real de la instancia (`gestorProyectos.etiquetasMarcadas`), confirmando que el array refleja exactamente los `value` de las etiquetas marcadas en el DOM.

![Comprobación en la consola de DevTools](img/guia-devtools-consola.png)
---

## 5. Consulta pública de proyectos y portfolios

Estas páginas no necesitan sesión. Muestran solo los proyectos **públicos**; si hay una sesión iniciada, también los privados de esa persona, marcados con la insignia **Privado**.

* **Inicio (`index.php`):** listado de proyectos en tarjetas con título, autor, descripción y etiquetas. Encima están las etiquetas como pastillas: al pulsar una (`index.php?etiqueta=…`) solo quedan los proyectos que la tienen y se indica cuántos hay. **Todas** quita el filtro.
* **Detalle (`proyecto.php?id=…`):** título, autor, fecha, etiquetas (cada una lleva al listado filtrado por ella), descripción, portada si la tiene, enlace al repositorio y enlace a más proyectos del autor. A quien lo subió le aparece también el botón **Editar**. Si el proyecto no existe o es privado de otra persona, se muestra «Proyecto no disponible».
* **Portfolios (`portfolios.php`):** lista de estudiantes con su bio y el número de proyectos públicos de cada uno.
* **Portfolio (`portfolio.php?u=…`):** avatar, nombre, bio y proyectos de un estudiante. Es la página que se comparte con el profesorado o con las empresas.

![Listado filtrado por la etiqueta Java](img/pruebas-filtro-etiqueta.jpg)

![Detalle de un proyecto](img/pruebas-detalle.jpg)

---

## 6. Perfil, tema y página «Cómo funciona»

* **Mi perfil (`perfil.php`):** permite cambiar el nombre, la bio (hasta 500 caracteres) y el avatar (JPG, PNG, WEBP o GIF de hasta 2 MB), que también se puede quitar con la casilla **Quitar el avatar**. Los cambios se ven al momento en el portfolio. El formulario se valida con el mismo `Validador` que el resto.
* **Tema claro u oscuro:** el botón **Modo oscuro** / **Modo claro** de la cabecera cambia el tema y lo recuerda en la cookie `tema` durante un año, también al volver otro día.
* **Cómo funciona (`acerca.php`):** explica el uso de la aplicación con una guía en seis pasos, una animación, un vídeo tutorial y su versión narrada en audio. Al final están los **créditos multimedia** (`acerca.php#creditos`), enlazados también desde el pie de todas las páginas.

![Portfolio con avatar y bio](img/pruebas-perfil-portfolio.jpg)

![Tema oscuro](img/pruebas-tema-oscuro.jpg)
