<?php
// archivo: includes/pie.php
// Plantilla común: cierre del contenido y pie con los enlaces a «Cómo funciona» y a los créditos.
?>
</main>

<footer class="pie mt-auto">
    <div class="container d-flex flex-column flex-md-row justify-content-between gap-2 py-3">
        <p class="mb-0">&copy; <?= date('Y') ?> DevFolio - Proyecto de 2º DAW</p>
        <ul class="list-unstyled d-flex gap-3 mb-0">
            <li><a href="acerca.php">Cómo funciona</a></li>
            <li><a href="acerca.php#creditos">Créditos multimedia</a></li>
        </ul>
    </div>
</footer>
</body>
</html>