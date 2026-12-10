"""Graba la partida REAL de un integrante y la deja en MP4 con su nombre en una esquina.

Usa el modo Movie Maker de Godot: se abre el juego, la persona JUEGA normal
(no es piloto automatico), y al cerrar la ventana se guarda el video limpio.

Uso (desde la carpeta del proyecto):
  python herramientas/grabar_partida.py "Joel Ibarra"
  python herramientas/grabar_partida.py "Jorge Martinez" --godot "C:\\ruta\\Godot...console.exe"
  python herramientas/grabar_partida.py "Joel" --solo-convertir   (convierte un AVI ya grabado)

Requiere ffmpeg en el PATH (winget install Gyan.FFmpeg).
Lo mas comodo: usar  herramientas\\Grabar mi partida.bat  (pregunta el nombre).
"""
import os, re, shutil, subprocess, sys, unicodedata

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CARPETA = os.path.join(RAIZ, "build", "video")
GODOT = os.path.expanduser(r"~\Downloads\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe")
FUENTE = r"C:/Windows/Fonts/segoeuib.ttf"


def slug(texto):
    t = unicodedata.normalize("NFKD", texto).encode("ascii", "ignore").decode()
    t = re.sub(r"[^A-Za-z0-9]+", "_", t).strip("_").lower()
    return t or "jugador"


def main():
    args = [a for a in sys.argv[1:]]
    godot = GODOT
    if "--godot" in args:
        i = args.index("--godot"); godot = args[i + 1]; del args[i:i + 2]
    solo_conv = "--solo-convertir" in args
    if solo_conv:
        args.remove("--solo-convertir")
    nombre = args[0] if args else input("Nombre o iniciales del jugador: ").strip()
    if not nombre:
        raise SystemExit("Falta el nombre del jugador.")

    if not shutil.which("ffmpeg"):
        raise SystemExit("No encuentro ffmpeg. Instalalo con: winget install Gyan.FFmpeg")
    os.makedirs(CARPETA, exist_ok=True)
    base = slug(nombre)
    avi = os.path.join(CARPETA, "partida_%s.avi" % base)
    mp4 = os.path.join(CARPETA, "partida_%s.mp4" % base)

    if not solo_conv:
        if not os.path.exists(godot):
            raise SystemExit("No encuentro Godot en %s. Pasalo con --godot." % godot)
        print("=" * 60)
        print(" GRABANDO LA PARTIDA DE:", nombre)
        print(" Se abre el juego. JUEGA normal una partida.")
        print(" Cuando termines, CIERRA la ventana (o menu -> Salir).")
        print(" El video se guarda y se convierte solo al cerrar.")
        print("=" * 60)
        subprocess.run([godot, "--path", RAIZ, "--resolution", "1280x720",
                        "--fixed-fps", "30", "--write-movie", avi], check=True)

    if not os.path.exists(avi):
        raise SystemExit("No se genero el video (%s)." % avi)

    # Etiqueta con el nombre en la esquina inferior derecha.
    etiqueta = nombre.replace("\\", "").replace(":", " ").replace("'", "")
    vf = ("drawtext=fontfile='%s':text='%s':x=w-tw-24:y=h-th-24:fontsize=30:"
          "fontcolor=white:box=1:boxcolor=0x3b1f12@0.75:boxborderw=12"
          % (FUENTE.replace(":", "\\:"), etiqueta))
    cmd = ["ffmpeg", "-v", "error", "-y", "-i", avi, "-vf", vf,
           "-c:v", "libx264", "-preset", "medium", "-crf", "20",
           "-pix_fmt", "yuv420p", "-c:a", "aac", "-b:a", "160k", mp4]
    print("Convirtiendo a MP4 con la etiqueta del jugador...")
    r = subprocess.run(cmd)
    if r.returncode != 0:
        # Sin etiqueta, por si falla la fuente.
        print("La etiqueta fallo; convierto sin etiqueta.")
        subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", avi, "-c:v", "libx264",
                        "-preset", "medium", "-crf", "20", "-pix_fmt", "yuv420p",
                        "-c:a", "aac", "-b:a", "160k", mp4], check=True)

    if os.path.exists(mp4) and os.path.getsize(mp4) > 0:
        os.remove(avi)
        print("\nListo:", mp4)
    else:
        print("\nQuedo el AVI sin convertir:", avi)


if __name__ == "__main__":
    main()
