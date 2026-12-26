---
description: Simulación real con modelo, método numérico, código ejecutado, validación y gráfica (Profesor)
agent: profesor
---

Simula $ARGUMENTS de verdad, como experimento computacional:

1. Formula el modelo: variables, ecuaciones/leyes, parámetros con unidades y supuestos.
2. Elige el método numérico y justifica paso, error y estabilidad; elige el lenguaje adecuado (Python con `uv run`, o Go/Rust/JS si el caso lo justifica).
3. Escribe el código reproducible en `temas/<slug>/simulacion/` (semilla fija si hay azar), ejecútalo y comprueba la salida.
4. Valida con lo que aplique: solución analítica, invariantes (energía, momento), convergencia al refinar el paso/malla o límites conocidos. No inventes datos.
5. Genera una figura en `temas/<slug>/figuras/` y explica resultados, interpretación y limitaciones del modelo.

Actualiza el `README.md` del tema y `temas/README.md` si es nuevo. Termina con la salida/figura relevante y qué se comprobó.
