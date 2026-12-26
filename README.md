# aprender

Repo personal de aprendizaje: matemáticas, física, ciencia, estadística, computación, IA y modelos de IA, ingeniería e idiomas (inglés y chino mandarín). Sirve para resolver dudas, pedir demostraciones, construir simulaciones reales, investigar modelos de IA (especificaciones, versiones, mejoras, benchmarks y bondades), generar apoyo visual, presentaciones y videos, y practicar idiomas. Profesor tiene personalidad propia (`profesor/SOUL.md`) y memoria persistente (contexto, preferencias, historial y ADR).

## Instalación en OpenCode

Requisitos: OpenCode V2, git y bash. Recomendado: `uv` (Python) y `ffmpeg` para simulaciones y video.

Desde el repo:

```bash
git clone https://github.com/sazazardev/aprender.git ~/Projects/aprender
cd ~/Projects/aprender
./install.sh
```

O en una línea:

```bash
curl -fsSL https://raw.githubusercontent.com/sazazardev/aprender/main/install.sh | bash
```

`install.sh` clona o actualiza el repo (por defecto en `~/Projects/aprender`; usa `APRENDER_DIR` para otra ruta), instala el agente global `profesor` en `~/.config/opencode/agents/profesor.md`, crea tus archivos personales en `profesor/` desde `plantillas/profesor/` si faltan y ejecuta `uv sync`. Para actualizar más tarde: `git pull && ./install.sh`.

Los datos personales (`profesor/CONTEXTO.md`, `PREFERENCIAS.md`, `MEMORIA.md`, `IDIOMAS.md`, `HISTORIAL.md`) están en `.gitignore`: no se suben al repo.

## Uso rápido

```bash
cd ~/Projects/aprender
opencode
```

El repo fija `default_agent: profesor` (agente global en `~/.config/opencode/agents/profesor.md`), así que la sesión abre directamente como Profesor. También puedes pulsar `/` y usar los comandos:

| Comando | Para qué |
|---|---|
| `/explicar <tema o duda>` | Explicación clara con intuición, fórmulas y ejemplo |
| `/demostrar <enunciado>` | Demostración rigurosa paso a paso (o contraejemplo) |
| `/simular <fenómeno>` | Simulación real con código ejecutado, validación y gráfica |
| `/visualizar <concepto>` | Figura, diagrama, animación o HTML interactivo |
| `/presentacion <tema>` | Diapositivas HTML con fórmulas y figuras |
| `/video <tema>` | Guion + video MP4 renderizado y verificado |
| `/practicar <tema>` | Ejercicios graduados con soluciones separadas |
| `/idioma <inglés\|chino> <objetivo o texto>` | Explicar, practicar, conversar o corregir inglés/chino |
| `/modelo <nombre>` | Ficha profunda de un modelo de IA con fuentes oficiales: specs, versiones, mejoras, benchmarks, internals y bondades |
| `/ia <concepto>` | Explicación profunda de un concepto de IA (cómo funciona por dentro y por qué) |
| `/cerrar` | Consolida la sesión en historial, memoria, preferencias y progreso |

Ejemplos:

```text
/explicar por qué la energía se conserva en un péndulo ideal
/demostrar la unicidad de la solución de una EDO con Lipschitz
/simular el problema de tres cuerpos con RK4 y dos condiciones iniciales
/visualizar campos vectoriales de un dipolo eléctrico
/presentacion leyes de Kepler
/video movimiento armónico simple amortiguado
/practicar integrales por partes
/idioma inglés conversación B1: pedir en un restaurante
/idioma chino tonos y pinyin: practicar con 4 palabras nuevas
/modelo deepseek-v4.1-flash
/ia atención con máscara causal y por qué usamos softmax
/cerrar
```

## Estructura

```text
temas/<slug>/README.md        notas guía del tema
temas/<slug>/simulacion/      código reproducible (Python/Go/Rust/JS...)
temas/<slug>/figuras/         PNG/SVG generados
temas/<slug>/presentacion/    diapositivas HTML
temas/<slug>/video/           guion.md + script + mp4
temas/<slug>/ejercicios/      problemas y soluciones
temas/ingles/                 material de inglés
temas/chino/                  material de chino
temas/ia/modelos/<slug>/      fichas de modelos de IA
temas/ia/conceptos/<slug>/    notas de conceptos de IA
profesor/SOUL.md              personalidad y estilo docente
profesor/CONTEXTO.md          perfil, objetivos y niveles del alumno
profesor/PREFERENCIAS.md      preferencias estables
profesor/MEMORIA.md           hechos duraderos que Profesor recuerda
profesor/IDIOMAS.md           progreso de inglés y chino
profesor/HISTORIAL.md         registro cronológico de sesiones
profesor/adr/                 decisiones estables (ADR)
plantillas/                   esqueletos de tema, presentación, ficha de modelo IA y archivos personales
agent/profesor.md             fuente del agente global (install.sh lo copia a OpenCode)
install.sh                    instalador para OpenCode V2
scripts/verificar-entorno.py  comprobación de herramientas
```

El índice de temas está en [`temas/README.md`](temas/README.md).

## Memoria y personalidad

Al abrir OpenCode en este repo se cargan automáticamente `AGENTS.md`, `SOUL.md`, `CONTEXTO.md`, `PREFERENCIAS.md`, `MEMORIA.md` e `IDIOMAS.md`. El historial completo y los ADR quedan en disco y se consultan cuando hace falta, para no inflar el contexto. Profesor actualiza estos archivos tras sesiones sustantivas; `/cerrar` lo fuerza al terminar. Las reglas están en [`AGENTS.md`](AGENTS.md) y el inventario de ADR en [`profesor/adr/README.md`](profesor/adr/README.md).

## Entorno

- Python vía [`uv`](https://docs.astral.sh/uv/): `uv sync` prepara `.venv` con NumPy, SciPy, SymPy, Matplotlib y Pillow. Opcional `uv sync --extra video` instala Manim (requiere librerías de sistema cairo/pango para video avanzado; para video básico basta Matplotlib + FFmpeg).
- También disponibles Node/Bun/TypeScript, Go, Rust, C (gcc/clang) y FFmpeg para simulaciones, visualización interactiva y render.
- Comprobación rápida: `uv run python scripts/verificar-entorno.py`.

## Convenciones

Las reglas del repo (estructura, simulación real y validada, verificación) están en [`AGENTS.md`](AGENTS.md).
