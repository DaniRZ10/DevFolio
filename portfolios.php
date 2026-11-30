<?php
// archivo: portfolios.php
// Listado de los portfolios: cada usuario con su número de proyectos públicos.
require_once 'includes/sesion.php';
require_once 'includes/conexion.php';

// LEFT JOIN para que también salgan los usuarios que aún no tienen proyectos públicos
$sql = 'SELECT u.id, u.nombre, u.bio, u.avatar, COUNT(p.id) AS total
        FROM usuarios u
        LEFT JOIN proyectos p ON p.usuario_id = u.id AND p.visibilidad = \'publico\'
        GROUP BY u.id, u.nombre, u.bio, u.avatar
        ORDER BY u.nombre';
$usuarios = $pdo->query($sql)->fetchAll();

$titulo = 'Portfolios';
require 'includes/cabecera.php';
?>

<h1>Portfolios</h1>
<p class="lead">Elige un portfolio para ver el perfil y los proyectos de cada estudiante.</p>

<div class="row row-cols-1 row-cols-sm-2 row-cols-lg-3 g-4">
    <?php foreach ($usuarios as $usuario): ?>
        <div class="col">
            <article class="tarjeta-proyecto">
                <div class="tarjeta-proyecto__cuerpo">
                    <div class="d-flex align-items-center gap-2">
                        <?php if ($usuario['avatar']): ?>
                            <img src="uploads/<?= htmlspecialchars($usuario['avatar']) ?>" alt=""
                                 class="rounded-circle object-fit-cover" width="48" height="48">
                        <?php endif; ?>
                        <h2 class="tarjeta-proyecto__titulo">
                            <a href="portfolio.php?u=<?= $usuario['id'] ?>"><?= htmlspecialchars($usuario['nombre']) ?></a>
                        </h2>
                    </div>
                    <?php if ($usuario['bio']): ?>
                        <p class="tarjeta-proyecto__descripcion"><?= htmlspecialchars($usuario['bio']) ?></p>
                    <?php endif; ?>
                    <p class="mt-auto mb-0 small">
                        <?= $usuario['total'] ?> proyecto<?= $usuario['total'] === 1 ? '' : 's' ?> público<?= $usuario['total'] === 1 ? '' : 's' ?>
                    </p>
                </div>
            </article>
        </div>
    <?php endforeach; ?>
</div>

<?php require 'includes/pie.php'; ?>
