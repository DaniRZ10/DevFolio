# Instalación de DevFolio

Pasos para poner en marcha DevFolio en local con XAMPP desde una copia limpia del repositorio.

## 1. Requisitos y versiones utilizadas

| Herramienta | Versión |
|---|---|
| XAMPP para Windows | 8.2.12 |
| Apache | 2.4.58 (incluido en XAMPP) |
| PHP | 8.2.12 (incluido en XAMPP), con la extensión `pdo_mysql` activada (viene activada por defecto) |
| MariaDB | 10.4.32 (incluido en XAMPP) |
| phpMyAdmin | 5.2.1 (incluido en XAMPP) |
| Navegador | Google Chrome, Mozilla Firefox o Microsoft Edge actualizados |
| Git / GitHub Desktop | Para clonar el repositorio |

Bootstrap 5.3.3 y las tipografías de Google Fonts se cargan por CDN, así que hace falta conexión a Internet para ver la aplicación con sus estilos.

## 2. Copiar el proyecto en `htdocs`

Clonar el repositorio dentro de la carpeta `htdocs` de XAMPP, con el nombre `DevFolio`:

```bash
cd C:\xampp\htdocs
git clone https://github.com/DaniRZ10/DevFolio.git
```

Con GitHub Desktop: **File → Clone repository → URL**, pegar `https://github.com/DaniRZ10/DevFolio.git` y elegir como ruta local `C:\xampp\htdocs\DevFolio`.

La rama `main` contiene la versión entregada.

## 3. Arrancar Apache y MySQL

Abrir el **XAMPP Control Panel** y pulsar **Start** en **Apache** y en **MySQL**. Los dos módulos deben quedar en verde.

## 4. Crear la base de datos e importar `schema.sql`

1. Abrir phpMyAdmin en `http://localhost/phpmyadmin/`.
2. Pestaña **Bases de datos** → crear una base de datos vacía llamada `devfolio` con el cotejamiento `utf8mb4_unicode_ci`.
3. Seleccionar la base de datos `devfolio` → pestaña **Importar** → elegir el archivo `docs/sql/schema.sql` del proyecto → **Importar**.
4. Comprobar que aparecen las cuatro tablas: `usuarios`, `proyectos`, `etiquetas` y `proyecto_etiqueta`.

El script solo crea las tablas, sus claves, relaciones y restricciones e inserta los datos de prueba; no crea la base de datos, por eso hay que importarlo sobre la base de datos vacía del paso 2. Si se quiere volver a empezar, se borra la base de datos `devfolio` y se repiten los pasos 2 y 3.

## 5. Configuración local

La conexión a la base de datos se lee de `config/config.php`, que no se sube al repositorio (está en `.gitignore`). Se crea a partir del ejemplo:

1. Copiar `config/config.example.php` y llamar a la copia `config/config.php`.
2. Revisar los datos de conexión. Con la instalación por defecto de XAMPP no hay que cambiar nada:

```php
define('DB_HOST', 'localhost');
define('DB_NAME', 'devfolio');
define('DB_USER', 'root');
define('DB_PASS', '');
```

Si el usuario de MySQL tiene contraseña, se escribe en `DB_PASS`.

Las imágenes que suben los usuarios (portadas y avatares) se guardan en la carpeta `uploads/`, que ya existe en el repositorio. Solo se suben al repositorio los avatares de los datos de prueba (`uploads/semilla/`); lo que se suba desde la aplicación queda fuera por `.gitignore`. En Windows con XAMPP no hace falta cambiar permisos.

## 6. Abrir la aplicación

URL local: **http://localhost/DevFolio/**

Si Apache usa otro puerto (por ejemplo 8080), la URL es `http://localhost:8080/DevFolio/`.

## 7. Usuarios de prueba

Todos los usuarios de `schema.sql` tienen la contraseña **Prueba123**.

| Usuario | Email |
|---|---|
| Lucía Martín | `lucia@devfolio.test` |
| Carlos Ruiz | `carlos@devfolio.test` |
| Marta Gómez | `marta@devfolio.test` |
| Daniel Ríos | `daniel@devfolio.test` |
| Irene Pascual | `irene@devfolio.test` |
| Juan Carlos Macías | `juancarlos@devfolio.test` |
| Sergio Navarro | `sergionavarro@test.com` |
| Paula Romero | `paularomero@test.com` |
| Álvaro Torres | `alvarotorres@test.com` |
| Elena Castillo | `elenacastillo@test.com` |
| Hugo Morales | `hugomorales@test.com` |
| Nerea Ortega | `nereaortega@test.com` |
| Adrián Vidal | `adrianvidal@test.com` |
| Claudia Serrano | `claudiaserrano@test.com` |
| Raúl Delgado | `rauldelgado@test.com` |
| Alba Herrera | `albaherrera@test.com` |

Cada uno tiene su avatar en `uploads/semilla/`. Del 7 al 16 son compañeros de clase ficticios, cada uno con al menos un proyecto público y otro privado.

## 8. Comprobar que funciona

1. En `http://localhost/DevFolio/` aparecen 17 proyectos públicos en tarjetas. Al pulsar una etiqueta (por ejemplo **Java**) solo quedan los proyectos con esa etiqueta.
2. **Portfolios** muestra los 16 usuarios con su avatar; al abrir uno se ve su perfil y sus proyectos públicos.
3. Abrir `http://localhost/DevFolio/proyecto.php?id=3` sin sesión: muestra «Proyecto no disponible», porque es un proyecto privado.
4. **Iniciar sesión** con `lucia@devfolio.test` / `Prueba123`: se abre **Mis proyectos** con sus 3 proyectos, uno de ellos privado. Ahora `proyecto.php?id=3` sí se ve.
5. Crear un proyecto nuevo con **Nuevo proyecto**, editarlo y eliminarlo; tras cada operación aparece un mensaje de confirmación.
6. Pulsar **Modo oscuro**: cambia el tema y se mantiene al recargar la página (se guarda en la cookie `tema`).

Si en lugar de la página aparece «No se ha podido establecer la conexión», revisar que MySQL esté arrancado y los datos de `config/config.php`.
