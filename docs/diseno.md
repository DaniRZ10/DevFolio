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

| Vista | Escritorio | Móvil | Tema oscuro |
|---|---|---|---|
| Inicio / listado | ![](img/wireframes/01-inicio-escritorio.png) | ![](img/wireframes/01-inicio-movil.png) | [Escritorio](img/wireframes/01-inicio-escritorio-oscuro.png) · [Móvil](img/wireframes/01-inicio-movil-oscuro.png) |
| Portfolio de un alumno | ![](img/wireframes/02-portfolio-escritorio.png) | ![](img/wireframes/02-portfolio-movil.png) | [Escritorio](img/wireframes/02-portfolio-escritorio-oscuro.png) · [Móvil](img/wireframes/02-portfolio-movil-oscuro.png) |
| Detalle de proyecto | ![](img/wireframes/03-detalle-escritorio.png) | ![](img/wireframes/03-detalle-movil.png) | [Escritorio](img/wireframes/03-detalle-escritorio-oscuro.png) · [Móvil](img/wireframes/03-detalle-movil-oscuro.png) |
| Formulario de proyecto | ![](img/wireframes/04-formulario-escritorio.png) | ![](img/wireframes/04-formulario-movil.png) | [Escritorio](img/wireframes/04-formulario-escritorio-oscuro.png) · [Móvil](img/wireframes/04-formulario-movil-oscuro.png) |
| Editar perfil | ![](img/wireframes/05-perfil-escritorio.png) | ![](img/wireframes/05-perfil-movil.png) | [Escritorio](img/wireframes/05-perfil-escritorio-oscuro.png) · [Móvil](img/wireframes/05-perfil-movil-oscuro.png) |

Los wireframes recogen la idea completa del producto. Para ajustar el alcance a esta entrega, estas partes quedan **fuera de la versión actual** y se dejan como posibles ampliaciones:

- **Datos que el modelo no guarda:** formación, skills, titular y enlaces del perfil; URL de la demo y galería de imágenes del proyecto. El perfil solo tiene nombre, bio y avatar, y el proyecto solo tiene la URL del repositorio.
- **Inicio:** buscador por texto, bloque tipo terminal con cifras y paginación. El listado se filtra solo por etiqueta.
- **Detalle:** migas de pan y ficha técnica lateral. Se ha implementado en dos columnas (ver decisiones).
- **Tarjetas:** botón «Ver proyecto»; se entra pulsando el título.
- **Cabecera:** botón de tema con icono de luna; en la versión actual es un botón con texto («Modo oscuro» / «Modo claro»).

## 4. Decisiones de presentación

| Decisión | Alternativa valorada | Por qué |
|---|---|---|
| Proyectos en **rejilla de tarjetas** (3 columnas en escritorio, 1 en móvil) | Lista con una fila por proyecto | La portada es lo que más llama la atención; la tarjeta deja ver imagen, autor y etiquetas sin entrar. |
| **Filtro de etiquetas como pastillas** encima del listado | Desplegable o menú lateral | Se ven todas las tecnologías de un vistazo y se filtra con un clic; en móvil las pastillas bajan de línea. |
| Detalle en **dos columnas**: portada a la izquierda y, a la derecha, autor, fecha, etiquetas, descripción, enlace al repositorio y acciones del autor | Ficha técnica lateral separada (como en el wireframe) o todo en una sola columna | Con pocos datos por proyecto, una ficha aparte duplicaba información; en dos columnas la portada y los enlaces se ven sin hacer scroll. En móvil todo pasa a una columna. |
| Formulario en **una columna**, errores junto a cada campo y un resumen arriba | Solo un mensaje general | El usuario sabe qué campo falla sin buscarlo; el resumen avisa si el error queda fuera de la pantalla. |
| **Estética sobria con detalles técnicos**: títulos en Space Grotesk, etiquetas en monoespaciada sobre fondo teal y tarjetas que se elevan al pasar el ratón | Estética tech más marcada del boceto (esquinas cortadas, líneas de circuito bajo los títulos y color cian) | Se mantiene el aire de portfolio de desarrolladores sin recargar la interfaz ni restar protagonismo a las portadas. El cian del boceto se descartó porque como texto no llega al contraste mínimo. |
| **Tema oscuro** como hoja alternativa con botón y cookie | Solo `prefers-color-scheme` | El usuario elige el tema y se recuerda entre visitas; PHP lee la cookie para que la página no parpadee al cargar. |

## 5. Guía de estilo

### 5.1. Colores

Todos los pares de texto cumplen WCAG AA (4,5:1). Ratios calculados con la fórmula de luminancia relativa de WCAG, sobre el color de fondo de cada tema (en la etiqueta, sobre su propio fondo). Los colores están definidos en `scss/_variables.scss` como mapas `$tema-claro` y `$tema-oscuro`.

| Rol | Claro | Oscuro | Contraste claro / oscuro |
|---|---|---|---|
| Fondo | `#F8FAFC` | `#0F172A` | — |
| Superficie (tarjetas, cabecera) | `#FFFFFF` | `#1E293B` | — |
| Texto | `#0F172A` | `#E2E8F0` | 17,06 / 14,48 |
| Texto secundario | `#475569` | `#94A3B8` | 7,24 / 6,96 |
| Primario (enlaces, botones) | `#4338CA` | `#A5B4FC` | 7,55 / 8,96 |
| Texto sobre primario | `#FFFFFF` | `#0F172A` | 7,90 / 8,96 |
| Acento (campos correctos, detalles) | `#0F766E` | `#5EEAD4` | 5,23 / 12,07 |
| Etiqueta (texto / fondo) | `#115E59` / `#CCFBF1` | `#5EEAD4` / `#134E4A` | 6,73 / 6,41 |
| Error (avisos de validación) | `#B91C1C` | `#F87171` | 6,18 / 6,45 |
| Decorativo (marco del logo) | `#22D3EE` | `#22D3EE` | 1,73 / 9,88 (solo decoración, nunca texto) |

### 5.2. Tipografía

| Uso | Fuente | Tamaño |
|---|---|---|
| Títulos y logo | Space Grotesk 700 | h1 1,9 rem en móvil y 2,5 rem desde 768 px |
| Texto | Inter 400–600 | 1 rem, interlineado 1,6 |
| Etiquetas y código | JetBrains Mono | 0,8 rem |

### 5.3. Espaciado y formas

- Espacios múltiplos de **8 px** con la función `espacio($factor)` de SCSS.
- Radios: tarjetas 12 px (`$radio`), botones y campos los de Bootstrap (6 px) y etiquetas en forma de pastilla.
- Altura mínima de **44 px** en los enlaces del menú y el botón de tema (objetivo táctil WCAG, mixin `objetivo-tactil`).
- Diseño **mobile first**: los estilos base son para móvil y el mixin `desde($ancho)` añade las media queries desde 768 px. El menú se pliega en un botón por debajo de 992 px y, en móvil, la tabla de Mis proyectos oculta la columna de fecha.

### 5.4. Botones y estados

| Estado | Botón principal | Botón de contorno | Tarjeta |
|---|---|---|---|
| Normal | Fondo primario | Borde y texto primario | Borde suave |
| `:hover` | Primario más oscuro | Se rellena de primario | Sube 4 px, borde primario y sombra |
| `:focus-visible` | Contorno de 3 px en primario | Igual | Igual que hover (`:focus-within`) |
| `:active` | Escala 0,97 | Escala 0,97 | — |
| Deshabilitado | Opacidad reducida (Bootstrap) | Igual | — |

Todos los cambios llevan una transición de 0,2 s.

### 5.5. Componentes

- **Tarjeta de proyecto** (`.tarjeta-proyecto`): portada 16:9, título, autor, descripción y etiquetas.
- **Etiqueta** (`.etiqueta`): texto en monoespaciada sobre fondo teal suave, en forma de pastilla.
- **Filtro de etiquetas**: `nav-pills` de Bootstrap con la pastilla activa en el color primario.
- **Mensajes de confirmación y error**: alertas de Bootstrap (`alert-success`, `alert-danger`, `alert-warning`, `alert-info`), que toman los colores de cada tema.

## 6. Tecnologías de diseño y plantilla común

- **Figma:** wireframes con componentes reutilizables, así un cambio en la tarjeta o la navegación se aplica a todas las vistas. También se usa para el logo SVG.
- **Bootstrap 5.3.3 por CDN:** rejilla responsive, barra de navegación con menú hamburguesa y formularios accesibles sin reinventarlos. Se adapta a la paleta sobrescribiendo sus variables CSS.
- **SCSS:** variables de la paleta en mapas (un mixin genera las `--df-*` de cada tema), parciales (`_base`, `_layout`, `_ajustes-bootstrap`, `_componentes`), mixins y la función de espaciado. Se entrega el SCSS y el CSS compilado.
- **Plantilla común** (`includes/cabecera.php` y `includes/pie.php`): la cabecera, el menú, el tema y los scripts están en un solo sitio, así que todas las páginas son coherentes y un cambio se hace una sola vez.

## 7. Logo SVG: de Figma al código

**Diseño en Figma:** un frame de 40×40 con un marco de esquinas cortadas (la misma forma que el avatar de los wireframes) y los símbolos `</>` hechos con tres trazos. Se exporta como SVG; el archivo exportado se guarda como evidencia en [`docs/img/logo-figma.svg`](img/logo-figma.svg), porque la web usa la versión integrada en la cabecera.

**Qué genera Figma** (resumido):

```xml
<svg width="40" height="40" viewBox="0 0 40 40" fill="none" xmlns="http://www.w3.org/2000/svg">
<path d="M10 2H30L38 10V30L30 38H10L2 30V10L10 2Z" stroke="#22D3EE" stroke-width="3" stroke-linejoin="round"/>
<path d="M15 13L9 20L15 27" stroke="#0F766E" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"/>
<!-- … la barra y el corchete de cierre igual … -->
</svg>
```

**Cambios para integrarlo en `includes/cabecera.php`:**

| Código de Figma | Versión integrada | Motivo |
|---|---|---|
| Colores fijos (`stroke="#0F766E"`) | Clases (`logo__marco`, `logo__menor`…) con colores de las variables `--df-*` | El logo cambia solo en modo oscuro y se puede animar cada pieza por separado. |
| `stroke-width`, `linecap` y `linejoin` repetidos en cada `path` | Una sola regla en `.logo` | Menos código y un único sitio para cambiar el grosor. |
| Archivo externo | SVG inline dentro del enlace | Con `<img>` no se puede cambiar el color ni animar las piezas desde CSS. |
| Sin accesibilidad | `aria-hidden="true"` y `focusable="false"` | El nombre del enlace lo da el texto "DevFolio"; el dibujo es decorativo. |
| `width="40"` | `width="36" height="36"` | Encaja en la altura del menú y reserva el hueco para que la página no salte al cargar. |
| Último punto repetido en el marco (`L10 2Z`) | Eliminado | `Z` ya cierra la forma. |

**Interacción** (`scss/_logo.scss`): al pasar el ratón o al llegar con el tabulador (`:hover` y `:focus-visible` del enlace), los corchetes se separan 2 px, la barra gira 20° y el marco pasa al color primario, con una transición de 0,2 s. Si el sistema pide reducir el movimiento (`prefers-reduced-motion`), se quita la transición.
