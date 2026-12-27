import os
import sys
import time
import subprocess
import threading
import http.server
import socketserver
from pathlib import Path
from playwright.sync_api import sync_playwright

BASE_DIR = Path(__file__).resolve().parent.parent
ATLAS_DIR = BASE_DIR / "docs" / "atlas-secas-rj"
WEB_DIR = ATLAS_DIR
TEMP_DIR = ATLAS_DIR / "_temp_video"
TEMP_DIR.mkdir(parents=True, exist_ok=True)

INTRO_HTML = ATLAS_DIR / "apresentacao_intro.html"
IMAGE_PNG = ATLAS_DIR / "apresentacao_spei_rj.png"
FINAL_VIDEO_MP4 = ATLAS_DIR / "video_apresentacao_spei_rj.mp4"

class QuietHandler(http.server.SimpleHTTPRequestHandler):
    def log_message(self, format, *args):
        pass

def start_server(port=8092):
    handler = lambda *args, **kwargs: QuietHandler(*args, directory=str(WEB_DIR), **kwargs)
    httpd = socketserver.TCPServer(("127.0.0.1", port), handler)
    t = threading.Thread(target=httpd.serve_forever, daemon=True)
    t.start()
    return httpd

def generate_intro_image(playwright):
    print("-> Gerando imagem de apresentação inicial em alta definição (1920x1080)...")
    browser = playwright.chromium.launch(channel="chrome", headless=True)
    page = browser.new_page(viewport={"width": 1920, "height": 1080}, device_scale_factor=1)
    page.goto(INTRO_HTML.as_uri())
    page.wait_for_timeout(1000)
    page.screenshot(path=str(IMAGE_PNG), full_page=False)
    browser.close()
    print(f"-> Imagem de apresentação salva em: {IMAGE_PNG}")

def record_app_flow(playwright, port=8092):
    print("-> Iniciando gravação do app com Playwright...")
    video_dir = TEMP_DIR / "raw_video"
    video_dir.mkdir(parents=True, exist_ok=True)

    browser = playwright.chromium.launch(channel="chrome", headless=True)
    context = browser.new_context(
        viewport={"width": 1920, "height": 1080},
        record_video_dir=str(video_dir),
        record_video_size={"width": 1920, "height": 1080}
    )

    page = context.new_page()
    page.goto(f"http://127.0.0.1:{port}/index.html")

    # Espera inicial para carregar Leaflet, geojson e dados
    print("   Aguardando carregamento dos dados e malha...")
    page.wait_for_timeout(2500)

    # =========================================================================
    # PARTE 1: PÁGINA PRINCIPAL (18 SEGUNDOS)
    # Com Play tocando e rolando para baixo
    # =========================================================================
    print("   [Aba 1] Explorador Orbital: Iniciando reprodução com botão Play...")
    # Clica no botão de play
    page.click("#btnPlay")
    
    # 6 segundos vendo o mapa com o tempo correndo
    page.wait_for_timeout(6000)

    print("   [Aba 1] Rolando suavemente para baixo para mostrar analytics e séries temporais...")
    # Rola suavemente para baixo para exibir KPIs e gráficos
    page.evaluate("""
        window.scrollTo({
            top: 650,
            behavior: 'smooth'
        });
    """)
    # 7 segundos observando o gráfico e dados atualizando
    page.wait_for_timeout(7000)

    print("   [Aba 1] Rolando de volta para o mapa...")
    page.evaluate("""
        window.scrollTo({
            top: 0,
            behavior: 'smooth'
        });
    """)
    # 5 segundos observando o mapa até completar os 18s
    page.wait_for_timeout(5000)

    # Pausa o play
    print("   [Aba 1] Pausando reprodução...")
    page.click("#btnPlay")
    page.wait_for_timeout(500)

    # =========================================================================
    # PARTE 2: SEGUNDA ABA - METODOLOGIA & VULNERABILIDADES (7 SEGUNDOS)
    # =========================================================================
    print("   [Aba 2] Metodologia & Vulnerabilidades (7 segundos)...")
    page.click('button[data-tab="tab-methodology"]')
    page.evaluate("window.scrollTo({ top: 0, behavior: 'instant' });")
    page.wait_for_timeout(3000)

    # Rola para mostrar as equações e matrizes
    print("   [Aba 2] Rolando pela metodologia...")
    page.evaluate("""
        window.scrollTo({
            top: 500,
            behavior: 'smooth'
        });
    """)
    page.wait_for_timeout(4000)

    # =========================================================================
    # PARTE 3: TERCEIRA ABA - SOBRE & DADOS (5 SEGUNDOS)
    # =========================================================================
    print("   [Aba 3] Sobre & Dados (5 segundos)...")
    page.click('button[data-tab="tab-about"]')
    page.evaluate("window.scrollTo({ top: 0, behavior: 'instant' });")
    page.wait_for_timeout(5000)

    # Finaliza contexto para salvar o vídeo
    print("   Fechando navegador e finalizando gravação...")
    page.close()
    context.close()
    browser.close()

    # Pega o arquivo gravado (.webm)
    raw_files = list(video_dir.glob("*.webm"))
    if not raw_files:
        raise RuntimeError("Nenhum arquivo de vídeo foi gravado!")
    
    raw_video = raw_files[-1]
    print(f"-> Vídeo bruto capturado: {raw_video}")
    return raw_video

def compose_final_video(raw_video_path):
    print("-> Compondo vídeo final com imagem de apresentação, transições e fades via ffmpeg...")
    
    intro_clip = TEMP_DIR / "intro_clip.mp4"
    app_clip = TEMP_DIR / "app_clip.mp4"

    # 1. Gerar clipe de 3.5 segundos da imagem de apresentação com fade-in suave de 0.8s
    # e corte limpo
    intro_cmd = [
        "ffmpeg", "-y",
        "-loop", "1",
        "-i", str(IMAGE_PNG),
        "-t", "3.5",
        "-vf", "scale=1920:1080:force_original_aspect_ratio=decrease,pad=1920:1080:(ow-iw)/2:(oh-ih)/2,format=yuv420p,fade=t=in:st=0:d=0.8",
        "-c:v", "libx264",
        "-preset", "fast",
        "-crf", "18",
        "-r", "30",
        str(intro_clip)
    ]
    subprocess.run(intro_cmd, check=True)
    print("-> Clipe de introdução gerado com sucesso.")

    # 2. Processar o vídeo do app: normalizar para 30fps 1920x1080
    app_cmd = [
        "ffmpeg", "-y",
        "-i", str(raw_video_path),
        "-vf", "scale=1920:1080:force_original_aspect_ratio=decrease,pad=1920:1080:(ow-iw)/2:(oh-ih)/2,format=yuv420p",
        "-c:v", "libx264",
        "-preset", "fast",
        "-crf", "18",
        "-r", "30",
        str(app_clip)
    ]
    subprocess.run(app_cmd, check=True)
    print("-> Clipe do app normalizado.")

    # 3. Concatenar Intro + App e aplicar fade-out final de 1s para preto
    # Duração total aproximada: 3.5s + ~30.5s = ~34.0s
    concat_list = TEMP_DIR / "concat.txt"
    with open(concat_list, "w", encoding="utf-8") as f:
        f.write(f"file '{intro_clip.resolve().as_posix()}'\n")
        f.write(f"file '{app_clip.resolve().as_posix()}'\n")

    # Primeiro concatena
    temp_combined = TEMP_DIR / "temp_combined.mp4"
    concat_cmd = [
        "ffmpeg", "-y",
        "-f", "concat",
        "-safe", "0",
        "-i", str(concat_list),
        "-c", "copy",
        str(temp_combined)
    ]
    subprocess.run(concat_cmd, check=True)

    # Obtém a duração exata do combined
    probe_cmd = [
        "ffprobe", "-v", "error",
        "-show_entries", "format=duration",
        "-of", "default=noprint_wrappers=1:nokey=1",
        str(temp_combined)
    ]
    res = subprocess.run(probe_cmd, capture_output=True, text=True, check=True)
    total_duration = float(res.stdout.strip())
    fade_out_start = max(0, total_duration - 1.0)

    print(f"-> Duração total do vídeo: {total_duration:.2f}s (Fade-out iniciando aos {fade_out_start:.2f}s)")

    # Aplica fade out final para preto
    final_cmd = [
        "ffmpeg", "-y",
        "-i", str(temp_combined),
        "-vf", f"fade=t=out:st={fade_out_start:.2f}:d=1.0",
        "-c:v", "libx264",
        "-preset", "medium",
        "-crf", "18",
        "-movflags", "+faststart",
        str(FINAL_VIDEO_MP4)
    ]
    subprocess.run(final_cmd, check=True)
    print(f"-> Vídeo final concluído e salvo em:\n   {FINAL_VIDEO_MP4}")

def main():
    print("=== INICIANDO GRAVAÇÃO DO VÍDEO DO SPEI RJ ===")
    PORT = 8092
    server = start_server(PORT)
    print(f"-> Servidor HTTP ativo em http://127.0.0.1:{PORT}")

    with sync_playwright() as p:
        generate_intro_image(p)
        raw_video = record_app_flow(p, PORT)

    server.shutdown()
    compose_final_video(raw_video)
    print("=== PROCESSO FINALIZADO COM SUCESSO! ===")

if __name__ == "__main__":
    main()
