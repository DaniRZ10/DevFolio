<?php
// archivo: acerca.php
// Página «Cómo funciona»: explica el uso de DevFolio con imágenes, una animación, un vídeo y un audio,
// y recoge los créditos de los recursos multimedia (#creditos).

// Pasos de la guía visual: imagen (WebP en assets/img/raster), título y explicación
$pasos = [
    ['imagen' => 'paso-1-explorar.webp',  'titulo' => 'Explora los proyectos',
     'texto'  => 'En el inicio están los proyectos públicos en tarjetas. Pulsa una etiqueta para ver solo los de esa tecnología.'],
    ['imagen' => 'paso-2-detalle.webp',   'titulo' => 'Consulta el detalle',
     'texto'  => 'Cada proyecto tiene su página con la descripción, las etiquetas, el enlace al repositorio y su autor.'],
    ['imagen' => 'paso-3-registro.webp',  'titulo' => 'Crea tu cuenta',
     'texto'  => 'Regístrate con tu nombre, tu email y una contraseña. El formulario te avisa si algún dato no es válido.'],
    ['imagen' => 'paso-4-publicar.webp',  'titulo' => 'Publica un proyecto',
     'texto'  => 'En Mis proyectos pulsa Nuevo proyecto: título, descripción, repositorio, visibilidad, hasta 5 etiquetas y una portada.'],
    ['imagen' => 'paso-5-gestionar.webp', 'titulo' => 'Gestiona tus proyectos',
     'texto'  => 'Desde Mis proyectos editas o eliminas los tuyos. Los privados solo los ves tú.'],
    ['imagen' => 'paso-6-portfolio.webp', 'titulo' => 'Comparte tu portfolio',
     'texto'  => 'Tu portfolio reúne tu perfil y tus proyectos públicos. Comparte su enlace con el profesorado o con las empresas.'],
];

$titulo = 'Cómo funciona';
require 'includes/cabecera.php';
?>

<h1>Cómo funciona</h1>
<p class="lead">DevFolio es el escaparate de proyectos del alumnado de DAW: cada estudiante publica sus proyectos con etiquetas e imágenes y los comparte desde su portfolio.</p>

<section class="mb-5" aria-labelledby="titulo-audio">
    <h2 id="titulo-audio" class="h4">Escúchalo</h2>
    <figure class="figure">
        <!-- Dos formatos: el navegador usa el primero que sabe reproducir -->
        <audio controls preload="none">
            <source src="assets/audio/como-funciona.ogg" type="audio/ogg">
            <source src="assets/audio/como-funciona.mp3" type="audio/mpeg">
            Tu navegador no puede reproducir el audio. <a href="assets/audio/como-funciona.mp3">Descarga el MP3</a>.
        </audio>
        <figcaption class="figure-caption">Explicación de esta página narrada, como alternativa en audio.</figcaption>
    </figure>
</section>

<section class="mb-5" aria-labelledby="titulo-animacion">
    <h2 id="titulo-animacion" class="h4">En tres pasos</h2>
    <figure class="figure">
        <img src="assets/img/raster/tres-pasos.gif" width="640" height="360" class="figure-img img-fluid rounded border"
             alt="Animación: registro, formulario de nuevo proyecto y portfolio publicado">
        <figcaption class="figure-caption">Regístrate, publica tu proyecto y comparte tu portfolio.</figcaption>
    </figure>
</section>

<section class="mb-5" aria-labelledby="titulo-pasos">
    <h2 id="titulo-pasos" class="h4">Paso a paso</h2>
    <div class="row row-cols-1 row-cols-md-2 g-4">
        <?php foreach ($pasos as $numero => $paso): ?>
            <div class="col">
                <figure class="figure mb-0">
                    <img src="assets/img/raster/<?= $paso['imagen'] ?>" width="960" height="476" loading="lazy"
                         class="figure-img img-fluid rounded border" alt="Captura de DevFolio: <?= $paso['titulo'] ?>">
                    <figcaption class="figure-caption">
                        <strong><?= $numero + 1 ?>. <?= $paso['titulo'] ?>.</strong> <?= $paso['texto'] ?>
                    </figcaption>
                </figure>
            </div>
        <?php endforeach; ?>
    </div>
</section>

<section class="mb-5" aria-labelledby="titulo-video">
    <h2 id="titulo-video" class="h4">Vídeo: publicar un proyecto</h2>
    <figure class="figure w-100">
        <!-- WebM primero (más ligero) y MP4 (H.264) para los navegadores que no lo admiten -->
        <video controls preload="metadata" width="1280" height="720" class="figure-img w-100 h-auto rounded border"
               poster="assets/img/raster/tutorial-poster.webp">
            <source src="assets/video/tutorial-publicar-proyecto.webm" type="video/webm">
            <source src="assets/video/tutorial-publicar-proyecto.mp4" type="video/mp4">
            Tu navegador no puede reproducir el vídeo. <a href="assets/video/tutorial-publicar-proyecto.mp4">Descarga el MP4</a>.
        </video>
        <figcaption class="figure-caption">Cómo se publica un proyecto en DevFolio, desde el inicio de sesión hasta verlo en el listado.</figcaption>
    </figure>
</section>

<section id="creditos" aria-labelledby="titulo-creditos">
    <h2 id="titulo-creditos" class="h4">Créditos multimedia</h2>
    <p>Las imágenes, la animación y el vídeo son capturas de la propia aplicación preparadas por el equipo de DevFolio; el audio es un texto del equipo leído con una voz sintética de TTSMaker. El detalle de cada recurso (formato, herramienta y cambios) está en <code>docs/inventario-multimedia.md</code>.</p>
    <div class="table-responsive">
        <table class="table align-middle">
            <thead>
                <tr>
                    <th scope="col">Recurso</th>
                    <th scope="col">Autoría</th>
                    <th scope="col">Licencia</th>
                    <th scope="col">Herramienta</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>Capturas «Paso a paso» (6 imágenes WebP) y póster del vídeo</td>
                    <td>Equipo DevFolio</td>
                    <td>Propia</td>
                    <td>Herramientas del navegador y FFmpeg</td>
                </tr>
                <tr>
                    <td>Animación «En tres pasos» (GIF)</td>
                    <td>Equipo DevFolio</td>
                    <td>Propia</td>
                    <td>FFmpeg</td>
                </tr>
                <tr>
                    <td>Vídeo «Publicar un proyecto» (WebM y MP4)</td>
                    <td>Equipo DevFolio</td>
                    <td>Propia</td>
                    <td>FFmpeg</td>
                </tr>
                <tr>
                    <td>Audio «Cómo funciona» (OGG y MP3)</td>
                    <td>Texto: Irene Pascual (equipo DevFolio). Voz: TTSMaker</td>
                    <td>Uso libre del audio generado según las condiciones de TTSMaker</td>
                    <td>TTSMaker y FFmpeg</td>
                </tr>
                <tr>
                    <td>Bootstrap 5.3.3</td>
                    <td>The Bootstrap Authors</td>
                    <td>MIT</td>
                    <td>CDN jsDelivr</td>
                </tr>
                <tr>
                    <td>Tipografías Space Grotesk, Inter y JetBrains Mono</td>
                    <td>Florian Karsten; Rasmus Andersson; JetBrains</td>
                    <td>SIL Open Font License 1.1</td>
                    <td>Google Fonts</td>
                </tr>
            </tbody>
        </table>
    </div>
</section>

<?php require 'includes/pie.php'; ?>
