# ADR-0004 — Enseñanza de IA y fichas de modelos

- **Fecha:** 2026-12-26
- **Estado:** aceptado

## Contexto

El alumno quiere entender IA a fondo (cómo funcionan los modelos internamente y la lógica de su diseño) y, cuando se hable de un modelo concreto, disponer de información verificada: especificaciones, versiones, notas de mejora, benchmarks y bondades.

## Decisión

- Profesor enseña conceptos de IA con la misma pedagogía (intuición → formalización → flujo interno → compromisos de diseño) mediante `/ia <concepto>`.
- Las fichas de modelos viven en `temas/ia/modelos/<slug>/README.md` usando `plantillas/modelo-ia/README.md`, y se registran en `temas/ia/README.md`.
- El comando `/modelo <nombre>` obliga a verificar versión y datos con fuentes oficiales (model/system card, paper, docs, release notes, benchmarks originales) usando web, anotando URL y fecha de consulta, y separando hecho verificado, dato de terceros e inferencia.
- Los benchmarks se presentan en tabla con fuente, fecha y condiciones, advirtiendo que no equivalen a uso real (contaminación, presupuesto de razonamiento, herramientas).

## Consecuencias

- Las respuestas sobre modelos son comprobables y se actualizan re-ejecutando `/modelo` cuando cambie la versión.
- Las notas de conceptos y fichas no se cargan automáticamente; solo se consultan cuando hacen falta (sin coste fijo de contexto).

## Alternativas consideradas

- Responder de memoria: descartado por riesgo de versiones y cifras desactualizadas.
- Guardar todo en un único `README.md` de IA: descartado para evitar un archivo gigante; se separa por modelo y concepto.
