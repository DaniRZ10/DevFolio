# Registro de pruebas — DevFolio

Pruebas manuales hechas sobre la instalación local descrita en [instalacion.md](instalacion.md), con los datos iniciales de `docs/sql/schema.sql`. Cada prueba indica los pasos, el resultado esperado, el resultado obtenido y la evidencia (capturas en `docs/img/`).

## 1. Entorno

| Elemento | Valor |
|---|---|
| Servidor | XAMPP 8.2.12 en Windows 11 (Apache 2.4.58, PHP 8.2.12, MariaDB 10.4.32) |
| URL | `http://localhost/DevFolio/` |
| Navegadores | Google Chrome, Microsoft Edge y Mozilla Firefox (versiones actuales) |
| Usuarios | `lucia@devfolio.test` y `carlos@devfolio.test`, contraseña `Prueba123` |

## 2. Flujos principales

| Nº | Prueba | Pasos | Resultado esperado | Resultado | Evidencia |
|---|---|---|---|---|---|
| F1 | Listado público | Abrir `index.php` sin sesión | Tarjetas con los 14 proyectos públicos, cada una con su portada; no aparecen los privados | Correcto | [captura](img/pruebas-listado.jpg) |
| F2 | Filtro por etiqueta | Pulsar la etiqueta **Java** | Solo los 3 proyectos públicos con Java («Tres en raya en Java», «Tres en raya por consola» y «Procesador de pedidos») y la pastilla Java activa | Correcto | [captura](img/pruebas-filtro-etiqueta.jpg) |
| F3 | Detalle de proyecto | Abrir un proyecto desde su tarjeta | Título, autor, fecha, etiquetas, descripción y enlace al repositorio | Correcto | [captura](img/pruebas-detalle.jpg) |
| F4 | Registro con datos no válidos | Nombre `J4`, email sin @ y contraseña corta → **Crear cuenta** | El JavaScript bloquea el envío y marca los tres campos con su mensaje | Correcto | [captura](img/pruebas-registro-errores.jpg) |
| F5 | Registro correcto | Nombre, email nuevo y contraseña válida → **Crear cuenta** | Se guarda el usuario (contraseña con `password_hash`) y redirige al login con «Cuenta creada correctamente» | Correcto | [captura](img/pruebas-registro-ok.jpg) |
| F6 | Login incorrecto | Email válido y contraseña errónea | «Email o contraseña incorrectos», sin decir cuál de los dos falla | Correcto | [captura](img/pruebas-login-error.jpg) |
| F7 | Login correcto | `lucia@devfolio.test` / `Prueba123` | Entra en **Mis proyectos** con sus 2 proyectos, uno de ellos privado | Correcto | [captura](img/pruebas-mis-proyectos.jpg) |
| F8 | Proyecto privado propio | Con la sesión de Lucía, abrir `proyecto.php?id=2` | Se ve el proyecto con la insignia **Privado** y el botón **Editar** | Correcto | [captura](img/pruebas-privado-propio.jpg) |
| F9 | Alta de proyecto (CREATE) | **Nuevo proyecto** → título, descripción, etiqueta PHP y portada PNG → **Guardar** | INSERT del proyecto y de sus etiquetas en una transacción; mensaje «Proyecto creado»; aparece en el listado con su portada | Correcto | [captura](img/pruebas-crear-xss.jpg) |
| F10 | Modificación (UPDATE) | **Editar** → cambiar título y visibilidad a privado → **Guardar** | UPDATE del proyecto; mensaje «Proyecto actualizado»; insignia **Privado** | Correcto | [captura](img/pruebas-editar.jpg) |
| F11 | Privado no visible para otro usuario | Cerrar sesión, entrar como Carlos y abrir el proyecto privado de Lucía | «Proyecto no disponible» (mismo mensaje que si no existiera) | Correcto | [captura](img/pruebas-privado-otro-usuario.jpg) |
| F12 | Privado no visible sin sesión | Sin sesión, abrir `proyecto.php?id=2` | «Proyecto no disponible» | Correcto | [captura](img/pruebas-privado-sin-sesion.jpg) |
| F13 | Eliminación (DELETE) | **Eliminar** → aceptar la confirmación | Pide confirmación con el título; DELETE por POST (se borran también sus etiquetas y su portada); mensaje «Proyecto eliminado» | Correcto | [captura](img/pruebas-eliminar.jpg) |
| F14 | Perfil | **Mi perfil** → cambiar la bio y subir un avatar → **Guardar cambios** | Mensaje «Perfil actualizado»; el avatar y la bio salen en el portfolio | Correcto | [captura](img/pruebas-perfil.jpg) · [portfolio](img/pruebas-perfil-portfolio.jpg) |
| F15 | Cerrar sesión | **Cerrar sesión** | Se destruye la sesión y vuelve al login con «Has cerrado sesión» | Correcto | — |
| F16 | Quitar la portada | Editar un proyecto con portada → marcar **Quitar la portada actual** → **Guardar** | La portada se pone a NULL; la tarjeta muestra un hueco con la misma proporción 16:9 y la rejilla no se descuadra | Correcto | [captura](img/pruebas-sin-portada.jpg) |
| F17 | Quitar el avatar | **Mi perfil** → marcar **Quitar el avatar** → **Guardar cambios** | Mensaje «Perfil actualizado»; el portfolio se muestra sin avatar. Si a la vez se sube una imagen nueva, se queda la nueva | Correcto | — |

## 3. Casos límite y seguridad

| Nº | Prueba | Pasos | Resultado esperado | Resultado | Evidencia |
|---|---|---|---|---|---|
| L1 | Página privada sin sesión | Abrir `mis-proyectos.php` sin haber iniciado sesión | Redirige a `login.php` con el aviso «Debes iniciar sesión para acceder a esta página» | Correcto | [captura](img/pruebas-sin-sesion.jpg) |
| L2 | Campos vacíos | Enviar el formulario de proyecto con el título vacío | El JavaScript lo impide; si se desactiva JavaScript, el servidor devuelve el error y no guarda nada | Correcto | — |
| L3 | `<script>` en un campo | Título `<script>alert('xss')</script> Proyecto de prueba` | Se guarda y se muestra como texto (`htmlspecialchars`); no se ejecuta ningún script | Correcto | [captura](img/pruebas-crear-xss.jpg) |
| L4 | Archivo que no es una imagen | Subir como portada un archivo de texto renombrado a `.png` | «Solo se permiten imágenes JPG, PNG, WEBP o GIF» (se comprueba el tipo real con `mime_content_type`); no se guarda el proyecto | Correcto | [captura](img/pruebas-imagen-no-valida.jpg) |
| L5 | Editar un proyecto ajeno | Con la sesión de Lucía, abrir `proyecto-form.php?id=3` (proyecto de Carlos) | Redirige a **Mis proyectos** con «El proyecto no existe o no es tuyo» | Correcto | [captura](img/pruebas-editar-ajeno.jpg) |
| L6 | Id inexistente o no numérico | `proyecto.php?id=999`, `proyecto.php?id=-1` y `portfolio.php?u=99` | Código 404 y mensaje «no disponible» / «no encontrado», sin errores de PHP | Correcto | — |
| L7 | Filtro con valor no válido | `index.php?etiqueta=abc` | `filter_input` lo descarta y se muestran todos los proyectos | Correcto | — |
| L8 | Más de 5 etiquetas | Marcar 6 casillas en el formulario | El JavaScript desmarca la sexta y avisa; el servidor también rechaza más de 5 | Correcto | Ver la [guía de uso](guia-uso.md) |
| L9 | Email repetido | Registrarse con `lucia@devfolio.test` | «Ya existe una cuenta con ese email» (comprobación previa y control del error 23000) | Correcto | — |
| L10 | URL con un esquema que no es web | Enviar `javascript://x%0Aalert(1)` como URL del repositorio saltándose la validación del navegador | «La URL del repositorio no es válida»: además de `FILTER_VALIDATE_URL`, el servidor exige que el esquema sea `http` o `https`; no se guarda nada | Correcto | [captura](img/pruebas-url-no-valida.jpg) |

## 4. JavaScript, depuración y cookie

| Nº | Prueba | Pasos | Resultado esperado | Resultado | Evidencia |
|---|---|---|---|---|---|
| J1 | Carga sin errores | F12 → **Consola** en inicio, registro, formulario y mis proyectos | Ningún error en rojo; `validacion.js`, `proyectos.js` y `tema.js` cargados con `defer` | Correcto | [captura](img/guia-devtools-consola.png) |
| J2 | Estado de los objetos | En la consola: `typeof GestorProyectos`, `gestorProyectos.etiquetasMarcadas` | `"function"` y un array con los `value` de las casillas marcadas | Correcto | [captura](img/guia-devtools-consola.png) |
| J3 | Contador de caracteres | Escribir en la descripción | Se actualiza en cada `input` y se pone en rojo cuando quedan menos de 100 | Correcto | [captura](img/guia-contador-descripcion.png) |
| J4 | Confirmación al eliminar | Pulsar **Eliminar** y luego **Cancelar** | `window.confirm` con el título del proyecto; al cancelar no se borra | Correcto | [captura](img/guia-confirmar-eliminar.png) |
| J5 | Cookie del tema | Pulsar **Modo oscuro** y recargar; F12 → **Aplicación** → **Cookies** | Se guarda `tema=oscuro` (1 año, `SameSite=Lax`) y al recargar la página ya sale en oscuro, sin parpadeo | Correcto | [captura](img/pruebas-tema-oscuro.jpg) |
| J6 | Logo interactivo | Pasar el ratón por el logo o llegar a él con el tabulador | Los corchetes se separan, la barra gira y el marco cambia al color primario, con transición de 0,2 s | Correcto | [captura](img/pruebas-logo-hover.png) (arriba normal, abajo con el ratón encima) |

## 5. Diseño responsive

Se ha comprobado con una página auxiliar local que carga la aplicación en marcos de 375 px (móvil) y 768 px (tableta), y en la ventana del navegador a ancho completo (escritorio). Esa página auxiliar no forma parte del proyecto.

| Nº | Vista | Resultado | Evidencia |
|---|---|---|---|
| R1 | Inicio a 375 y 768 px | Tarjetas en 1 y 2 columnas; las pastillas del filtro bajan de línea | [captura](img/pruebas-responsive-inicio.jpg) |
| R2 | Menú en móvil | Botón de menú; al pulsarlo se despliegan los enlaces y el botón de tema | [captura](img/pruebas-responsive-menu.jpg) |
| R3 | Mis proyectos a 375 y 768 px | En móvil se oculta la columna de fecha para que la tabla quepa | [captura](img/pruebas-responsive-mis-proyectos.jpg) |
| R4 | Formulario de proyecto | Campos a todo el ancho y contador debajo de la descripción | [captura](img/pruebas-responsive-formulario.jpg) |
| R5 | Cómo funciona | Texto, audio, animación e imágenes se adaptan al ancho | [captura](img/pruebas-responsive-como-funciona.jpg) |
| R6 | Escritorio | Menú completo y tarjetas en 3 columnas | [captura](img/pruebas-responsive-escritorio.jpg) |

## 6. Navegadores y multimedia

| Nº | Prueba | Chrome | Edge | Firefox | Móvil (390 px) | Evidencia |
|---|---|---|---|---|---|---|
| N1 | Inicio: listado de tarjetas con etiquetas | Correcto | Correcto | Correcto | Correcto (menú plegado en el botón) | [Chrome](img/pruebas-listado.jpg) · [Edge](img/pruebas-edge-inicio.jpg) · [Firefox](img/pruebas-firefox-inicio.jpg) · [Móvil](img/pruebas-movil-menu.jpg) |
| N2 | Vídeo con controles | Correcto (usa la fuente WebM) | Correcto | Correcto | Correcto | [Chrome](img/pruebas-video-chrome.jpg) · [Edge](img/pruebas-edge-video.jpg) · [Firefox](img/pruebas-firefox-video.jpg) · [Móvil](img/pruebas-movil-video.jpg) |
| N3 | Animación GIF e imágenes WebP | Correcto | — | — | Correcto | [Chrome](img/pruebas-responsive-como-funciona.jpg) · [Móvil](img/pruebas-movil-audio.jpg) |
| N4 | Audio con controles | Correcto (usa la fuente OGG) | — | — | Correcto | [Móvil](img/pruebas-movil-audio.jpg) |

En Edge y Firefox se comprobaron el inicio y la reproducción del vídeo (N1 y N2). La columna «Móvil» es la vista de 390 px de ancho (el de un móvil actual) cargada en Chrome con la página auxiliar del apartado 5.

## 7. Validación de las hojas de estilo

Las dos hojas compiladas se han validado con el [Servicio de Validación de CSS del W3C](https://jigsaw.w3.org/css-validator/) (perfil CSS nivel 3 + SVG):

| Hoja | Resultado | Evidencia |
|---|---|---|
| `css/estilos.css` | Sin errores. Una advertencia: `.form-check-input:checked` usa el mismo color de fondo y de borde, que es lo que se quiere (la casilla marcada se rellena entera con el color primario) | [captura](img/pruebas-validacion-css.jpg) |
| `css/oscuro.css` | Sin errores ni advertencias | [captura](img/pruebas-validacion-css-oscuro.jpg) |

## 8. Incidencias detectadas y corregidas

| Incidencia | Corrección |
|---|---|
| A 768 px el menú no cabía en una línea y los textos se partían | El menú se pliega en el botón por debajo de 992 px (`navbar-expand-lg`) |
| En móvil la tabla de **Mis proyectos** obligaba a desplazarse en horizontal | La columna de fecha se oculta por debajo de 576 px (`d-none d-sm-table-cell`) |
| Los bordes de los campos de formulario casi no se distinguían del fondo | Borde con el color secundario de la guía (contraste superior a 3:1) |
| Las etiquetas del detalle salían subrayadas como enlaces normales | Estilo propio `a.etiqueta` sin subrayado y con cambio de color al pasar el ratón o al recibir el foco |
| En modo oscuro el botón «Seleccionar archivo» seguía con fondo claro y su texto no se leía, y la flecha de los desplegables apenas se veía | El botón toma los colores del tema (`::file-selector-button`) y la flecha del desplegable usa el color secundario en `oscuro.scss` |
| El audio llegaba con un volumen bajo (−23 LUFS) y sin margen al empezar | Normalizado a −16 LUFS, con 0,3 s de silencio al inicio y fundidos de entrada y salida (ver el inventario multimedia) |
| La guía de uso indicaba el puerto 8080 | Se corrigió a `http://localhost/DevFolio/` |
