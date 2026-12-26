---
description: Crea guion y video didáctico MP4 desde datos/simulación real (Profesor)
agent: profesor
---

Crea un video didáctico de $ARGUMENTS en `temas/<slug>/video/`:

1. Escribe `guion.md`: escenas cortas (intro, idea central, desarrollo, ejemplo/demostración visual, cierre), qué se ve y qué texto aparece en pantalla.
2. Genera la animación desde datos reales (simulación ejecutada; Matplotlib + frames + FFmpeg, o animación HTML/Canvas capturada si hace falta). Guarda el script generador en `video/`.
3. Renderiza `temas/<slug>/video/<slug>.mp4` (H.264, yuv420p, 1080p o 720p, 24–30 fps) con rótulos claros. Voz en off solo si hay TTS disponible; si no, video mudo con texto y ecuaciones en pantalla.
4. Verifica con `ffprobe` duración, resolución, códec y que el archivo no esté vacío. Limpia frames temporales.

Explica qué contiene el video y qué se comprobó. Actualiza el README del tema y `temas/README.md` si es nuevo.
