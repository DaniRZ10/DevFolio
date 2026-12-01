<?php
// archivo: includes/tarjeta-proyecto.php
// Tarjeta de un proyecto para los listados (index.php y portfolio.php).
// Se incluye dentro de un foreach y usa:
//   $proyecto              fila con id, titulo, descripcion, portada, visibilidad, usuario_id y autor
//   $etiquetasPorProyecto  array [id del proyecto => [nombres de sus etiquetas]]
?>
<div class="col">
    <article class="tarjeta-proyecto">
        <?php if ($proyecto['portada']): ?>
            <img src="uploads/<?= htmlspecialchars($proyecto['portada']) ?>" alt="Portada de <?= htmlspecialchars($proyecto['titulo']) ?>"
                 class="tarjeta-proyecto__imagen" loading="lazy">
        <?php else: ?>
            <!-- Sin portada: hueco con la misma proporción para que todas las tarjetas queden alineadas -->
            <div class="tarjeta-proyecto__imagen tarjeta-proyecto__imagen--vacia" aria-hidden="true">&lt;/&gt;</div>
        <?php endif; ?>

        <div class="tarjeta-proyecto__cuerpo">
            <h2 class="tarjeta-proyecto__titulo">
                <a href="proyecto.php?id=<?= $proyecto['id'] ?>"><?= htmlspecialchars($proyecto['titulo']) ?></a>
            </h2>

            <p class="mb-0 small">
                de <a href="portfolio.php?u=<?= $proyecto['usuario_id'] ?>"><?= htmlspecialchars($proyecto['autor']) ?></a>
                <?php if ($proyecto['visibilidad'] === 'privado'): ?>
                    <span class="badge text-bg-secondary ms-1">Privado</span>
                <?php endif; ?>
            </p>

            <p class="tarjeta-proyecto__descripcion"><?= htmlspecialchars($proyecto['descripcion']) ?></p>

            <?php if (isset($etiquetasPorProyecto[$proyecto['id']])): ?>
                <ul class="list-unstyled d-flex flex-wrap gap-1 mt-auto mb-0">
                    <?php foreach ($etiquetasPorProyecto[$proyecto['id']] as $nombreEtiqueta): ?>
                        <li class="etiqueta"><?= htmlspecialchars($nombreEtiqueta) ?></li>
                    <?php endforeach; ?>
                </ul>
            <?php endif; ?>
        </div>
    </article>
</div>
