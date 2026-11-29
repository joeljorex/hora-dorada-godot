"""Graba el video de la beta con el juego real y lo deja en MP4.

1. Abre Godot en modo Movie Maker con `-- --video` (herramientas/grabador_video.gd sigue el guion del portafolio
   y escribe build/video/hora_dorada_beta.avi y build/video/marcas.json).
2. Convierte el AVI a MP4 (H.264 + AAC) con ffmpeg: build/video/HoraDorada_Beta_video.mp4
3. Borra el AVI (pesa ~470 MB) si el MP4 quedó completo.

Uso (desde la carpeta del proyecto):
  python herramientas/armar_video.py                  graba y convierte
  python herramientas/armar_video.py --solo-convertir convierte un AVI ya grabado
  python herramientas/armar_video.py --godot "C:\\ruta\\Godot_v4.7.2-stable_win64_console.exe"
Requiere ffmpeg en el PATH (winget install Gyan.FFmpeg)."""
import json, os, shutil, subprocess, sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CARPETA = os.path.join(RAIZ, "build", "video")
AVI = os.path.join(CARPETA, "hora_dorada_beta.avi")
MP4 = os.path.join(CARPETA, "HoraDorada_Beta_video.mp4")
GODOT = os.path.expanduser(r"~\Downloads\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe")


def duracion(ruta):
    r = subprocess.run(["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "csv=p=0", ruta],
                       capture_output=True, text=True)
    return float(r.stdout.strip() or 0)


def main():
    args = sys.argv[1:]
    godot = args[args.index("--godot") + 1] if "--godot" in args else os.environ.get("GODOT", GODOT)
    if not shutil.which("ffmpeg"):
        raise SystemExit("No encuentro ffmpeg. Instálalo con: winget install Gyan.FFmpeg")
    os.makedirs(CARPETA, exist_ok=True)

    if "--solo-convertir" not in args:
        if not os.path.exists(godot):
            raise SystemExit("No encuentro Godot en %s. Pásalo con --godot." % godot)
        print("Grabando con Godot (se abre una ventana; tarda 1 a 2 minutos)...")
        subprocess.run([godot, "--path", RAIZ, "--resolution", "1280x720", "--fixed-fps", "30",
                        "--write-movie", AVI, "--", "--video"], check=True)
    if not os.path.exists(AVI):
        raise SystemExit("No hay AVI en %s." % AVI)

    print("Convirtiendo a MP4...")
    subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", AVI, "-c:v", "libx264", "-preset", "medium", "-crf", "20",
                    "-pix_fmt", "yuv420p", "-c:a", "aac", "-b:a", "160k", "-movflags", "+faststart", MP4], check=True)
    d_avi, d_mp4 = duracion(AVI), duracion(MP4)
    if abs(d_avi - d_mp4) > 0.5:
        raise SystemExit("El MP4 dura %.1f s y el AVI %.1f s; se deja el AVI para revisar." % (d_mp4, d_avi))
    os.remove(AVI)

    marcas = os.path.join(CARPETA, "marcas.json")
    if os.path.exists(marcas):
        # docs/video_marcas.json: los minutos de cada parte, para la sección 8 del portafolio
        shutil.copyfile(marcas, os.path.join(RAIZ, "docs", "video_marcas.json"))
        with open(marcas, encoding="utf-8") as f:
            for seg, texto in json.load(f)["marcas"]:
                print("  %d:%02d  %s" % (int(seg) // 60, int(seg) % 60, texto))
    print("Listo: %s (%.0f s, %.1f MB)" % (MP4, d_mp4, os.path.getsize(MP4) / 1048576))


if __name__ == "__main__":
    main()
