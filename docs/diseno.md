# Documento de diseño — DevFolio

## 1. Público objetivo

- **Alumnado de DAW** que necesita un escaparate para enseñar sus proyectos al buscar prácticas. Quiere publicar rápido, con portada, etiquetas y enlace al código.
- **Profesorado y empresas de prácticas** que revisan portfolios. Necesitan encontrar proyectos por tecnología, ver de un vistazo qué ha hecho cada alumno y llegar al repositorio en un clic.
- Se consulta mucho desde el móvil (enlace enviado por correo o LinkedIn), así que el diseño es **mobile first** y todos los controles miden al menos 44 px.

## 2. Mapa de navegación

![Mapa de navegación](img/mapa-navegacion.svg)

- **Zona pública:** Inicio (listado con filtro por etiquetas), Portfolios, Portfolio de un alumno, Detalle de proyecto, Cómo funciona, Iniciar sesión y Registrarse.
- **Zona privada:** Mis proyectos, Nuevo / editar proyecto, Eliminar proyecto y Mi perfil. Si no hay sesión, estas páginas redirigen a `login.php`.
- La cabecera y el pie son comunes, así que desde cualquier página se llega a Inicio, Portfolios y Cómo funciona en un clic.

## 3. Wireframes

Hechos en Figma partiendo de un boceto previo en Canva: [DevFolio · Wireframes](https://www.figma.com/design/JPOOL9VKvoa8ncjovC3bNu). Cada vista está en escritorio (1440 px) y móvil (390 px), en tema claro y oscuro. Los componentes (tarjeta, etiqueta, botones, campo, navegación) están en la página *Componentes* y se reutilizan en todas las vistas.

| Vista | Escritorio | Móvil |
|---|---|---|
| Inicio / listado | ![](img/wireframes/01-inicio-escritorio.png) | ![](img/wireframes/01-inicio-movil.png) |
| Portfolio de un alumno | ![](img/wireframes/02-portfolio-escritorio.png) | ![](img/wireframes/02-portfolio-movil.png) |
| Detalle de proyecto | ![](img/wireframes/03-detalle-escritorio.png) | ![](img/wireframes/03-detalle-movil.png) |
| Formulario de proyecto | ![](img/wireframes/04-formulario-escritorio.png) | ![](img/wireframes/04-formulario-movil.png) |
| Editar perfil | ![](img/wireframes/05-perfil-escritorio.png) | ![](img/wireframes/05-perfil-movil.png) |

Las versiones en oscuro están en la misma carpeta con el sufijo `-oscuro`.

Los wireframes incluyen campos que la versión actual no guarda (formación, skills del perfil, titular, enlaces y URL de la demo). Quedan como ampliación: el modelo de datos de esta entrega solo tiene nombre, biografía y avatar en el perfil, y URL del repositorio en el proyecto.

## 4. Decisiones de presentación

| Decisión | Alternativa valorada | Por qué |
|---|---|---|
| Proyectos en **rejilla de tarjetas** (3 columnas en escritorio, 1 en móvil) | Lista con una fila por proyecto | La portada es lo que más llama la atención; la tarjeta deja ver imagen, autor y etiquetas sin entrar. |
| **Filtro de etiquetas como pastillas** encima del listado | Desplegable o menú lateral | Se ven todas las tecnologías de un vistazo y se filtra con un clic; en móvil las pastillas bajan de línea. |
| Detalle con **ficha técnica lateral** (tecnologías, enlaces, acciones del autor) | Todo en una sola columna | En escritorio los enlaces importantes no se pierden al hacer scroll; en móvil la ficha pasa debajo del título. |
| Formulario en **una columna**, errores junto a cada campo y un resumen arriba | Solo un mensaje general | El usuario sabe qué campo falla sin buscarlo; el resumen avisa si el error queda fuera de la pantalla. |
| **Estética tech**: esquinas cortadas, líneas de circuito bajo los títulos de sección y títulos en monoespaciada | Diseño neutro sin decoración | Encaja con un portfolio de desarrolladores y diferencia la web. El cian del boceto se usa solo en decoración porque como texto no llega al contraste mínimo. |
| **Tema oscuro** como hoja alternativa con botón y cookie | Solo `prefers-color-scheme` | El usuario elige el tema y se recuerda entre visitas; PHP lee la cookie para que la página no parpadee al cargar. |

## 5. Guía de estilo

### 5.1. Colores

Todos los pares de texto cumplen WCAG AA (4,5:1). Ratios calculados con la fórmula de luminancia relativa de WCAG.

| Rol | Claro | Oscuro | Contraste claro / oscuro |
|---|---|---|---|
| Fondo | `#F8FAFC` | `#0F172A` | — |
| Superficie (tarjetas, cabecera) | `#FFFFFF` | `#1E293B` | — |
| Texto | `#0F172A` | `#E2E8F0` | 17,06 / 14,48 |
| Texto secundario | `#475569` | `#94A3B8` | 7,24 / 6,96 |
| Primario (enlaces, botones) | `#4338CA` | `#A5B4FC` | 7,55 / 8,96 |
| Texto sobre primario | `#FFFFFF` | `#0F172A` | 7,90 / 8,96 |
| Acento (éxito, títulos de sección) | `#0F766E` | `#5EEAD4` | 5,23 / 12,07 |
| Etiqueta (texto / fondo) | `#115E59` / `#CCFBF1` | `#5EEAD4` / `#134E4A` | 6,73 / 6,41 |
| Error | `#B91C1C` | `#F87171` | 6,47 / 5,29 |
| Decorativo (líneas, marcos) | `#22D3EE` | `#22D3EE` | 1,81 / 9,88 (solo decoración, nunca texto) |

### 5.2. Tipografía

| Uso | Fuente | Tamaño |
|---|---|---|
| Títulos y logo | Space Grotesk 700 | h1 1,9 rem en móvil y 2,5 rem desde 768 px |
| Texto | Inter 400–600 | 1 rem, interlineado 1,6 |
| Código, etiquetas y títulos de sección | JetBrains Mono | 0,8–0,9 rem; títulos de sección en mayúsculas |

### 5.3. Espaciado y formas

- Espacios múltiplos de **8 px** con la función `espacio($factor)` de SCSS.
- Radios: botones 8 px, campos y etiquetas 6 px, tarjetas sin radio con esquinas decorativas.
- Altura mínima de **44 px** en botones y enlaces del menú (objetivo táctil WCAG).

### 5.4. Botones y estados

| Estado | Botón principal | Botón de contorno | Tarjeta |
|---|---|---|---|
| Normal | Fondo primario | Borde y texto primario | Borde suave |
| `:hover` | Primario más oscuro | Se rellena de primario | Sube 4 px, borde primario y sombra |
| `:focus-visible` | Anillo de 3 px en primario | Igual | Igual que hover (`:focus-within`) |
| `:active` | Escala 0,97 | Escala 0,97 | — |
| Deshabilitado | Opacidad reducida (Bootstrap) | Igual | — |

Todos los cambios llevan una transición de 0,2 s.

### 5.5. Componentes

- **Tarjeta de proyecto** (`.tarjeta-proyecto`): portada 16:9, título, autor, descripción y etiquetas.
- **Etiqueta** (`.etiqueta`): texto en monoespaciada sobre fondo teal suave, radio 6 px.
- **Mensaje** (`.mensaje--exito`, `.mensaje--error`): borde izquierdo de 4 px en el color de estado.

## 6. Tecnologías de diseño y plantilla común

- **Figma:** wireframes con componentes reutilizables, así un cambio en la tarjeta o la navegación se aplica a todas las vistas. También se usa para el logo SVG.
- **Bootstrap 5.3.3 por CDN:** rejilla responsive, barra de navegación con menú hamburguesa y formularios accesibles sin reinventarlos. Se adapta a la paleta sobrescribiendo sus variables CSS.
- **SCSS:** variables de la paleta en mapas (un mixin genera las `--df-*` de cada tema), parciales (`_base`, `_layout`, `_ajustes-bootstrap`, `_componentes`), mixins y la función de espaciado. Se entrega el SCSS y el CSS compilado.
- **Plantilla común** (`includes/cabecera.php` y `includes/pie.php`): la cabecera, el menú, el tema y los scripts están en un solo sitio, así que todas las páginas son coherentes y un cambio se hace una sola vez.