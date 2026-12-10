# Portafolio de evidencias — final

![Hora Dorada](caratula_horizontal.png)

| | |
|---|---|
| **Materia** | Desarrollo de Video Juegos |
| **Docente** | Ivan Rogelio Chenoweth Chenoweth |
| **Proyecto / caso práctico** | **HORA DORADA** — rompecabezas 3D (mueve el sol, mueve tu sombra) |
| **Escuela / grupo** | Universidad Tecnológica de Hermosillo (UTH) · IDGS 8-2 |
| **Equipo** | Joel Armando Ibarra Rubalcava · Jorge Humberto Martínez Delgado |
| **Versión** | **1.0.0 (final)** · Motor Godot Engine 4.7.2 |
| **Repositorio** | <https://github.com/joeljorex/hora-dorada-godot> |
| **Jugar en línea** | <https://joeljorex.github.io/hora-dorada-godot/> |

> Este documento reúne las evidencias que pide la entrega final. Cada sección corresponde a un
> punto de la rúbrica.

---

## 1. Instrucciones de descarga / instalación / cómo jugar

**Opción A — En el navegador (lo más fácil, no se instala nada):**
1. Entra a <https://joeljorex.github.io/hora-dorada-godot/>
2. Espera a que cargue la barra y presiona para empezar. (Recomendado: Chrome o Edge en una computadora.)

**Opción B — Windows (ejecutable):**
1. Entra a la [última *Release*](https://github.com/joeljorex/hora-dorada-godot/releases/latest).
2. Descarga **`HoraDorada.exe`** (Windows 10/11, 64 bits).
3. Ábrelo. Si aparece «Windows protegió su PC»: *Más información → Ejecutar de todas formas*. No necesita instalar Godot.

**Opción C — Desde el código (Godot 4.7):** abre `project.godot` en Godot y presiona **F5**.

**Controles:** `WASD`/flechas caminar · `Q`/`E` mover el sol · `Espacio` estirar la sombra · `J` saltar ·
`Z`/`X` girar la cámara · `C` cámara alta · `Esc` pausa · `F11` pantalla completa. También con control de Xbox.

---

## 2. Aplicación en medio de almacenamiento + diseño de empaque

- **Formato Web (HTML5):** carpeta `build/web/` — se puede copiar a una USB o publicar en línea. Ya está en
  <https://joeljorex.github.io/hora-dorada-godot/>.
- **Formato Windows:** `build/HoraDorada.exe` (un solo archivo, portable).
- **Diseño de empaque (carátula):**

  | Portada (caja) | Banner / key art |
  |---|---|
  | ![Carátula](caratula_frontal.png) | ![Banner](caratula_horizontal.png) |

- Para **entregar en USB/ZIP**: copia `HoraDorada.exe`, la carpeta `build/web/`, este portafolio y la carátula.

---

## 3. Printscreens de escenas relevantes (README)

El `README.md` del repositorio incluye la galería. Escenas clave:

| Menú principal | Nivel 1 · la sombra abre la flor |
|---|---|
| ![Menú](capturas/01_menu_principal.png) | ![Flor](capturas/04_nivel1_sombra_abre_flor.png) |

| Nivel 6 · serpientes (A\*) y lagartija | Cámara girada 90° (es 3D) |
|---|---|
| ![Nivel 6](capturas/06_nivel6_serpientes_y_lagartija.png) | ![Cámara](capturas/07_camara_girada_90.png) |

| Mercado del reloj (transacciones) | Victoria · puntaje y estrellas |
|---|---|
| ![Mercado](capturas/02_mercado_transacciones.png) | ![Victoria](capturas/09_victoria_puntaje_y_estrellas.png) |

---

## 4. Video de cada integrante (una partida jugada)

Cada integrante grabó su propia partida con `herramientas/Grabar mi partida.bat`
(el video sale con su nombre en una esquina).

| Integrante | Archivo del video | Enlace |
|---|---|---|
| Joel Armando Ibarra Rubalcava | `build/video/partida_joel_ibarra.mp4` | _(pegar enlace aquí)_ |
| Jorge Humberto Martínez Delgado | `build/video/partida_jorge_martinez.mp4` | _(pegar enlace aquí)_ |

> **Pendiente del equipo:** grabar cada quien su partida y pegar aquí el enlace (YouTube/Drive) o
> adjuntar el archivo.

---

## 5. Release (tag) final y cambios desde la última revisión

- **Tag final:** `v1.0.0` → <https://github.com/joeljorex/hora-dorada-godot/releases/tag/v1.0.0>
- **Revisión anterior:** `v0.9.0-beta`.

**Cambios de `v0.9.0-beta` → `v1.0.0`:**
- 🌐 **Versión Web jugable** (HTML5) publicada en GitHub Pages.
- 👥 **Créditos con foto, nombre y rol** de cada integrante (menú → *Créditos*).
- 📦 **Carátula / diseño de empaque** del juego.
- 🎥 **Grabador de partidas** por integrante.
- 🏷️ Subida a **1.0.0**; el ejecutable ahora es `HoraDorada.exe`; se retiró "beta".

Lista completa en [`CHANGELOG.md`](../CHANGELOG.md).

---

## 6. Video general del equipo + créditos (fotos y nombres)

- **Video general:** `build/video/HoraDorada_Beta_video.mp4` (recorrido del juego con subtítulos; termina con
  los **créditos del equipo**). Se regenera con `python herramientas/armar_video.py`.
- **Créditos dentro del juego** (menú → *Créditos*): muestran la **foto, el nombre y el rol** de cada integrante.

  ![Créditos con fotos del equipo](capturas/12_creditos_equipo.png)

> **Nota del equipo:** reemplacen las fotos de relleno en `assets/equipo/` (`joel.png`, `jorge.png`) por sus
> fotos reales y vuelvan a exportar con `herramientas/exportar_todo.bat`.

---

## 7. Comentarios de la clase

> _(Pendiente: anoten aquí la retroalimentación que dio la clase / el docente durante la presentación.)_

| Quién comentó | Comentario | Qué cambiamos / respuesta |
|---|---|---|
| | | |
| | | |

---

### Checklist de la entrega final

- [x] Instrucciones de descarga / cómo jugar (sección 1 y README)
- [x] App en medio de almacenamiento + diseño de empaque (Web + .exe + carátula)
- [x] README con printscreens de escenas relevantes
- [ ] Video de cada integrante con su partida *(lo graba el equipo)*
- [x] Release (tag) final `v1.0.0` + cambios desde la revisión anterior
- [x] Video general del equipo + créditos con fotos y nombres *(fotos reales pendientes)*
- [ ] Comentarios de la clase *(se llenan tras la presentación)*
