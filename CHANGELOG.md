# Changelog

Todas las fechas en UTC. Formato inspirado en [Keep a Changelog](https://keepachangelog.com/).

## [0.2.0] - 2026-12-26

### Añadido
- Agente global `profesor` (OpenCode V2): profesor multi-materia de matemáticas, física, ciencias, ingeniería e idiomas (inglés y chino), con personalidad (`SOUL.md`) y memoria persistente en el repo.
- Enseñanza de IA: conceptos internos (`/ia`) y fichas verificadas de modelos (`/modelo`) con especificaciones, versiones, mejoras, benchmarks y bondades usando fuentes oficiales.
- Comandos del repo: `/explicar`, `/demostrar`, `/simular`, `/visualizar`, `/presentacion`, `/video`, `/practicar`, `/idioma`, `/modelo`, `/ia`, `/cerrar`.
- Sistema de memoria/contexto en `profesor/`: `CONTEXTO.md`, `PREFERENCIAS.md`, `MEMORIA.md`, `IDIOMAS.md`, `HISTORIAL.md` y ADR en `profesor/adr/`.
- Entorno reproducible con `uv`: NumPy, SciPy, SymPy, Matplotlib y Pillow; verificación con `scripts/verificar-entorno.py`.
- Plantillas de tema, presentación HTML con MathJax y ficha de modelo de IA.
- Instalador `install.sh` e instrucciones para OpenCode; los datos personales quedan fuera de Git.
