# Memoria técnica — DevFolio

DevFolio es una aplicación web de portfolios del alumnado. Cada estudiante tiene un perfil y publica sus proyectos con etiquetas e imágenes; cada proyecto puede ser público o privado, y un proyecto privado solo lo ve quien lo ha subido.

## 1. Arquitectura

Se usa una **arquitectura web tradicional cliente-servidor en tres capas**:

| Capa | Tecnología | Qué hace en DevFolio |
|---|---|---|
| Cliente | Navegador: HTML, CSS (Bootstrap + estilos propios) y JavaScript | Muestra las páginas, valida los formularios antes de enviarlos, pide confirmación al eliminar y guarda el tema elegido en una cookie |
| Servidor | Apache + PHP 8.2 | Recibe las peticiones GET y POST, comprueba la sesión, valida los datos y genera el HTML de cada página |
| Datos | MariaDB 10.4 (acceso con PDO) | Guarda usuarios, proyectos, etiquetas y la relación entre proyectos y etiquetas |

No hay API REST, ni respuestas JSON, ni `fetch()`: toda la comunicación se hace con **enlaces y formularios convencionales**, y cada acción del usuario carga una página nueva generada por PHP.

### 1.1. Ejecución en el cliente y en el servidor

- **En el servidor** se ejecuta el código PHP. El navegador nunca lo ve: solo recibe el HTML que PHP genera. Aquí está todo lo que debe ser seguro: consultas a la base de datos, sesión, comprobar quién es el dueño de un proyecto, guardar las contraseñas con `password_hash()` y la validación definitiva de los formularios.
- **En el cliente** se ejecutan HTML, CSS y JavaScript dentro del navegador. El navegador interpreta el HTML (estructura), aplica el CSS (presentación) y ejecuta el JavaScript (comportamiento) sobre el documento ya cargado. JavaScript solo mejora la experiencia: avisa de errores antes de enviar un formulario o pide confirmación al borrar, pero el usuario puede desactivarlo, así que nunca se confía solo en él.

### 1.2. Papel de cada tecnología

- **HTML**: estructura de las páginas (cabecera, menú, tarjetas, formularios). Lo genera PHP en cada petición.
- **CSS**: hoja externa `css/estilos.css` compilada desde SCSS (`scss/`), Bootstrap 5.3.3 por CDN para la maquetación responsive y la hoja alternativa `css/oscuro.css` para el tema oscuro.
- **JavaScript**: lenguaje interpretado por el navegador y orientado a eventos. Se usa para la validación de formularios con expresiones regulares (`js/validacion.js`), la confirmación al eliminar, el contador de caracteres y el límite de etiquetas (`js/proyectos.js`) y el cambio de tema con cookie (`js/tema.js`).
- **PHP**: lenguaje de servidor embebido en HTML. Cada página `.php` mezcla bloques de código PHP con marcado HTML; las partes comunes (cabecera y pie) se reutilizan con `require`.

### 1.3. Recorrido de una petición

Ejemplo: abrir `http://localhost/DevFolio/proyecto.php?id=1`.

1. El **navegador** envía una petición HTTP GET a Apache con la cookie de sesión (si hay).
2. **Apache** ve que el archivo es `.php` y se lo pasa al **intérprete de PHP** (módulo de PHP integrado en Apache en XAMPP).
3. **PHP** ejecuta `proyecto.php`: arranca la sesión (`includes/sesion.php`), valida el parámetro con `filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT)` y abre la conexión **PDO** (`includes/conexion.php`).
4. PHP lanza una **consulta preparada** a **MariaDB** y recibe los datos del proyecto y sus etiquetas.
5. PHP decide qué mostrar (si el proyecto es privado y no es del usuario de la sesión, muestra «Proyecto no disponible») y **genera el HTML**, escapando los datos con `htmlspecialchars()`.
6. Apache devuelve ese HTML al navegador, que lo pinta, descarga el CSS y el JavaScript y ejecuta los scripts.

Con un formulario (por ejemplo, guardar un proyecto) el recorrido es el mismo con una petición POST; al terminar, PHP responde con una **redirección** (`header('Location: …')` + `exit`) para que al recargar la página no se vuelva a enviar el formulario.

### 1.4. Por qué páginas generadas en el servidor y no una solución solo de cliente

- Los datos tienen que estar **compartidos y guardados**: los portfolios de todos los usuarios están en una base de datos común, cosa que una página que solo se ejecuta en el navegador no puede hacer.
- La **seguridad** tiene que estar en el servidor: el control de quién ve los proyectos privados, las contraseñas y las consultas no pueden depender de código que el usuario puede ver y modificar.
- Las páginas se generan **dinámicamente**: un mismo `portfolio.php` sirve para todos los usuarios, cambiando solo el parámetro `?u=`.

## 2. Integración de JavaScript con HTML

- El JavaScript está en **archivos externos** dentro de `js/`, separado del HTML. No hay código JavaScript dentro de atributos como `onclick`.
- Los scripts se cargan en el `<head>` desde `includes/cabecera.php` con el atributo **`defer`**: se descargan sin bloquear la página y se ejecutan cuando el HTML ya está analizado, así que pueden buscar los formularios con `getElementById`.
- Cada página indica qué scripts necesita en el array `$scripts` antes de incluir la cabecera (por ejemplo `proyecto-form.php` carga `validacion.js` y `proyectos.js`). `tema.js` se carga en todas.
- Los scripts se enganchan a los elementos por su `id` y con `addEventListener` (`submit`, `input`, `change`, `click`). Si una página no tiene ese elemento, el script no hace nada.

Se elige así porque mantiene separadas estructura y comportamiento, permite reutilizar el mismo archivo en varias páginas y la aplicación sigue funcionando aunque JavaScript esté desactivado (la validación del servidor se mantiene siempre).

## 3. Organización del código JavaScript

- **Objetos propios con propiedades y métodos** (clases): `Validador` (reglas de longitud, expresiones regulares y mensajes; controla el `submit` de los formularios de registro, proyecto y perfil), `GestorProyectos` (confirmación al eliminar con `window.confirm`, contador de caracteres y límite de 5 etiquetas guardado en un array) y `Tema`.
- **Patrón Singleton** en `Tema` (`js/tema.js`): la clase guarda su única instancia en una propiedad estática y se obtiene siempre con `Tema.getInstance()`. Así toda la página consulta y cambia el mismo estado del tema. La preferencia (no sensible) se guarda en la cookie `tema` durante un año; PHP la lee en la cabecera para cargar ya el tema correcto y evitar el parpadeo.
- En las cookies no se guarda ningún dato sensible: la sesión la gestiona PHP con su propia cookie `httponly`.

## 4. Acceso a datos con PDO

- La conexión se crea una sola vez en `includes/conexion.php` con **PDO**, con los datos de `config/config.php` (que no se sube al repositorio). Se eligió PDO porque es la forma de acceso vista en clase, admite **consultas preparadas** y lanza **excepciones** (`PDO::ERRMODE_EXCEPTION`) que se capturan con `try/catch`.
- **Todas las consultas con datos del usuario son preparadas** (`prepare` + `execute` con parámetros), así que no se puede inyectar SQL.
- Los resultados se recogen como arrays asociativos (`fetch`, `fetchAll`) y se organizan en arrays para generar las vistas; por ejemplo, `etiquetasPorProyecto()` agrupa las etiquetas por proyecto para pintar las tarjetas sin una consulta por proyecto.
- El CRUD de proyectos guarda el proyecto y sus etiquetas dentro de una **transacción** (`beginTransaction` / `commit` / `rollBack`) y solo modifica o elimina proyectos propios (`WHERE id = :id AND usuario_id = :usuario_id`).

## 5. Seguridad básica

- Validación de los datos en el **servidor** (siempre) y en el **cliente** (JavaScript con expresiones regulares y control del `submit`).
- Salida escapada con `htmlspecialchars()` en todo lo que viene del usuario.
- Contraseñas guardadas con `password_hash()` y comprobadas con `password_verify()`; `session_regenerate_id(true)` al iniciar sesión.
- Páginas privadas protegidas con `requerirSesion()`; el borrado de proyectos solo por POST.
- Subida de imágenes comprobando error, tamaño (máximo 2 MB) y tipo real del archivo, con un nombre nuevo generado por el servidor.
- Las credenciales de la base de datos están en `config/config.php`, fuera del repositorio; se entrega `config/config.example.php` sin secretos.

## 6. Herramientas utilizadas

| Herramienta | Para qué |
|---|---|
| Visual Studio Code | Editar PHP, HTML, SCSS y JavaScript |
| XAMPP (Apache, PHP, MariaDB) | Servidor local de desarrollo |
| phpMyAdmin | Crear la base de datos, importar `schema.sql` y sacar el diagrama del modelo de datos (Diseñador) |
| Sass | Compilar `scss/` a `css/estilos.css` y `css/oscuro.css` |
| Canva y Figma | Boceto inicial (Canva); wireframes de las vistas y logo en SVG (Figma) |
| FFmpeg | Preparar las imágenes WebP, la animación GIF, el vídeo (WebM y MP4) y el audio (OGG y MP3) de la página Cómo funciona |
| TTSMaker | Generar la voz del audio de la página Cómo funciona a partir del texto del equipo |
| Validador CSS del W3C | Validar `css/estilos.css` y `css/oscuro.css` |
| Herramientas de desarrollo del navegador (F12) | Consola, inspección del DOM, cookies y modo dispositivo para probar el responsive |
| Git, GitHub y GitHub Desktop | Control de versiones con las ramas `main` y `develop`, una rama por tarea (`feature/`, `fix/`, `docs/`…), issues y pull requests |

## 7. Decisiones principales

- **Proyecto como entidad principal** con CRUD completo; **etiquetas** como entidad relacionada mediante la tabla intermedia `proyecto_etiqueta` (relación muchos a muchos), que permite el filtro por etiqueta.
- **Visibilidad pública o privada** con una única regla aplicada en todas las vistas: se muestra un proyecto si es público o si es del usuario de la sesión. Un proyecto privado de otro usuario da el mismo mensaje que uno que no existe, para no revelar que existe.
- **Plantilla común** (`includes/cabecera.php` e `includes/pie.php`) y una plantilla de tarjeta (`includes/tarjeta-proyecto.php`) reutilizada en el inicio y en los portfolios.
- **Redirección después de cada POST** con un mensaje guardado en `$_SESSION['mensaje']` que se muestra una sola vez.
- **Imágenes subidas en `uploads/`** con un nombre único generado por el servidor; en la base de datos solo se guarda el nombre del archivo.

## 8. Ventajas y limitaciones

**Ventajas**

- Funciona en cualquier navegador sin instalar nada y sin depender de JavaScript para lo esencial.
- Toda la lógica sensible está en el servidor y los datos están centralizados.
- Es sencilla de instalar con XAMPP y de entender: cada página es un archivo con su lógica y su HTML.

**Limitaciones**

- Cada acción recarga la página completa, así que la interacción es menos fluida que en una aplicación de una sola página.
- Depende de que el servidor y la base de datos estén en marcha; sin conexión no funciona.
- Bootstrap y las tipografías se cargan por CDN, así que sin Internet la aplicación se ve sin estilos.
- No hay paginación en los listados, pensada para el volumen de datos de un grupo de clase.
