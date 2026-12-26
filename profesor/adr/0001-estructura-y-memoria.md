# ADR-0001 — Estructura del repo y sistema de memoria

- **Fecha:** 2026-12-26
- **Estado:** aceptado

## Contexto

El repo `~/Projects/aprender` es un laboratorio personal de aprendizaje multidisciplinar (matemáticas, ciencias, física, simulación, inglés y chino) y necesita que el agente Profesor mantener contexto, personalidad y memoria entre sesiones sin depender de plugins externos.

## Decisión

- Cada tema vive en `temas/<slug>/` con solo las carpetas necesarias (`README.md`, `simulacion/`, `figuras/`, `presentacion/`, `video/`, `ejercicios/`) y se registra en `temas/README.md`.
- La personalidad y la memoria viven en `profesor/`:
  - `SOUL.md` (personalidad y estilo docente),
  - `CONTEXTO.md` (perfil, objetivos y niveles),
  - `PREFERENCIAS.md` (preferencias estables),
  - `MEMORIA.md` (hechos duraderos),
  - `IDIOMAS.md` (progreso de inglés y chino),
  - `HISTORIAL.md` (registro cronológico de sesiones, solo se lee la cola),
  - `adr/` (decisiones estables).
- `opencode.jsonc` carga automáticamente `AGENTS.md`, `SOUL.md`, `CONTEXTO.md`, `PREFERENCIAS.md`, `MEMORIA.md` e `IDIOMAS.md` vía `instructions`; `HISTORIAL.md` no se carga entero para no inflar el contexto.
- Profesor actualiza estos archivos tras sesiones sustantivas (ver `AGENTS.md`).

## Consecuencias

- Contexto estable y barato en tokens; el historial crece fuera del prompt.
- Los archivos deben mantenerse cortos y sin duplicados; el agente consolida en lugar de acumular.
- El agente es global (`~/.config/opencode/agents/profesor.md`), pero su contexto por defecto es este repo.

## Alternativas consideradas

- MCP de memoria/persistencia: descartado por ahora (coste de esquemas y dependencia externa); los archivos versionados son inspeccionables y portables.
- Un plugin que inyecte memoria dinámicamente: innecesario mientras `instructions` baste.
