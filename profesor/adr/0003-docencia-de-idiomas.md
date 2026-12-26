# ADR-0003 — Docencia de inglés y chino

- **Fecha:** 2026-12-26
- **Estado:** aceptado

## Contexto

El alumno también quiere aprender inglés y chino mandarín dentro del mismo repo y con el mismo Profesor, con seguimiento de progreso y corrección útil.

## Decisión

- Inglés con referencia **CEFR (A1–C2)**; chino mandarín con referencia **HSK (1–9)** y hanzi simplificado por defecto (tradicional solo si se pide).
- Explicaciones y correcciones en español; práctica en el idioma estudiado calibrada al nivel.
- En chino, presentar vocabulario y frases como **hanzi + pinyin con tonos + traducción**.
- Corrección: señalar el error, dar la versión corregida y explicar el porqué, sin reescribir todo el texto.
- El progreso (nivel, objetivos, errores recurrentes, vocabulario en repaso) se guarda en `profesor/IDIOMAS.md`; el material de estudio (notas, ejercicios, audios si hay TTS) en `temas/ingles/` y `temas/chino/`.
- Comando `/idioma <inglés|chino> <objetivo o texto>` para iniciar explicación, práctica, corrección o conversación.

## Consecuencias

- El mismo Profesor cubre ciencias e idiomas con un contexto compartido y archivos de progreso separados.
- Las sesiones de idioma alimentan `HISTORIAL.md` e `IDIOMAS.md`.

## Alternativas consideradas

- Agentes separados por idioma: descartado por ahora; añade fragmentación sin necesidad.
- Guardar solo en `HISTORIAL.md`: insuficiente para errores recurrentes y vocabulario en repaso; de ahí `IDIOMAS.md`.
