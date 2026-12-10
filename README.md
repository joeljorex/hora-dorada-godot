# HORA DORADA · Versión final 1.0.0 (Godot 4.7)

> **Mueve el sol. Mueve tu sombra.**

![Hora Dorada](docs/caratula_horizontal.png)

Rompecabezas en **3D** hecho con el motor **Godot 4.7** y sprites pixel art reales del paquete gratuito
**Ninja Adventure** (CC0). Eres **Gno**, el espíritu de un reloj de sol del desierto de Sonora: con la arena
de tu reloj mueves el sol, y tu sombra abre las **flores de luna**, activa placas y apaga a los enemigos.

| | |
|---|---|
| **Escuela / grupo** | Universidad Tecnológica de Hermosillo (UTH) · IDGS 8-2 |
| **Equipo** | Joel Armando Ibarra Rubalcava · Jorge Humberto Martínez Delgado |
| **Versión** | 1.0.0 (final) |
| **Motor** | Godot Engine 4.7.2 (GDScript, renderizador GL Compatibility) |
| **Caso práctico** | El GDD de Hora Dorada (repositorio [`hora-dorada`](https://github.com/joeljorex/hora-dorada)) |

## ▶️ Cómo jugar / descargar

- **🌐 En el navegador (sin instalar nada):** <https://joeljorex.github.io/hora-dorada-godot/>
- **🪟 En Windows:** descarga **`HoraDorada.exe`** desde la [última *Release*](https://github.com/joeljorex/hora-dorada-godot/releases/latest)
  (Windows 10/11, 64 bits) y ábrelo. Si sale «Windows protegió su PC»: *Más información → Ejecutar de todas formas*.
- **🛠️ Con Godot 4.7:** abre `project.godot` en Godot y presiona **F5**.

| Acción | Teclado | Control |
|---|---|---|
| Caminar | `W A S D` / flechas | Palanca izquierda |
| Regresar / adelantar el sol | `Q` / `E` | LB / RB |
| Estirarse (sombra más larga) | `Espacio` | X |
| Saltar | `J` / `Shift` | A |
| Girar la cámara 90° | `Z` / `X` | Cruceta ← / → |
| Cámara alta | `C` | — |
| Pausa / reiniciar | `Esc` o `P` / `R` | Start |
| Pantalla completa | `F11` | — |

## 📸 Escenas del juego

| | |
|---|---|
| ![Menú principal](docs/capturas/01_menu_principal.png) | ![Nivel 1: la sombra abre la flor](docs/capturas/04_nivel1_sombra_abre_flor.png) |
| **Menú principal** (fondo 3D animado) | **Nivel 1** · la sombra abre una flor de luna |
| ![Nivel 5: destellos](docs/capturas/05_nivel5_destellos.png) | ![Nivel 6: serpientes y lagartija](docs/capturas/06_nivel6_serpientes_y_lagartija.png) |
| **Nivel 5** · enemigos destello | **Nivel 6** · serpientes (A\*) y lagartija |
| ![Cámara girada](docs/capturas/07_camara_girada_90.png) | ![Mercado del reloj](docs/capturas/02_mercado_transacciones.png) |
| **Cámara girada 90°** (el mundo es 3D) | **Mercado del reloj** · transacciones |
| ![Victoria](docs/capturas/09_victoria_puntaje_y_estrellas.png) | ![Modo DEMO](docs/capturas/11_modo_demo.png) |
| **Victoria** · puntaje y estrellas | **Modo DEMO** · el juego se juega solo |

## ✅ Lo que pide la tarea y dónde está

| Requisito | Cómo está en el juego | Código |
|---|---|---|
| **Eventos** | Bus de eventos con 26 señales (flor abierta, golpe, compra, evento del nivel…). Cada intento trae un **evento aleatorio**: Brisa del desierto (nubes que quitan la sombra), Día veloz, Lluvia de ventajas, Tesoro de arena o Enemigos inquietos. | `scripts/autoload/eventos.gd`, `scripts/nivel.gd` |
| **Comportamientos** | **Destello**: patrulla y se da la vuelta al chocar. **Serpiente**: deambula, persigue con A* (`AStarGrid2D`) y huye de la sombra. **Lagartija**: vigila, se prepara, embiste en línea recta, se cansa y regresa a su puesto. **Piloto automático** de la demo. | `scripts/actores/*.gd`, `scripts/piloto.gd` |
| **Transacciones** | **Mercado del reloj**: comprar con monedas de sol. Cada compra valida el saldo, descuenta, entrega, queda en el **historial** (folio, fecha, monto y saldo) y se guarda; si el guardado falla, se revierte. Al ganar, las monedas se depositan como ingreso. | `scripts/autoload/juego.gd`, `scripts/mercado.gd` |
| **Acciones** | Caminar, saltar, estirarse, mover el sol, girar la cámara, cámara alta, pausar, reiniciar. Acciones del `InputMap` (teclado y control). | `scripts/actores/gno.gd`, `juego.gd` |
| **Colisiones** | `CharacterBody3D` contra `StaticBody3D` (muros, plantas, rocas, puertas). `Area3D` para monedas, cofre, relojes, ventajas, salida y el choque con enemigos. Capas: 1 mundo, 2 jugador, 3 enemigos. | `scripts/mundo/mundo.gd`, `scripts/actores/enemigo.gd` |
| **Puntaje** | Flor 100, destello 50, serpiente 75, lagartija 100, moneda 10, ventaja 50, golpe −50. Bonos al ganar (corazones, arena, rapidez, reto), multiplicador del evento, **1 a 3 estrellas** y récord por nivel. | `scripts/logica/puntaje.gd` |
| **Oportunidades / vidas** | **3 corazones** por nivel y **3 oportunidades** por partida. Perder (sin corazones, sin arena o de noche) cuesta una oportunidad; con 0 se acaba la partida. Se pueden comprar corazón extra y oportunidad extra. | `scripts/nivel.gd`, `juego.gd` |
| **Demo (animatronic)** | **Modo DEMO**: el juego se juega solo (piloto automático con A*). Se abre con *Ver la demo* o solo, tras 25 s sin tocar nada en el menú. | `scripts/piloto.gd`, `scripts/menu.gd` |

## 🧪 Pruebas

```
Godot_v4.7.2-stable_win64_console.exe --headless --path . -- --pruebas
```

Corre **88 pruebas** (unitarias y de integración con el juego real) y deja el resultado en
[`pruebas/resultados.md`](pruebas/resultados.md). Las capturas se regeneran con `-- --capturas` (con ventana).

## 🎬 Videos del portafolio

- **Video de cada integrante** (su propia partida): cada quien corre
  [`herramientas/Grabar mi partida.bat`](herramientas/Grabar%20mi%20partida.bat), escribe su nombre, **juega** y al
  cerrar la ventana queda su MP4 con su nombre en una esquina, en `build/video/partida_<nombre>.mp4`.
- **Video general del equipo** (recorrido con narración de la beta):
  ```
  python herramientas/armar_video.py
  ```
  Graba el juego real (modo Movie Maker) con presentación, menú, DEMO, nivel 1, victoria, enemigos y colisiones,
  Mercado del reloj, pruebas y **créditos del equipo con fotos y nombres**. Deja
  `build/video/HoraDorada_Beta_video.mp4`. Necesita ffmpeg.

## 📦 Empaque y versiones

- **Carátula / diseño de empaque:** [`docs/caratula_frontal.png`](docs/caratula_frontal.png) (portada) y
  [`docs/caratula_horizontal.png`](docs/caratula_horizontal.png) (banner).
- **Regenerar los ejecutables** (Windows + Web): [`herramientas/exportar_todo.bat`](herramientas/exportar_todo.bat).
- **Cambios de cada versión:** ver [`CHANGELOG.md`](CHANGELOG.md).

## 📂 Estructura

```
escenas/          menu.tscn, nivel.tscn, mercado.tscn
scripts/
  autoload/       eventos.gd (bus), juego.gd (estado, tienda, guardado), sonido.gd
  logica/         sombras.gd, puntaje.gd, niveles.gd
  mundo/          mundo.gd (arma el desierto 3D), efectos.gd
  actores/        gno.gd, enemigo.gd, destello.gd, serpiente.gd, lagartija.gd
  ui/             tema.gd, hud.gd
  nivel.gd, menu.gd, mercado.gd, piloto.gd
assets/           sprites, audio, fuente y equipo/ (fotos del equipo)
pruebas/          pruebas.gd y resultados
herramientas/     exportar_todo.bat, Grabar mi partida.bat, armar_video.py, ...
docs/             manual, reporte de pruebas, portafolio, carátulas y capturas
build/            HoraDorada.exe  ·  web/index.html
```

## 🎨 Créditos

Equipo (UTH · IDGS 8-2): **Joel Armando Ibarra Rubalcava** · **Jorge Humberto Martínez Delgado**.
Arte, música y efectos: **Ninja Adventure Asset Pack** (Pixel-boy y AAA, CC0). Detalle en
[`assets/CREDITOS.md`](assets/CREDITOS.md). Las fotos del equipo (menú → *Créditos*) están en `assets/equipo/`.
