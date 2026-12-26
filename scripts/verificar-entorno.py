#!/usr/bin/env python3
"""Comprueba el entorno del repo aprender: librerías Python, matplotlib y herramientas externas."""

import importlib.util
import shutil
import subprocess
import sys
import tempfile
import os

REQUIRED_PY = {
    "numpy": "numpy",
    "scipy": "scipy",
    "sympy": "sympy",
    "matplotlib": "matplotlib",
    "PIL": "Pillow",
}
OPTIONAL_PY = {"manim": "Manim", "jupyter": "Jupyter", "pandas": "pandas"}
EXTERNAL = {
    "ffmpeg": ["ffmpeg", "-version"],
    "ffprobe": ["ffprobe", "-version"],
    "uv": ["uv", "--version"],
    "go": ["go", "version"],
    "rustc": ["rustc", "--version"],
    "bun": ["bun", "--version"],
    "node": ["node", "--version"],
    "gcc": ["gcc", "--version"],
    "clang": ["clang", "--version"],
}

errors = []


def check_python():
    print("== Python ==")
    print(f"  versión: {sys.version.split()[0]}")
    for mod, pkg in REQUIRED_PY.items():
        ok = importlib.util.find_spec(mod) is not None
        print(f"  {'✓' if ok else '✗'} {pkg}")
        if not ok:
            errors.append(f"falta {pkg} (ejecuta: uv sync)")
    for mod, name in OPTIONAL_PY.items():
        ok = importlib.util.find_spec(mod) is not None
        if ok:
            print(f"  ✓ {name} (opcional)")


def check_matplotlib():
    try:
        import matplotlib

        matplotlib.use("Agg")
        import matplotlib.pyplot as plt

        with tempfile.TemporaryDirectory() as tmp:
            path = os.path.join(tmp, "smoke.png")
            fig, ax = plt.subplots(figsize=(2, 1.2))
            ax.plot([0, 1], [0, 1])
            ax.set_title("ok")
            fig.savefig(path, dpi=80)
            plt.close(fig)
            size = os.path.getsize(path)
        print(f"  ✓ matplotlib Agg guarda figura ({size} bytes)")
    except Exception as exc:  # noqa: BLE001
        errors.append(f"matplotlib no pudo guardar una figura: {exc}")


def check_external():
    print("== Herramientas externas ==")
    for name, cmd in EXTERNAL.items():
        if shutil.which(name) is None:
            print(f"  - {name}: no instalado")
            continue
        try:
            out = subprocess.run(cmd, capture_output=True, text=True, timeout=10)
            line = (
                (out.stdout or out.stderr).splitlines()[0]
                if (out.stdout or out.stderr)
                else ""
            )
            print(f"  ✓ {name}: {line[:70]}")
        except Exception as exc:  # noqa: BLE001
            print(f"  - {name}: error ({exc})")


def main():
    check_python()
    print("== Matplotlib ==")
    check_matplotlib()
    check_external()
    if errors:
        print("\nFALLOS:")
        for e in errors:
            print(f"  - {e}")
        return 1
    print("\nEntorno correcto.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
