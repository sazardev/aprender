# AGENTS.md — aprender

## Qué es

Laboratorio personal de aprendizaje: matemáticas, física, ciencias, estadística, computación, IA y modelos de IA, ingeniería e idiomas (inglés y chino mandarín). Aquí viven las notas de estudio, demostraciones, simulaciones reales, fichas de modelos de IA, figuras, presentaciones, videos y el material de idiomas. El agente por defecto es `profesor` (global, definido en `~/.config/opencode/agents/profesor.md`).

## Estructura

- `temas/<slug>/`: un directorio por tema (slug en kebab-case). Solo las carpetas necesarias:
  - `README.md`: notas guía del tema (creado desde `plantillas/tema/README.md`).
  - `simulacion/`: código reproducible que simula el modelo.
  - `figuras/`: PNG/SVG generados.
  - `presentacion/`: HTML de diapositivas (base en `plantillas/presentacion/index.html`).
  - `video/`: `guion.md`, script de render y salida `.mp4`.
  - `ejercicios/`: problemas, pistas y soluciones.
- `temas/ingles/` y `temas/chino/`: material de idiomas (notas, ejercicios, audios si hay TTS).
- `temas/ia/`: índice y material de IA (`modelos/<slug>/README.md` y `conceptos/<slug>/README.md`).
- `profesor/`: personalidad y memoria persistente de Profesor (ver abajo). Los archivos personales (`CONTEXTO.md`, `PREFERENCIAS.md`, `MEMORIA.md`, `IDIOMAS.md`, `HISTORIAL.md`) están en `.gitignore`; los genéricos iniciales viven en `plantillas/profesor/`.
- `agent/profesor.md`: fuente del agente global; `install.sh` lo instala en `~/.config/opencode/agents/profesor.md` y prepara los archivos personales.
- `temas/README.md`: índice de temas (actualízalo al crear o terminar uno).
- `plantillas/`: esqueletos de tema y de presentación.
- `scripts/verificar-entorno.py`: comprueba librerías y herramientas disponibles.
- `.opencode/commands/`: comandos `/explicar`, `/demostrar`, `/simular`, `/visualizar`, `/presentacion`, `/video`, `/practicar`, `/idioma`, `/modelo`, `/ia`, `/cerrar`.

## Contexto y memoria de Profesor

`opencode.jsonc` carga en cada sesión `AGENTS.md`, `profesor/SOUL.md`, `profesor/CONTEXTO.md`, `profesor/PREFERENCIAS.md`, `profesor/MEMORIA.md` y `profesor/IDIOMAS.md`. `profesor/HISTORIAL.md` no se carga entero: se consulta su cola cuando hace falta retomar algo.

- `SOUL.md`: personalidad y estilo docente. Solo se cambia si el alumno lo pide.
- `CONTEXTO.md`: perfil, objetivos y niveles por materia (incluye inglés CEFR y chino HSK). Actualizar solo con datos confirmados; lo demás queda “por confirmar”.
- `PREFERENCIAS.md`: preferencias estables, con fecha y origen. No registrar gustos pasajeros.
- `MEMORIA.md`: hechos duraderos (objetivos, proyectos, intereses, acuerdos). Sin duplicados ni secretos.
- `IDIOMAS.md`: estado de inglés y chino, errores recurrentes y vocabulario en repaso.
- `HISTORIAL.md`: registro cronológico; añadir al final una entrada breve tras cada duda, tema o práctica sustantiva:

  ```markdown
  ## AAAA-MM-DD — Título breve
  - **Tema:** slug o asunto
  - **Se hizo:** qué se explicó, demostró, simuló o practicó
  - **Dudas clave / hallazgos:** lo esencial
  - **Progreso / próximos pasos:** qué quedó claro y qué sigue
  ```

- `profesor/adr/`: decisiones estables del repo, stack o metodología. Un archivo por decisión (`NNNN-titulo-corto.md`), actualizar el índice `adr/README.md` y usar la plantilla que incluye.
- Estos archivos se cargan cada sesión: mantenerlos cortos y consolidar en vez de acumular. Nunca guardar secretos.
- Presupuesto orientativo: `CONTEXTO.md`, `PREFERENCIAS.md` e `IDIOMAS.md` ≤ 60 líneas cada uno; `MEMORIA.md` ≤ 50 líneas. Si un archivo crece de más, condensa lo obsoleto o duplicado antes de añadir. Cada hecho vive en un solo archivo (preferencia → `PREFERENCIAS.md`; dato biográfico/objetivo → `CONTEXTO.md`/`MEMORIA.md`); no repetir entre ellos.
- `HISTORIAL.md` puede crecer (no se carga automáticamente); si se vuelve muy largo, resume las entradas antiguas en un apartado de síntesis. Los ADR no se cargan automáticamente.
- El comando `/cerrar` fuerza la consolidación de la sesión en estos archivos.

## Entorno y comandos

- Python: usa **`uv`** desde la raíz del repo. Dependencias declaradas en `pyproject.toml` (NumPy, SciPy, SymPy, Matplotlib, Pillow). No instales paquetes globales: `uv sync` o `uv run ...` y `uv add ...` si de verdad hace falta una dependencia nueva (deja que `uv` regenere `uv.lock`; no lo edites a mano).
- Ejecutar una simulación: `uv run python temas/<slug>/simulacion/<script>.py` (o `uv run --with <paquete> ...` para algo puntual).
- Otros lenguajes disponibles: Node/Bun/TypeScript, Go, Rust, C (gcc/clang), FFmpeg/ffprobe. Elige el que mejor sirva al problema; no hace falta usar varios.
- Comprobación de entorno: `uv run python scripts/verificar-entorno.py`.
- No hay suite de tests: la verificación de un tema es ejecutar su código y comprobar que los resultados son correctos (analítica, invariantes, convergencia) y que las figuras/videos existen y son legibles. Si produces código no trivial, añade asserts o una comprobación al final del script.

## Convenciones

- **Simulaciones reales**: el código parte del modelo (ecuaciones/leyes y parámetros con unidades), se ejecuta de verdad y se valida. Prohibido inventar datos o figuras. Semilla fija si hay aleatoriedad; explica error y método numérico.
- **Fórmulas** en LaTeX (`$...$` / `$$...$$`); **código** en bloques con lenguaje.
- **Fichas de modelos de IA**: `temas/ia/modelos/<slug>/README.md` desde `plantillas/modelo-ia/README.md`; verifica versión y datos con fuentes oficiales (model/system card, paper, docs, notas de versión, benchmarks originales) y anota URL + fecha de consulta. Separa hecho verificado, dato de terceros e inferencia; nunca inventes especificaciones ni resultados. Actualiza `temas/ia/README.md`.
- **Temas**: crea `temas/<slug>/` solo cuando aporte; actualiza `temas/README.md`; no dupliques temas existentes (revisa el índice antes).
- **Nombres**: `figuras/<slug>-<descripcion>.png|svg`; `simulacion/` scripts claros; video final `video/<slug>.mp4` con su `guion.md` y su script de generación.
- **Limpieza**: no dejes frames temporales ni archivos enormes; ignora lo que marque `.gitignore`. Los videos y figuras finales sí pueden quedarse.
- **Git**: no hagas commits ni push salvo que el usuario lo pida en esa sesión.
- No modifiques código o notas de otros temas que no estés tocando.

## Verificación al terminar

1. Ejecuta el script o la comprobación que hayas creado y enseña la salida relevante.
2. Verifica que figuras/presentaciones/videos existen y son válidos (tamaño > 0; `ffprobe` para video; sin `NaN`/errores en los datos).
3. Resume en 2–4 líneas qué se creó, dónde está y qué se comprobó.
