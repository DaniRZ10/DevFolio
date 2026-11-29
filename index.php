<?php
// archivo: index.php
// Página de inicio: listado de proyectos en tarjetas con filtro por etiqueta (index.php?etiqueta=...).
// Se ven los proyectos públicos de todos y, si hay sesión, también los privados propios.
require_once 'includes/sesion.php';
require_once 'includes/conexion.php';
require_once 'includes/funciones.php';

// Sin sesión se usa 0, un id que no tiene ningún usuario: solo salen los públicos
$usuarioId = $_SESSION['usuario_id'] ?? 0;

// Etiqueta elegida en el filtro. Si no llega o no es un número válido, se muestran todas.
$etiquetaId = filter_input(INPUT_GET, 'etiqueta', FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);

// Catálogo de etiquetas para los enlaces del filtro
$etiquetas = $pdo->query('SELECT id, nombre FROM etiquetas ORDER BY nombre')->fetchAll();

$sql = 'SELECT p.id, p.titulo, p.descripcion, p.portada, p.visibilidad, p.usuario_id, u.nombre AS autor
        FROM proyectos p
        JOIN usuarios u ON u.id = p.usuario_id
        WHERE (p.visibilidad = \'publico\' OR p.usuario_id = :usuario_id)';
$parametros = [':usuario_id' => $usuarioId];

if ($etiquetaId) {
    // Solo los proyectos que tienen la etiqueta elegida
    $sql .= ' AND p.id IN (SELECT proyecto_id FROM proyecto_etiqueta WHERE etiqueta_id = :etiqueta_id)';
    $parametros[':etiqueta_id'] = $etiquetaId;
}
$sql .= ' ORDER BY p.fecha_creacion DESC, p.id DESC';

$stmt = $pdo->prepare($sql);
$stmt->execute($parametros);
$proyectos = $stmt->fetchAll();

$etiquetasPorProyecto = etiquetasPorProyecto($pdo);

// Nombre de la etiqueta elegida, para el texto del listado
$nombreFiltro = null;
foreach ($etiquetas as $etiqueta) {
    if ($etiqueta['id'] === $etiquetaId) {
        $nombreFiltro = $etiqueta['nombre'];
    }
}

$titulo = 'Proyectos';
require 'includes/cabecera.php';
?>

<h1>Proyectos del alumnado</h1>
<p class="lead">Portfolios de estudiantes de DAW: descubre sus proyectos y las tecnologías que usan.</p>

<nav aria-label="Filtrar por etiqueta" class="mb-4">
    <ul class="nav nav-pills flex-wrap gap-1">
        <li class="nav-item">
            <a class="nav-link<?= $etiquetaId ? '' : ' active' ?>" href="index.php">Todas</a>
        </li>
        <?php foreach ($etiquetas as $etiqueta): ?>
            <li class="nav-item">
                <a class="nav-link<?= $etiqueta['id'] === $etiquetaId ? ' active' : '' ?>"
                   href="index.php?etiqueta=<?= $etiqueta['id'] ?>"><?= htmlspecialchars($etiqueta['nombre']) ?></a>
            </li>
        <?php endforeach; ?>
    </ul>
</nav>

<?php if (count($proyectos) === 0): ?>
    <p>No hay proyectos<?= $nombreFiltro ? ' con la etiqueta ' . htmlspecialchars($nombreFiltro) : '' ?>.</p>
<?php else: ?>
    <p class="text-body-secondary">
        <?= count($proyectos) ?> proyecto<?= count($proyectos) === 1 ? '' : 's' ?>
        <?= $nombreFiltro ? 'con la etiqueta ' . htmlspecialchars($nombreFiltro) : '' ?>
    </p>
    <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
        <?php foreach ($proyectos as $proyecto): ?>
            <?php require 'includes/tarjeta-proyecto.php'; ?>
        <?php endforeach; ?>
    </div>
<?php endif; ?>

<?php require 'includes/pie.php'; ?>
