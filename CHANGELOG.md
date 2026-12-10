# Historial de cambios — Hora Dorada

Formato basado en *Keep a Changelog*. Las versiones siguen *SemVer*.

---

## [1.0.0] — 2026-12-09 · Versión final

Primera versión **final** del proyecto. Toma como base la beta `0.9.0-beta` y agrega
los entregables que pide el portafolio final de la materia.

### Agregado
- **Versión Web jugable** (exportación HTML5 de Godot). Ahora se puede jugar en el
  navegador sin instalar nada; queda publicable en **GitHub Pages** con un enlace para compartir.
- **Pantalla de Créditos renovada**: muestra **foto, nombre y rol** de cada integrante
  del equipo (menú → *Créditos*). Las fotos viven en `assets/equipo/`.
- **Diseño de empaque / carátula** del juego (portada tipo caja) para entregar el juego
  en un medio de almacenamiento.
- **Grabador de partidas por integrante** (`herramientas/Grabar mi partida.bat`): graba la
  partida real de cada quien y deja el MP4 con su nombre en una esquina.
- **Script de exportación** `herramientas/exportar_todo.bat`: regenera el `.exe` y la versión Web.

### Cambiado
- Subida de versión a **1.0.0** en `project.godot`, el menú y las propiedades del ejecutable.
- El ejecutable de Windows ahora se llama **`HoraDorada.exe`** (antes `HoraDorada_Beta.exe`).
- Se retiró la palabra "beta" del título, el menú y la documentación.
- Documentación del portafolio actualizada a la versión final.

### Se mantiene de la beta
- 17 niveles, el sistema sol/sombra en 3D (Godot 4.7, Three-style con `Camera3D`).
- Eventos (bus con 26 señales + evento aleatorio por intento), comportamientos de enemigos
  (destello, serpiente con A*, lagartija), Mercado del reloj con transacciones e historial.
- Puntaje con estrellas y récords, 3 corazones y 3 oportunidades, modo DEMO (piloto automático).
- 88 pruebas automáticas (unitarias y de integración).

---

## [0.9.0-beta] — 2026-11-21 · Beta

Primera versión pública (beta) publicada para la revisión intermedia.

### Agregado
- Núcleo del juego sol/sombra en 3D con Godot 4.7 y el paquete **Ninja Adventure** (CC0).
- 17 niveles, eventos, comportamientos de enemigos, Mercado del reloj (transacciones),
  puntaje, vidas, modo DEMO.
- **88 pruebas automáticas** y capturador de pantallas.
- Ejecutable de Windows (`HoraDorada_Beta.exe`) publicado como *Release* `v0.9.0-beta`.
- Portafolio, manual de usuario y reporte de pruebas de la beta.
- Flujo de trabajo en Git: 5 ramas, 10 tarjetas (issues) y 5 Pull Requests revisados.
- **Video** de la beta (`build/video/HoraDorada_Beta_video.mp4`, ~2 min).

[1.0.0]: https://github.com/joeljorex/hora-dorada-godot/releases/tag/v1.0.0
[0.9.0-beta]: https://github.com/joeljorex/hora-dorada-godot/releases/tag/v0.9.0-beta
