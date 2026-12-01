<?php
// archivo: perfil.php
// Perfil del usuario de la sesión: editar el nombre, la bio y el avatar.
require_once 'includes/sesion.php';
require_once 'includes/conexion.php';
require_once 'includes/funciones.php';
requerirSesion();

$usuarioId = $_SESSION['usuario_id'];
$errores = [];

// Datos actuales del usuario. Solo se lee y se modifica el usuario de la sesión.
$stmt = $pdo->prepare('SELECT nombre, bio, avatar FROM usuarios WHERE id = :id');
$stmt->execute([':id' => $usuarioId]);
$usuario = $stmt->fetch();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $usuario['nombre'] = trim(filter_input(INPUT_POST, 'nombre') ?? '');
    $usuario['bio']    = trim(filter_input(INPUT_POST, 'bio') ?? '');

    // Mismas reglas que js/validacion.js (y que el registro para el nombre)
    $longitudNombre = mb_strlen($usuario['nombre']);
    if ($longitudNombre < 2 || $longitudNombre > 100
        || !preg_match("/^[A-Za-zÁÉÍÓÚÜÑáéíóúüñ' -]+$/u", $usuario['nombre'])) {
        $errores[] = 'El nombre debe tener entre 2 y 100 letras (se admiten espacios, guiones y apóstrofos).';
    }
    if (mb_strlen($usuario['bio']) > 500) {
        $errores[] = 'La bio no puede superar los 500 caracteres.';
    }

    // El avatar solo se sube si el resto de datos es correcto
    $avatarNuevo = null;
    if (!$errores) {
        $subida = subirImagen($_FILES['avatar'] ?? ['error' => UPLOAD_ERR_NO_FILE], 'avatar');
        if ($subida['error']) {
            $errores[] = $subida['error'];
        } else {
            $avatarNuevo = $subida['archivo'];
        }
    }

    if (!$errores) {
        $avatarAnterior = $usuario['avatar'];
        if ($avatarNuevo) {
            $usuario['avatar'] = $avatarNuevo;
        } elseif (filter_input(INPUT_POST, 'quitar_avatar')) {
            // Si se sube una imagen nueva, manda la nueva; si no, se puede quitar la actual
            $usuario['avatar'] = null;
        }

        try {
            $stmt = $pdo->prepare('UPDATE usuarios SET nombre = :nombre, bio = :bio, avatar = :avatar WHERE id = :id');
            $stmt->execute([
                ':nombre' => $usuario['nombre'],
                ':bio'    => $usuario['bio'] !== '' ? $usuario['bio'] : null,
                ':avatar' => $usuario['avatar'],
                ':id'     => $usuarioId,
            ]);

            // Si se ha cambiado o quitado el avatar, se borra el archivo del anterior
            if ($avatarAnterior && $usuario['avatar'] !== $avatarAnterior) {
                borrarImagen($avatarAnterior);
            }

            // El nombre también se guarda en la sesión al iniciarla: se actualiza
            $_SESSION['usuario_nombre'] = $usuario['nombre'];

            $_SESSION['mensaje'] = ['tipo' => 'success', 'texto' => 'Perfil actualizado.'];
            // Redirección después del POST
            header('Location: perfil.php');
            exit;
        } catch (PDOException $e) {
            borrarImagen($avatarNuevo);
            $usuario['avatar'] = $avatarAnterior;
            error_log('Error al guardar el perfil: ' . $e->getMessage());
            $errores[] = 'No se ha podido guardar el perfil. Inténtalo de nuevo.';
        }
    }
}

// Mensaje de la operación anterior. Se muestra una sola vez.
$mensaje = $_SESSION['mensaje'] ?? null;
unset($_SESSION['mensaje']);

$titulo = 'Mi perfil';
$scripts = ['js/validacion.js'];
require 'includes/cabecera.php';
?>

<h1>Mi perfil</h1>

<?php if ($mensaje): ?>
    <div class="alert alert-<?= $mensaje['tipo'] ?>"><?= htmlspecialchars($mensaje['texto']) ?></div>
<?php endif; ?>

<?php if ($errores): ?>
    <div class="alert alert-danger">
        <ul class="mb-0">
            <?php foreach ($errores as $error): ?>
                <li><?= htmlspecialchars($error) ?></li>
            <?php endforeach; ?>
        </ul>
    </div>
<?php endif; ?>

<p><a href="portfolio.php?u=<?= $usuarioId ?>">Ver mi portfolio público</a></p>

<!-- novalidate: la validación en el navegador la hace js/validacion.js y, siempre, el servidor -->
<form id="form-perfil" action="perfil.php" method="post" enctype="multipart/form-data" novalidate>
    <div class="mb-3">
        <label for="nombre" class="form-label">Nombre</label>
        <input type="text" id="nombre" name="nombre" class="form-control" maxlength="100" required
               value="<?= htmlspecialchars($usuario['nombre']) ?>">
    </div>

    <div class="mb-3">
        <label for="bio" class="form-label">Bio (opcional)</label>
        <textarea id="bio" name="bio" class="form-control" rows="4" maxlength="500"><?= htmlspecialchars($usuario['bio'] ?? '') ?></textarea>
    </div>

    <div class="mb-3">
        <label for="avatar" class="form-label">Avatar (opcional, JPG, PNG, WEBP o GIF, máximo 2 MB)</label>
        <?php if ($usuario['avatar']): ?>
            <p><img src="uploads/<?= htmlspecialchars($usuario['avatar']) ?>" alt="Avatar actual"
                    class="rounded-circle object-fit-cover" width="120" height="120"></p>
            <div class="form-check mb-2">
                <input type="checkbox" id="quitar_avatar" name="quitar_avatar" value="1" class="form-check-input">
                <label for="quitar_avatar" class="form-check-label">Quitar el avatar</label>
            </div>
        <?php endif; ?>
        <input type="file" id="avatar" name="avatar" class="form-control" accept="image/jpeg,image/png,image/webp,image/gif">
    </div>

    <button type="submit" class="btn btn-primary">Guardar cambios</button>
</form>

<?php require 'includes/pie.php'; ?>
