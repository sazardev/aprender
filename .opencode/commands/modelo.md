---
description: Ficha profunda de un modelo de IA: especificaciones, versiones, notas, mejoras, benchmarks y bondades con fuentes oficiales (Profesor)
agent: profesor
---

Investiga a fondo el modelo de IA $ARGUMENTS y redacta una ficha clara y didáctica:

1. Identifica con exactitud familia, versión, fecha y desarrollador; si el nombre es ambiguo, pregunta o asume la última estable y dilo.
2. Busca y **lee fuentes oficiales** (model card/system card, informe técnico o paper, documentación, notas de versión/changelog, blog y repositorio oficial) y benchmarks originales con `websearch`/`webfetch`. Anota URL y fecha de consulta; no inventes cifras ni datos no públicos.
3. Explica: identidad y disponibilidad; especificaciones (arquitectura, parámetros si son públicos, contexto y salida máxima, tokenizer, modalidades, razonamiento/variantes, herramientas, idiomas, precio/límites); versiones y qué mejoró respecto a la anterior; benchmarks en tabla con fuente, fecha y condiciones, advirtiendo sus límites (no equivalen a uso real; contaminación, presupuesto de razonamiento, herramientas).
4. Explica cómo funciona internamente y la lógica de sus decisiones de diseño (intuición + formalismo), y adapta la profundidad al nivel del alumno.
5. Cierra con bondades y límites: para qué destaca, para qué no, riesgos y coste, y una guía práctica de cuándo usarlo. Separa hecho verificado, dato de terceros e inferencia.

Guarda la ficha en `temas/ia/modelos/<slug>/README.md` usando `plantillas/modelo-ia/README.md`, regístrala en `temas/ia/README.md` y añade una entrada breve en `profesor/HISTORIAL.md` si la sesión es sustantiva. Responde también en el chat con lo esencial y las fuentes.
