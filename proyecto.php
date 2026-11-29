<?php
// archivo: proyecto.php
// Detalle de un proyecto (proyecto.php?id=...) con sus etiquetas y el enlace al portfolio del autor.
// Un proyecto privado solo lo puede ver quien lo subió.
require_once 'includes/sesion.php';
require_once 'includes/conexion.php';

$usuarioId = $_SESSION['usuario_id'] ?? 0;
$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);

$proyecto = false;
if ($id) {
    $stmt = $pdo->prepare('SELECT p.*, u.nombre AS autor
                           FROM proyectos p
                           JOIN usuarios u ON u.id = p.usuario_id
                           WHERE p.id = :id');
    $stmt->execute([':id' => $id]);
    $proyecto = $stmt->fetch();
}

$esPropio = $proyecto && $proyecto['usuario_id'] === $usuarioId;

// Si no existe, o es privado y no es del usuario de la sesión, no se muestra.
// Se da el mismo mensaje en los dos casos para no revelar que existe un proyecto privado.
if (!$proyecto || ($proyecto['visibilidad'] === 'privado' && !$esPropio)) {
    http_response_code(404);
    $titulo = 'Proyecto no disponible';
    require 'includes/cabecera.php';
    ?>
    <h1>Proyecto no disponible</h1>
    <p>El proyecto que buscas no existe o no es público.</p>
    <p><a href="index.php" class="btn btn-primary">Volver a los proyectos</a></p>
    <?php
    require 'includes/pie.php';
    exit;
}

// Etiquetas del proyecto (tabla intermedia proyecto_etiqueta)
$stmt = $pdo->prepare('SELECT e.id, e.nombre
                       FROM etiquetas e
                       JOIN proyecto_etiqueta pe ON pe.etiqueta_id = e.id
                       WHERE pe.proyecto_id = :id
                       ORDER BY e.nombre');
$stmt->execute([':id' => $id]);
$etiquetas = $stmt->fetchAll();

$titulo = $proyecto['titulo'];
require 'includes/cabecera.php';
?>

<article class="row g-4">
    <?php if ($proyecto['portada']): ?>
        <div class="col-lg-6">
            <img src="uploads/<?= htmlspecialchars($proyecto['portada']) ?>" alt="Portada de <?= htmlspecialchars($proyecto['titulo']) ?>"
                 class="img-fluid rounded">
        </div>
    <?php endif; ?>

    <div class="<?= $proyecto['portada'] ? 'col-lg-6' : 'col-12' ?>">
        <h1><?= htmlspecialchars($proyecto['titulo']) ?></h1>

        <p>
            de <a href="portfolio.php?u=<?= $proyecto['usuario_id'] ?>"><?= htmlspecialchars($proyecto['autor']) ?></a>
            · <?= date('d/m/Y', strtotime($proyecto['fecha_creacion'])) ?>
            <?php if ($proyecto['visibilidad'] === 'privado'): ?>
                <span class="badge text-bg-secondary ms-1">Privado</span>
            <?php endif; ?>
        </p>

        <?php if (count($etiquetas) > 0): ?>
            <ul class="list-unstyled d-flex flex-wrap gap-1">
                <?php foreach ($etiquetas as $etiqueta): ?>
                    <li><a href="index.php?etiqueta=<?= $etiqueta['id'] ?>" class="etiqueta"><?= htmlspecialchars($etiqueta['nombre']) ?></a></li>
                <?php endforeach; ?>
            </ul>
        <?php endif; ?>

        <!-- nl2br respeta los saltos de línea de la descripción después de escaparla -->
        <p><?= nl2br(htmlspecialchars($proyecto['descripcion'])) ?></p>

        <p class="d-flex flex-wrap gap-2">
            <?php if ($proyecto['url_repo']): ?>
                <a href="<?= htmlspecialchars($proyecto['url_repo']) ?>" class="btn btn-primary" target="_blank" rel="noopener">Ver repositorio</a>
            <?php endif; ?>
            <?php if ($esPropio): ?>
                <a href="proyecto-form.php?id=<?= $proyecto['id'] ?>" class="btn btn-outline-primary">Editar</a>
            <?php endif; ?>
            <a href="portfolio.php?u=<?= $proyecto['usuario_id'] ?>" class="btn btn-outline-primary">Más proyectos de <?= htmlspecialchars($proyecto['autor']) ?></a>
        </p>
    </div>
</article>

<?php require 'includes/pie.php'; ?>
