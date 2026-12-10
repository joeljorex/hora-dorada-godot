# -*- coding: utf-8 -*-
"""Genera el Portafolio de evidencias FINAL en Word:
     docs/HoraDorada_Portafolio_final.docx
Incluye portada (materia, docente, equipo), carátula, capturas y créditos.
Uso:  python herramientas/generar_portafolio_final.py
Requiere python-docx (ya instalado)."""
import os
from docx import Document
from docx.shared import Pt, Cm, RGBColor
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.enum.table import WD_TABLE_ALIGNMENT
from docx.oxml.ns import qn
from docx.oxml import OxmlElement

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DOCS = os.path.join(RAIZ, "docs")
CAP = os.path.join(DOCS, "capturas")
SALIDA = os.path.join(DOCS, "HoraDorada_Portafolio_final.docx")

MATERIA = "Desarrollo de Video Juegos"
DOCENTE = "Ivan Rogelio Chenoweth Chenoweth"
GRUPO = "Universidad Tecnológica de Hermosillo (UTH) · IDGS 8-2"
EQUIPO = ["Joel Armando Ibarra Rubalcava", "Jorge Humberto Martínez Delgado"]
VERSION = "1.0.0 (final)"
REPO = "https://github.com/joeljorex/hora-dorada-godot"
WEB = "https://joeljorex.github.io/hora-dorada-godot/"

CAFE = RGBColor(0x5A, 0x2F, 0x1A)
DORADO = RGBColor(0xB8, 0x7A, 0x1E)
GRIS = RGBColor(0x44, 0x44, 0x44)


def img(*partes):
    return os.path.join(*partes)


def set_cell_bg(cell, hexcolor):
    tcPr = cell._tc.get_or_add_tcPr()
    shd = OxmlElement("w:shd")
    shd.set(qn("w:val"), "clear")
    shd.set(qn("w:fill"), hexcolor)
    tcPr.append(shd)


def p(doc, texto="", size=11, bold=False, italic=False, color=None, align=None, space_after=6):
    par = doc.add_paragraph()
    run = par.add_run(texto)
    run.font.size = Pt(size)
    run.bold = bold
    run.italic = italic
    if color is not None:
        run.font.color.rgb = color
    if align is not None:
        par.alignment = align
    par.paragraph_format.space_after = Pt(space_after)
    return par


def h(doc, texto, nivel=1):
    enc = doc.add_heading(texto, level=nivel)
    for run in enc.runs:
        run.font.color.rgb = CAFE if nivel == 1 else DORADO
    return enc


def foto_par(doc, ruta, ancho_cm, align=WD_ALIGN_PARAGRAPH.CENTER):
    if not os.path.exists(ruta):
        p(doc, "[falta imagen: %s]" % os.path.basename(ruta), italic=True, color=GRIS)
        return
    par = doc.add_paragraph()
    par.alignment = align
    par.add_run().add_picture(ruta, width=Cm(ancho_cm))


def galeria(doc, pares):
    """pares: lista de (ruta, pie). Las acomoda de 2 en 2 en una tabla."""
    for i in range(0, len(pares), 2):
        fila = pares[i:i + 2]
        t = doc.add_table(rows=2, cols=len(fila))
        t.alignment = WD_TABLE_ALIGNMENT.CENTER
        for j, (ruta, pie) in enumerate(fila):
            celda = t.cell(0, j)
            cp = celda.paragraphs[0]
            cp.alignment = WD_ALIGN_PARAGRAPH.CENTER
            if os.path.exists(ruta):
                cp.add_run().add_picture(ruta, width=Cm(7.6))
            else:
                cp.add_run("[falta %s]" % os.path.basename(ruta)).italic = True
            cpie = t.cell(1, j).paragraphs[0]
            cpie.alignment = WD_ALIGN_PARAGRAPH.CENTER
            r = cpie.add_run(pie)
            r.font.size = Pt(9)
            r.font.color.rgb = GRIS
        doc.add_paragraph()


def tabla_kv(doc, filas):
    t = doc.add_table(rows=0, cols=2)
    t.style = "Light Grid Accent 1"
    for k, v in filas:
        row = t.add_row().cells
        rk = row[0].paragraphs[0].add_run(k)
        rk.bold = True
        rk.font.size = Pt(10)
        rv = row[1].paragraphs[0].add_run(v)
        rv.font.size = Pt(10)
    return t


def construir():
    doc = Document()
    for s in doc.sections:
        s.top_margin = Cm(2); s.bottom_margin = Cm(2)
        s.left_margin = Cm(2.2); s.right_margin = Cm(2.2)
    base = doc.styles["Normal"]
    base.font.name = "Calibri"; base.font.size = Pt(11)

    # ---------- PORTADA ----------
    p(doc, GRUPO, size=12, bold=True, align=WD_ALIGN_PARAGRAPH.CENTER, color=GRIS, space_after=2)
    p(doc, MATERIA, size=14, bold=True, align=WD_ALIGN_PARAGRAPH.CENTER, color=CAFE, space_after=12)
    foto_par(doc, img(DOCS, "caratula_horizontal.png"), 16.5)
    p(doc, "HORA DORADA", size=30, bold=True, align=WD_ALIGN_PARAGRAPH.CENTER, color=DORADO, space_after=0)
    p(doc, "Portafolio de evidencias — versión final", size=13, italic=True,
      align=WD_ALIGN_PARAGRAPH.CENTER, color=GRIS, space_after=14)
    tabla_kv(doc, [
        ("Materia", MATERIA),
        ("Docente", DOCENTE),
        ("Grupo", GRUPO),
        ("Equipo", "  ·  ".join(EQUIPO)),
        ("Proyecto / caso práctico", "HORA DORADA — rompecabezas 3D (mueve el sol, mueve tu sombra)"),
        ("Versión", VERSION + " · Godot Engine 4.7.2"),
        ("Repositorio", REPO),
        ("Jugar en línea", WEB),
    ])
    doc.add_page_break()

    # ---------- 1. INSTRUCCIONES ----------
    h(doc, "1. Instrucciones de descarga / instalación / cómo jugar")
    p(doc, "Opción A — En el navegador (lo más fácil, no se instala nada):", bold=True, space_after=2)
    p(doc, "1) Entra a " + WEB + "   2) Espera a que cargue y presiona para empezar (de preferencia en Chrome o Edge, en computadora).")
    p(doc, "Opción B — Windows (ejecutable):", bold=True, space_after=2)
    p(doc, "1) Entra a la última Release del repositorio.  2) Descarga HoraDorada.exe (Windows 10/11, 64 bits).  "
           "3) Ábrelo; si sale «Windows protegió su PC»: Más información → Ejecutar de todas formas. No necesita instalar Godot.")
    p(doc, "Opción C — Desde el código (Godot 4.7):", bold=True, space_after=2)
    p(doc, "Abre project.godot en Godot y presiona F5.")
    p(doc, "Controles:", bold=True, space_after=2)
    p(doc, "WASD/flechas caminar · Q/E mover el sol · Espacio estirar la sombra · J saltar · Z/X girar la cámara · "
           "C cámara alta · Esc pausa · F11 pantalla completa. También con control de Xbox.")

    # ---------- 2. EMPAQUE ----------
    h(doc, "2. Aplicación en medio de almacenamiento y diseño de empaque")
    p(doc, "• Formato Web (HTML5): carpeta build/web/ — se copia a una USB o se publica en línea (ya está en " + WEB + ").")
    p(doc, "• Formato Windows: build/HoraDorada.exe (un solo archivo, portable).")
    p(doc, "• Diseño de empaque (carátula):", bold=True)
    galeria(doc, [
        (img(DOCS, "caratula_frontal.png"), "Portada (caja)"),
        (img(DOCS, "caratula_horizontal.png"), "Banner / key art"),
    ])
    p(doc, "Para entregar en USB/ZIP: copia HoraDorada.exe, la carpeta build/web/, este portafolio y la carátula.")

    # ---------- 3. PRINTSCREENS ----------
    h(doc, "3. Printscreens de escenas relevantes")
    p(doc, "El README del repositorio incluye la galería completa. Escenas clave:")
    galeria(doc, [
        (img(CAP, "01_menu_principal.png"), "Menú principal (fondo 3D animado)"),
        (img(CAP, "04_nivel1_sombra_abre_flor.png"), "Nivel 1: la sombra abre una flor de luna"),
        (img(CAP, "06_nivel6_serpientes_y_lagartija.png"), "Nivel 6: serpientes (A*) y lagartija"),
        (img(CAP, "07_camara_girada_90.png"), "Cámara girada 90° (el mundo es 3D)"),
        (img(CAP, "02_mercado_transacciones.png"), "Mercado del reloj (transacciones)"),
        (img(CAP, "09_victoria_puntaje_y_estrellas.png"), "Victoria: puntaje y estrellas"),
    ])

    # ---------- 4. VIDEO DE CADA INTEGRANTE ----------
    h(doc, "4. Video de cada integrante (una partida jugada)")
    p(doc, "Cada integrante graba su partida con herramientas/Grabar mi partida.bat (el video queda con su nombre en una esquina).")
    t = doc.add_table(rows=1, cols=3); t.style = "Light Grid Accent 1"
    hdr = t.rows[0].cells
    for i, txt in enumerate(["Integrante", "Archivo", "Enlace del video"]):
        r = hdr[i].paragraphs[0].add_run(txt); r.bold = True; r.font.size = Pt(10)
    for nombre, arch in [(EQUIPO[0], "build/video/partida_joel_ibarra.mp4"),
                         (EQUIPO[1], "build/video/partida_jorge_martinez.mp4")]:
        row = t.add_row().cells
        row[0].paragraphs[0].add_run(nombre).font.size = Pt(10)
        row[1].paragraphs[0].add_run(arch).font.size = Pt(10)
        row[2].paragraphs[0].add_run("(pegar enlace aquí)").font.size = Pt(10)
    p(doc, "Pendiente del equipo: grabar cada quien su partida y pegar aquí el enlace (YouTube/Drive) o adjuntar el archivo.",
      italic=True, color=GRIS)

    # ---------- 5. RELEASE FINAL ----------
    h(doc, "5. Release (tag) final y cambios desde la última revisión")
    p(doc, "Tag final: v1.0.0 → " + REPO + "/releases/tag/v1.0.0")
    p(doc, "Revisión anterior: v0.9.0-beta.")
    p(doc, "Cambios de v0.9.0-beta → v1.0.0:", bold=True, space_after=2)
    for c in ["Versión Web jugable (HTML5) publicada en GitHub Pages.",
              "Créditos con foto, nombre y rol de cada integrante (menú → Créditos).",
              "Carátula / diseño de empaque del juego.",
              "Grabador de partidas por integrante.",
              "Subida a 1.0.0; el ejecutable ahora es HoraDorada.exe; se retiró la palabra «beta»."]:
        par = doc.add_paragraph(c, style="List Bullet"); par.paragraph_format.space_after = Pt(2)
    p(doc, "Lista completa en CHANGELOG.md.", italic=True, color=GRIS)

    # ---------- 6. VIDEO EQUIPO + CREDITOS ----------
    h(doc, "6. Video general del equipo y créditos (fotos y nombres)")
    p(doc, "Video general: build/video/HoraDorada_Beta_video.mp4 (recorrido del juego con subtítulos; termina con los "
           "créditos del equipo). Se regenera con python herramientas/armar_video.py.")
    p(doc, "Créditos dentro del juego (menú → Créditos): muestran la foto, el nombre y el rol de cada integrante.")
    foto_par(doc, img(CAP, "12_creditos_equipo.png"), 15.5)
    p(doc, "Nota del equipo: reemplacen las fotos de relleno en assets/equipo/ (joel.png, jorge.png) por sus fotos reales "
           "y vuelvan a exportar con herramientas/exportar_todo.bat.", italic=True, color=GRIS)

    # ---------- 7. COMENTARIOS DE LA CLASE ----------
    h(doc, "7. Comentarios de la clase")
    p(doc, "Anoten aquí la retroalimentación de la clase / el docente durante la presentación.", italic=True, color=GRIS)
    t = doc.add_table(rows=1, cols=3); t.style = "Light Grid Accent 1"
    hdr = t.rows[0].cells
    for i, txt in enumerate(["Quién comentó", "Comentario", "Qué cambiamos / respuesta"]):
        r = hdr[i].paragraphs[0].add_run(txt); r.bold = True; r.font.size = Pt(10)
    for _ in range(4):
        t.add_row()

    # ---------- CHECKLIST ----------
    h(doc, "Checklist de la entrega final", nivel=2)
    for ok, txt in [(True, "Instrucciones de descarga / cómo jugar"),
                    (True, "App en medio de almacenamiento + diseño de empaque (Web + .exe + carátula)"),
                    (True, "README con printscreens de escenas relevantes"),
                    (False, "Video de cada integrante con su partida (lo graba el equipo)"),
                    (True, "Release (tag) final v1.0.0 + cambios desde la revisión anterior"),
                    (True, "Video general del equipo + créditos con fotos y nombres (fotos reales pendientes)"),
                    (False, "Comentarios de la clase (se llenan tras la presentación)")]:
        par = doc.add_paragraph(style="List Bullet")
        marca = par.add_run(("[x] " if ok else "[  ] ")); marca.bold = True
        par.add_run(txt)
        par.paragraph_format.space_after = Pt(2)

    doc.save(SALIDA)
    print("Generado:", SALIDA)


if __name__ == "__main__":
    construir()
