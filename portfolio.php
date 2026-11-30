<?php
// archivo: portfolio.php
// Portfolio público de un usuario (portfolio.php?u=...): su perfil y sus proyectos públicos.
// Si es el portfolio propio, también aparecen sus proyectos privados.
require_once 'includes/sesion.php';
require_once 'includes/conexion.php';
require_once 'includes/funciones.php';

$usuarioSesion = $_SESSION['usuario_id'] ?? 0;
$id = filter_input(INPUT_GET, 'u', FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);

$usuario = false;
if ($id) {
    $stmt = $pdo->prepare('SELECT id, nombre, bio, avatar FROM usuarios WHERE id = :id');
    $stmt->execute([':id' => $id]);
    $usuario = $stmt->fetch();
}

if (!$usuario) {
    http_response_code(404);
    $titulo = 'Portfolio no encontrado';
    require 'includes/cabecera.php';
    ?>
    <h1>Portfolio no encontrado</h1>
    <p>No existe ningún portfolio con ese identificador.</p>
    <p><a href="portfolios.php" class="btn btn-primary">Ver todos los portfolios</a></p>
    <?php
    require 'includes/pie.php';
    exit;
}

$stmt = $pdo->prepare('SELECT p.id, p.titulo, p.descripcion, p.portada, p.visibilidad, p.usuario_id, u.nombre AS autor
                       FROM proyectos p
                       JOIN usuarios u ON u.id = p.usuario_id
                       WHERE p.usuario_id = :id
                         AND (p.visibilidad = \'publico\' OR p.usuario_id = :usuario_sesion)
                       ORDER BY p.fecha_creacion DESC, p.id DESC');
$stmt->execute([':id' => $id, ':usuario_sesion' => $usuarioSesion]);
$proyectos = $stmt->fetchAll();

$etiquetasPorProyecto = etiquetasPorProyecto($pdo);

$titulo = 'Portfolio de ' . $usuario['nombre'];
require 'includes/cabecera.php';
?>

<section class="d-flex flex-column flex-sm-row align-items-sm-center gap-3 mb-4">
    <?php if ($usuario['avatar']): ?>
        <img src="uploads/<?= htmlspecialchars($usuario['avatar']) ?>" alt="Avatar de <?= htmlspecialchars($usuario['nombre']) ?>"
             class="rounded-circle object-fit-cover" width="120" height="120">
    <?php endif; ?>
    <div>
        <h1 class="mb-1"><?= htmlspecialchars($usuario['nombre']) ?></h1>
        <?php if ($usuario['bio']): ?>
            <p class="mb-0"><?= nl2br(htmlspecialchars($usuario['bio'])) ?></p>
        <?php endif; ?>
        <?php if ($usuario['id'] === $usuarioSesion): ?>
            <p class="mt-2 mb-0"><a href="perfil.php" class="btn btn-sm btn-outline-primary">Editar mi perfil</a></p>
        <?php endif; ?>
    </div>
</section>

<h2 class="h4">Proyectos</h2>

<?php if (count($proyectos) === 0): ?>
    <p>Todavía no hay proyectos públicos en este portfolio.</p>
<?php else: ?>
    <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
        <?php foreach ($proyectos as $proyecto): ?>
            <?php require 'includes/tarjeta-proyecto.php'; ?>
        <?php endforeach; ?>
    </div>
<?php endif; ?>

<?php require 'includes/pie.php'; ?>
