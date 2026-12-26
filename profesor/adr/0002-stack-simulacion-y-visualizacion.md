# ADR-0002 — Stack de simulación, visualización y video

- **Fecha:** 2026-12-26
- **Estado:** aceptado

## Contexto

Las simulaciones deben ser reales, ejecutadas y validadas, y deben poder producir figuras, presentaciones y videos sin montar una infraestructura pesada.

## Decisión

- **Python con `uv`** como base (`pyproject.toml` + `uv.lock`): NumPy, SciPy, SymPy, Matplotlib y Pillow. Ejecutar con `uv run python ...`; dependencias nuevas con `uv add`.
- **Otros lenguajes según el caso**: JS/TS (Bun/Node) para visualización interactiva Canvas/WebGL; Go, Rust o C para cómputo intensivo; FFmpeg/ffprobe para video.
- **Presentaciones**: HTML autocontenido con `plantillas/presentacion/index.html` (MathJax por CDN para LaTeX). PDF opcional si se requiere.
- **Video**: animación generada desde datos reales con Matplotlib + FFmpeg (script reproducible en `video/`); Manim solo como extra opcional (`uv sync --extra video`), no como dependencia base.
- **Validación obligatoria**: comparación analítica cuando exista, invariantes, convergencia o límites; verificar los artefactos generados.

## Consecuencias

- Entorno reproducible y ligero; las fuentes pesadas (Manim/LaTeX) quedan fuera por defecto.
- Las presentaciones dependen de red para MathJax si no se incrusta; se puede hacer offline más adelante si hace falta.
- Los videos requieren FFmpeg del sistema (ya instalado).

## Alternativas consideradas

- Jupyter/Marimo como formato principal: descartado; scripts reproducibles y versionables son preferibles.
- Manim por defecto: pesado en dependencias de sistema; se usa solo cuando el video lo justifica.
