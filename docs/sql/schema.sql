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

INSERT INTO usuarios (id, nombre, email, password_hash, bio, avatar, fecha_alta) VALUES
(1, 'Lucía Martín', 'lucia@devfolio.test', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Me gusta el desarrollo en servidor con PHP.', 'semilla/lucia-martin.webp', '2026-09-15 10:00:00'),
(2, 'Carlos Ruiz', 'carlos@devfolio.test', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Programo en Java, sobre todo aplicaciones de consola.', 'semilla/carlos-ruiz.webp', '2026-09-16 10:00:00'),
(3, 'Marta Gómez', 'marta@devfolio.test', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Me interesan el diseño y el frontend.', 'semilla/marta-gomez.webp', '2026-09-17 10:00:00'),
(4, 'Daniel Ríos', 'daniel@devfolio.test', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Programo en Java, PHP y JavaScript.', 'semilla/daniel-rios.webp', '2026-09-18 10:00:00'),
(5, 'Irene Pascual', 'irene@devfolio.test', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Me gustan el diseño de interfaces y los videojuegos.', 'semilla/irene-pascual.webp', '2026-09-19 10:00:00'),
(6, 'Juan Carlos Macías', 'juancarlos@devfolio.test', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Me gustan el desarrollo en servidor con PHP y el pixel art.', 'semilla/juan-carlos-macias.webp', '2026-09-20 10:00:00'),
(7, 'Paula Romero', 'paularomero@test.com', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Diseño interfaces y hago ilustración digital.', 'semilla/paula-romero.webp', '2026-09-21 10:00:00'),
(8, 'Álvaro Torres', 'alvarotorres@test.com', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Me gustan Java y el código limpio.', 'semilla/alvaro-torres.webp', '2026-09-22 10:00:00'),
(9, 'Nerea Ortega', 'nereaortega@test.com', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Me gusta el frontend y la accesibilidad web.', 'semilla/nerea-ortega.webp', '2026-09-23 10:00:00'),
(10, 'Raúl Delgado', 'rauldelgado@test.com', '$2y$10$7H/9kjC9geXNuDkytgR8Kug87Ic6IoI/xtIv/bvHqk.rFF0W32kqS', 'Estudiante de 2º DAW. Me gustan los algoritmos y las pruebas automáticas.', 'semilla/raul-delgado.webp', '2026-09-24 10:00:00');

INSERT INTO etiquetas (id, nombre) VALUES
(1, 'PHP'),
(2, 'JavaScript'),
(3, 'Java'),
(4, 'HTML y CSS'),
(5, 'Bases de datos'),
(6, 'Diseño'),
(7, 'Videojuegos');

INSERT INTO proyectos (id, usuario_id, titulo, descripcion, url_repo, portada, visibilidad, fecha_creacion) VALUES
(1, 1, 'Inscripción a la Comic-Con', 'Formulario de inscripción a una Comic-Con con validación, cálculo del precio según la entrada y los talleres, y resguardo final.', 'https://github.com/DaniRZ10/UT2-ComicCon-DAW-2026', 'semilla/portadas/lucia-comicon.webp', 'publico', '2026-10-23 12:30:00'),
(2, 1, 'Batería de ejercicios de PHP', 'Ejercicios de los fundamentos de PHP: variables, arrays, formularios GET y POST y una calculadora comparadora.', 'https://github.com/JuancarlosML94/bateria-ejercicios-php', 'semilla/portadas/lucia-bateria-php.webp', 'privado', '2026-10-08 14:30:00'),
(3, 2, 'Tres en raya en Java', 'Tres en raya por consola en Java con Maven, siguiendo un diagrama de clases y con pruebas unitarias.', 'https://github.com/DaniRZ10/tres-en-raya', 'semilla/portadas/carlos-tres-en-raya.webp', 'publico', '2026-10-11 10:30:00'),
(4, 2, 'Lista de la compra', 'Aplicación de consola en Java para gestionar una lista de la compra, documentada con Javadoc.', 'https://github.com/DaniRZ10/lista-compra', 'semilla/portadas/carlos-lista-compra.webp', 'privado', '2026-09-20 11:30:00'),
(5, 3, 'La huella invisible de la IA', 'Landing de tema oscuro que compara el consumo energético de varios modelos de IA, con HTML, CSS y JavaScript nativos.', 'https://github.com/DaniRZ10/VibeCoding', 'semilla/portadas/marta-vibecoding.webp', 'publico', '2026-11-10 15:30:00'),
(6, 3, 'Nébula en semitono', 'Landing de una artista digital ficticia con estética monocroma de semitono y grano, imágenes WebP, vídeo y audio.', 'https://github.com/irenepm777/Landing-NEBULA', 'semilla/portadas/marta-nebula.webp', 'privado', '2026-10-17 11:30:00'),
(7, 4, 'Eme-JS', 'Simulador de una central de emergencias en JavaScript hecho en pareja, con depuración documentada y despliegue en GitHub Pages.', 'https://github.com/DaniRZ10/Eme-JS', 'semilla/portadas/dani-eme-js.webp', 'publico', '2026-10-29 13:30:00'),
(8, 4, 'Nébula, artista digital', 'Landing de una artista digital de ciencia ficción con galería, vídeo y audio optimizados.', 'https://github.com/DaniRZ10/UT3-Landing-Nebula', 'semilla/portadas/dani-landing-nebula.webp', 'publico', '2026-11-19 12:30:00'),
(9, 4, 'Sudoku en Java', 'Sudoku 9×9 en Java con tres niveles de dificultad, modo consola y modo gráfico con Swing, pruebas con JUnit e integración continua.', 'https://github.com/DaniRZ10/proyecto-sudoku', 'semilla/portadas/dani-sudoku.webp', 'privado', '2026-11-04 14:30:00'),
(10, 4, 'Primera actividad de PHP', 'Página en PHP con variables, funciones y ámbitos que calcula edades futuras y muestra la fecha del servidor.', 'https://github.com/DaniRZ10/Act1_PHP', 'semilla/portadas/dani-act1-php.webp', 'privado', '2026-09-26 12:30:00'),
(11, 5, 'Astale', 'Panel de seguridad contra incendios para naves espaciales hecho con datos de combustión en microgravedad de la NASA.', 'https://github.com/irenepm777/astale-flame-in-freefall', 'semilla/portadas/irene-astale.webp', 'publico', '2026-11-28 18:30:00'),
(12, 5, 'AquaSur, acuario de Sevilla', 'Landing responsiva de un acuario ficticio que simula una inmersión en el océano con un degradado de claro a oscuro.', 'https://github.com/irenepm777/Landing_responsiva_Irene', 'semilla/portadas/irene-aquasur.webp', 'publico', '2026-11-25 13:30:00'),
(13, 5, 'Down Kombat', 'Juego de lucha 2D en Java con JavaFX: selección de personaje, combate, animaciones y habilidades especiales.', 'https://github.com/irenepm777/down-kombat', 'semilla/portadas/irene-down-kombat.webp', 'privado', '2026-11-22 17:30:00'),
(14, 6, 'TaskShield', 'Intranet de incidencias de soporte informático en PHP con PDO: alta, edición, asignación de técnico y borrado.', 'https://github.com/JuancarlosML94/taskshield', 'semilla/portadas/jc-taskshield.webp', 'publico', '2026-11-01 18:30:00'),
(15, 6, 'Nébula, landing de artista', 'Landing de una artista digital con HTML semántico, Flexbox, diseño adaptativo y multimedia nativa.', 'https://github.com/JuancarlosML94/landing-nebula', 'semilla/portadas/jc-landing-nebula.webp', 'publico', '2026-11-16 16:30:00'),
(16, 6, 'Pixel Platformer 2D', 'Escenario de un juego de plataformas 2D en Unity con fondos en pixel art y scroll lateral.', 'https://github.com/JuancarlosML94/PixelPlatformer2D', 'semilla/portadas/jc-pixel-platformer.webp', 'privado', '2026-11-13 11:30:00'),
(17, 7, 'Asociación Manuela Cortés', 'Web de una asociación cultural con páginas de proyectos, noticias, equipo y recursos.', 'https://github.com/irenepm777/AMC', 'semilla/portadas/paula-amc.webp', 'publico', '2026-11-07 10:30:00'),
(18, 7, 'UOC Travels', 'Web dinámica de viajes con HTML, CSS, JavaScript y Supabase, con destinos y experiencias cargados desde la base de datos.', 'https://github.com/irenepm777/uoc-travels-recu', 'semilla/portadas/paula-uoc-travels.webp', 'privado', '2026-10-26 17:30:00'),
(19, 8, 'Tres en raya por consola', 'Ejercicio de repaso en Java: tres en raya con las clases Ficha, Tablero y Partida.', 'https://github.com/JuancarlosML94/UD00.-Ejercicio-Repaso-Inicial', 'semilla/portadas/alvaro-tres-en-raya.webp', 'publico', '2026-10-05 18:30:00'),
(20, 8, 'Refactorización de un procesador de pedidos', 'Práctica de refactorización en Java con SonarLint y pruebas unitarias para mantener el comportamiento.', 'https://github.com/DaniRZ10/practica-refactorizacion-entornos', 'semilla/portadas/alvaro-refactor.webp', 'privado', '2026-09-23 16:30:00'),
(21, 9, 'El Guardián de la Interfaz', 'Página que personaliza el color y el tema de la web y recuerda la configuración del usuario con cookies.', 'https://github.com/irenepm777/guardian-interfaz', 'semilla/portadas/nerea-guardian.webp', 'publico', '2026-10-20 16:30:00'),
(22, 9, 'Auditoría de rendimiento web', 'Auditoría de una web con las DevTools y laboratorio de formas de cargar JavaScript en HTML.', 'https://github.com/irenepm777/ut1-auditoria-rendimiento', 'semilla/portadas/nerea-auditoria.webp', 'publico', '2026-10-14 15:30:00'),
(23, 9, 'Ventana satélite', 'Actividad de objetos predefinidos de JavaScript: una ventana principal que abre y controla una ventana satélite.', 'https://github.com/DaniRZ10/UT3-Cliente-Objetos-JS', 'semilla/portadas/nerea-objetos-js.webp', 'privado', '2026-09-29 17:30:00'),
(24, 10, 'Procesador de pedidos', 'Proyecto Java refactorizado con análisis de SonarQube e integración continua con GitHub Actions.', 'https://github.com/JuancarlosML94/procesador-pedidos', 'semilla/portadas/raul-procesador-pedidos.webp', 'publico', '2026-10-02 13:30:00');

INSERT INTO proyecto_etiqueta (proyecto_id, etiqueta_id) VALUES
(1, 1), (1, 4),
(2, 1),
(3, 3),
(4, 3),
(5, 2), (5, 4), (5, 6),
(6, 4), (6, 6),
(7, 2),
(8, 4), (8, 6),
(9, 3), (9, 7),
(10, 1),
(11, 2), (11, 4), (11, 6),
(12, 4), (12, 6),
(13, 3), (13, 7),
(14, 1), (14, 5),
(15, 4), (15, 6),
(16, 6), (16, 7),
(17, 4), (17, 6),
(18, 2), (18, 4), (18, 5),
(19, 3),
(20, 3),
(21, 2), (21, 4),
(22, 2), (22, 4),
(23, 2),
(24, 3);
