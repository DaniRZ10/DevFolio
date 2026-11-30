-- archivo: docs/sql/schema.sql
-- Base de datos de DevFolio.
-- Importar en phpMyAdmin sobre una base de datos vacía llamada devfolio (cotejamiento utf8mb4_unicode_ci).
-- Contraseña inicial de todos los usuarios: Prueba123 (guardada con password_hash).

-- ---------------------------------------------------------------
-- Tablas
-- ---------------------------------------------------------------

-- Usuarios registrados (cada uno tiene su perfil y su portfolio)
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    bio TEXT NULL,
    avatar VARCHAR(255) NULL,
    fecha_alta DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Proyectos (entidad principal). Cada proyecto pertenece a un usuario.
-- visibilidad: 'publico' lo ve cualquiera; 'privado' solo el usuario que lo subió.
CREATE TABLE proyectos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    descripcion TEXT NOT NULL,
    url_repo VARCHAR(255) NULL,
    portada VARCHAR(255) NULL,
    visibilidad ENUM('publico', 'privado') NOT NULL DEFAULT 'publico',
    fecha_creacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Catálogo fijo de etiquetas
CREATE TABLE etiquetas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Relación N:M entre proyectos y etiquetas
CREATE TABLE proyecto_etiqueta (
    proyecto_id INT NOT NULL,
    etiqueta_id INT NOT NULL,
    PRIMARY KEY (proyecto_id, etiqueta_id),
    FOREIGN KEY (proyecto_id) REFERENCES proyectos(id) ON DELETE CASCADE,
    FOREIGN KEY (etiqueta_id) REFERENCES etiquetas(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------
-- Datos iniciales
-- ---------------------------------------------------------------

INSERT INTO usuarios (id, nombre, email, password_hash, bio, avatar) VALUES
(1, 'Lucía Martín', 'lucia@devfolio.test', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Me gusta el desarrollo en servidor con PHP.', 'semilla/lucia-martin.webp'),
(2, 'Carlos Ruiz', 'carlos@devfolio.test', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Programo en Java y hago videojuegos 2D.', 'semilla/carlos-ruiz.webp'),
(3, 'Marta Gómez', 'marta@devfolio.test', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Me interesan el diseño y el frontend.', 'semilla/marta-gomez.webp'),
(4, 'Daniel Ríos', 'daniel@devfolio.test', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW.', 'semilla/daniel-rios.webp'),
(5, 'Irene Pascual', 'irene@devfolio.test', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW.', 'semilla/irene-pascual.webp'),
(6, 'Juan Carlos Macías', 'juancarlos@devfolio.test', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW.', 'semilla/juan-carlos-macias.webp'),
(7, 'Sergio Navarro', 'sergionavarro@test.com', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Me gusta el desarrollo en servidor y las bases de datos.', 'semilla/sergio-navarro.webp'),
(8, 'Paula Romero', 'paularomero@test.com', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Diseño interfaces y hago ilustración digital.', 'semilla/paula-romero.webp'),
(9, 'Álvaro Torres', 'alvarotorres@test.com', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Hago juegos 2D en mis ratos libres.', 'semilla/alvaro-torres.webp'),
(10, 'Elena Castillo', 'elenacastillo@test.com', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Me interesan las bases de datos y el análisis de datos.', 'semilla/elena-castillo.webp'),
(11, 'Hugo Morales', 'hugomorales@test.com', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Aprendiendo Java por mi cuenta.', 'semilla/hugo-morales.webp'),
(12, 'Nerea Ortega', 'nereaortega@test.com', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Me gusta el frontend y la accesibilidad web.', 'semilla/nerea-ortega.webp'),
(13, 'Adrián Vidal', 'adrianvidal@test.com', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Me gustan los sistemas y el despliegue de aplicaciones.', 'semilla/adrian-vidal.webp'),
(14, 'Claudia Serrano', 'claudiaserrano@test.com', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Me encargo del diseño en los trabajos de grupo.', 'semilla/claudia-serrano.webp'),
(15, 'Raúl Delgado', 'rauldelgado@test.com', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Me gustan los juegos de lógica y los algoritmos.', 'semilla/raul-delgado.webp'),
(16, 'Alba Herrera', 'albaherrera@test.com', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Me interesa el desarrollo web completo, de la base de datos a la interfaz.', 'semilla/alba-herrera.webp');

INSERT INTO etiquetas (id, nombre) VALUES
(1, 'PHP'),
(2, 'JavaScript'),
(3, 'Java'),
(4, 'HTML y CSS'),
(5, 'Bases de datos'),
(6, 'Diseño'),
(7, 'Videojuegos');

INSERT INTO proyectos (id, usuario_id, titulo, descripcion, url_repo, visibilidad) VALUES
(1, 1, 'Gestor de tareas en PHP', 'Aplicación para crear, editar y completar tareas, con PHP y MariaDB.', 'https://example.com/lucia/gestor-tareas', 'publico'),
(2, 1, 'Landing de un acuario', 'Página de presentación de un acuario ficticio maquetada con HTML, CSS y Bootstrap.', 'https://example.com/lucia/landing-acuario', 'publico'),
(3, 1, 'Apuntes de Java', 'Ejercicios resueltos de Java para repasar antes del examen.', NULL, 'privado'),
(4, 2, 'Tres en raya en Java', 'Juego de tres en raya por consola para dos jugadores.', 'https://example.com/carlos/tres-en-raya', 'publico'),
(5, 2, 'Juego de plataformas 2D', 'Prototipo de juego de plataformas con un escenario de scroll lateral.', 'https://example.com/carlos/plataformas-2d', 'publico'),
(6, 2, 'Bot para un grupo de amigos', 'Bot que avisa de los cumpleaños del grupo. Todavía en pruebas.', NULL, 'privado'),
(7, 3, 'Calculadora de presupuestos', 'Calculadora en JavaScript que suma partidas y aplica descuentos.', 'https://example.com/marta/calculadora', 'publico'),
(8, 3, 'Tienda online con PDO', 'Catálogo de productos y carrito con PHP y PDO. Sin terminar.', NULL, 'privado'),
(9, 7, 'Reservas de pistas de pádel', 'Aplicación en PHP para reservar pistas por horas, con un calendario semanal.', 'https://example.com/sergionavarro/reservas-padel', 'publico'),
(10, 7, 'Chat con sockets en Java', 'Chat por consola entre cliente y servidor. Falta gestionar varios clientes a la vez.', NULL, 'privado'),
(11, 8, 'Portfolio de ilustración', 'Web personal con galería de ilustraciones, maquetada con Bootstrap.', 'https://example.com/paularomero/portfolio-ilustracion', 'publico'),
(12, 8, 'Comprobador de contraste', 'Herramienta en JavaScript que calcula el contraste entre dos colores y avisa si no llega al mínimo.', 'https://example.com/paularomero/contraste', 'publico'),
(13, 8, 'Rediseño de la web del instituto', 'Propuesta de rediseño con wireframes y guía de estilo. En revisión.', NULL, 'privado'),
(14, 9, 'Arcade de naves', 'Juego de naves con oleadas de enemigos y tabla de puntuaciones.', 'https://example.com/alvarotorres/arcade-naves', 'publico'),
(15, 9, 'Motor de colisiones', 'Pruebas de detección de colisiones para mis juegos. Código experimental.', NULL, 'privado'),
(16, 10, 'Biblioteca del aula', 'Gestión de préstamos de libros con PHP, PDO y MariaDB.', 'https://example.com/elenacastillo/biblioteca-aula', 'publico'),
(17, 10, 'Consultas SQL de repaso', 'Colección de consultas resueltas para preparar el examen de bases de datos.', NULL, 'privado'),
(18, 11, 'Conversor de unidades', 'Aplicación de escritorio en Java para convertir longitudes, pesos y temperaturas.', 'https://example.com/hugomorales/conversor-unidades', 'publico'),
(19, 11, 'Gestor de gastos personales', 'Registro de gastos mensuales guardados en una base de datos. Todavía sin interfaz.', NULL, 'privado'),
(20, 12, 'Quiz de capitales', 'Juego de preguntas en JavaScript con puntuación y temporizador.', 'https://example.com/nereaortega/quiz-capitales', 'publico'),
(21, 12, 'Landing de una cafetería', 'Página de una cafetería ficticia con la carta y un formulario de contacto.', 'https://example.com/nereaortega/landing-cafeteria', 'publico'),
(22, 12, 'Revisor de textos alternativos', 'Script que marca las imágenes de una página que no tienen texto alternativo. En pruebas.', NULL, 'privado'),
(23, 13, 'Panel de incidencias', 'Intranet para registrar y seguir incidencias de soporte, con roles de usuario.', 'https://example.com/adrianvidal/panel-incidencias', 'publico'),
(24, 13, 'Copias de seguridad automáticas', 'Scripts para programar copias de una base de datos. Solo para uso personal.', NULL, 'privado'),
(25, 14, 'Guía de estilo de un club deportivo', 'Colores, tipografías y componentes para la web de un club de baloncesto.', 'https://example.com/claudiaserrano/guia-estilo-club', 'publico'),
(26, 14, 'Horario de clases', 'Horario semanal en HTML y JavaScript para organizar las asignaturas.', NULL, 'privado'),
(27, 15, 'Buscaminas en Java', 'Buscaminas con interfaz gráfica y tres niveles de dificultad.', 'https://example.com/rauldelgado/buscaminas', 'publico'),
(28, 15, 'Generador de laberintos', 'Genera laberintos aleatorios y los resuelve paso a paso. Sin terminar.', NULL, 'privado'),
(29, 16, 'Recetario colaborativo', 'Recetas con ingredientes y categorías, con filtro por categoría.', 'https://example.com/albaherrera/recetario', 'publico'),
(30, 16, 'Blog personal', 'Blog sencillo en PHP para practicar sesiones y formularios.', NULL, 'privado');

INSERT INTO proyecto_etiqueta (proyecto_id, etiqueta_id) VALUES
(1, 1), (1, 5),
(2, 4), (2, 6),
(3, 3),
(4, 3),
(5, 7),
(6, 2),
(7, 2), (7, 4),
(8, 1), (8, 5),
(9, 1), (9, 5),
(10, 3),
(11, 4), (11, 6),
(12, 2), (12, 6),
(13, 6),
(14, 2), (14, 7),
(15, 3), (15, 7),
(16, 1), (16, 5),
(17, 5),
(18, 3),
(19, 3), (19, 5),
(20, 2), (20, 4),
(21, 4), (21, 6),
(22, 2),
(23, 1), (23, 5),
(24, 5),
(25, 6),
(26, 2), (26, 4),
(27, 3), (27, 7),
(28, 2), (28, 7),
(29, 1), (29, 4), (29, 5),
(30, 1);
