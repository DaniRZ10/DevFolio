# Inventario de recursos multimedia — DevFolio

Las imágenes, la animación y el vídeo son **propios**: se han hecho a partir de capturas de la propia aplicación, los avatares de los usuarios de prueba son iniciales sobre los colores de la guía de estilo y las portadas de sus proyectos son capturas de los repositorios del grupo. El audio es un texto del equipo convertido en voz con **TTSMaker**, que permite usar el audio generado, también con fines comerciales, sin atribución obligatoria. Se usan en la página **Cómo funciona** (`acerca.php`), que también recoge los créditos en su sección `#creditos`.

## 1. Recursos

| Recurso | Ubicación | Formato final | Tamaño | Autoría y licencia | Herramienta | Modificaciones |
|---|---|---|---|---|---|---|
| Paso 1 · Explora los proyectos | `assets/img/raster/paso-1-explorar.webp` | WebP 960 × 476 | 29 KB | Equipo DevFolio · propia | Captura del navegador + FFmpeg | Recorte del área de contenido, escalado a 960 px y exportación a WebP (calidad 80) |
| Paso 2 · Consulta el detalle | `assets/img/raster/paso-2-detalle.webp` | WebP 960 × 476 | 12 KB | Equipo DevFolio · propia | Captura del navegador + FFmpeg | Igual que el paso 1 |
| Paso 3 · Crea tu cuenta | `assets/img/raster/paso-3-registro.webp` | WebP 960 × 476 | 10 KB | Equipo DevFolio · propia | Captura del navegador + FFmpeg | Igual que el paso 1 (datos de ejemplo ficticios en el formulario) |
| Paso 4 · Publica un proyecto | `assets/img/raster/paso-4-publicar.webp` | WebP 960 × 476 | 13 KB | Equipo DevFolio · propia | Captura del navegador + FFmpeg | Igual que el paso 1 |
| Paso 5 · Gestiona tus proyectos | `assets/img/raster/paso-5-gestionar.webp` | WebP 960 × 476 | 16 KB | Equipo DevFolio · propia | Captura del navegador + FFmpeg | Igual que el paso 1 |
| Paso 6 · Comparte tu portfolio | `assets/img/raster/paso-6-portfolio.webp` | WebP 960 × 476 | 22 KB | Equipo DevFolio · propia | Captura del navegador + FFmpeg | Igual que el paso 1 |
| Animación «En tres pasos» | `assets/img/raster/tres-pasos.gif` | GIF animado 640 × 360, 10 fps, 5 s, en bucle | 215 KB | Equipo DevFolio · propia | FFmpeg | Tres capturas fijas (registro, formulario y portfolio) con rótulo, fundido de 0,3 s entre ellas y paleta optimizada de 128 colores |
| Póster del vídeo | `assets/img/raster/tutorial-poster.webp` | WebP 1280 × 720 | 8 KB | Equipo DevFolio · propia | FFmpeg | Rótulo con el título del vídeo sobre el color primario de la guía de estilo |
| Vídeo «Publicar un proyecto» | `assets/video/tutorial-publicar-proyecto.webm` y `.mp4` | WebM (VP9) y MP4 (H.264), 1280 × 720, 30 fps, 37 s, sin sonido | 1,0 MB y 0,9 MB | Equipo DevFolio · propia | FFmpeg | 12 capturas del flujo completo con un rótulo por paso, transiciones de fundido de 0,4 s, exportación en dos formatos y `+faststart` en el MP4 para que empiece a reproducirse antes de descargarse entero |
| Avatares de los usuarios de prueba (10) | `uploads/semilla/*.webp` | WebP 256 × 256 | 1–2 KB cada uno, 13 KB en total | Equipo DevFolio · propia | FFmpeg | Iniciales del usuario en Inter Bold blanca sobre un color de la guía de estilo (primario, acento o texto), exportadas a WebP (calidad 80) |
| Portadas de los proyectos de prueba (24) | `uploads/semilla/portadas/*.webp` | WebP 960 × 540 | 6–62 KB cada una, 595 KB en total | Equipo DevFolio · capturas de los repositorios del grupo en GitHub | Captura del navegador (modo claro) + Pillow | Captura a 1280 × 720 de la página publicada, de la aplicación en local o del README de cada repositorio (o una imagen del propio repositorio cuando no tiene página), recorte a 16:9, escalado a 960 px y exportación a WebP (calidad 80) |
| Audio «Cómo funciona» | `assets/audio/como-funciona.ogg` y `.mp3` | OGG (Vorbis) y MP3, mono, 24 kHz, 28 s | 143 KB y 163 KB | Texto de Irene Pascual (equipo DevFolio); voz sintética generada con TTSMaker, uso libre del audio generado | TTSMaker + FFmpeg | Silencio final recortado, 0,3 s de margen al inicio, fundido de entrada y de salida, volumen normalizado a −16 LUFS y exportación en dos formatos |

## 2. Elección de formatos

- **WebP** para las capturas: pesan mucho menos que PNG o JPEG con la misma calidad y lo admiten todos los navegadores actuales. Se indican `width` y `height` en las etiquetas `<img>` para que la página no salte al cargar, y `loading="lazy"` para que solo se descarguen al acercarse.
- **GIF** para la animación: es el formato de animación con mayor compatibilidad, y con tres fotogramas y una paleta reducida el peso es bajo.
- **Vídeo en WebM y MP4**: el WebM (VP9) va primero en el `<video>` y el MP4 (H.264) queda como alternativa para los navegadores que no lo admiten. Tiene controles nativos, `preload="metadata"` y póster.
- **Audio en OGG y MP3**: el OGG va primero y el MP3 se usa en los navegadores que no reproducen OGG. Tiene controles nativos y `preload="none"`, así que solo se descarga si se pulsa reproducir.
- Las dos etiquetas tienen un texto alternativo con un enlace de descarga por si el navegador no puede reproducirlas.

## 3. Recursos de terceros

No se usan imágenes ni vídeo de terceros. Las portadas de los proyectos de prueba muestran páginas de repositorios del grupo; las imágenes que aparecen dentro de esas páginas tienen la autoría y la licencia que indica cada repositorio. La voz del audio se genera con una herramienta externa (TTSMaker, ver la tabla anterior). El resto de recursos externos son de la interfaz y se cargan por CDN:

| Recurso | Autoría | Licencia | Origen |
|---|---|---|---|
| Bootstrap 5.3.3 | The Bootstrap Authors | MIT | CDN jsDelivr |
| Space Grotesk | Florian Karsten | SIL Open Font License 1.1 | Google Fonts |
| Inter | Rasmus Andersson | SIL Open Font License 1.1 | Google Fonts |
| JetBrains Mono | JetBrains | SIL Open Font License 1.1 | Google Fonts |
