"""Compile and axiom-audit the complete public HPG Lean source set."""
from __future__ import annotations

import argparse
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
MODULES = (
    "Identification",
    "Decision",
    "Finite",
    "Robust",
    "Power",
    "Structure",
    "Progress",
    "Discovery",
    "Example",
    "Branching",
    "Advantage",
    "Continuation",
    "Calibration",
    "Evidence",
    "Catalog",
)
ALLOWED_AXIOMS = {"propext", "Quot.sound", "Classical.choice"}


def declarations() -> tuple[list[str], dict[str, int]]:
    names: list[str] = []
    counts: dict[str, int] = {}
    for module in MODULES:
        source = ROOT / "HPG21" / f"{module}.lean"
        text = source.read_text(encoding="utf-8")
        if re.search(
            r"\b(sorry|admit|axiom|native_decide|unsafe|partial|extern)\b|^\s*#",
            text,
            re.MULTILINE,
        ):
            raise RuntimeError(f"Disallowed construct in {source.name}")

        namespace: str | None = None
        module_names: list[str] = []
        for kind, identifier in re.findall(
            r"^(namespace|end|theorem) (\S+)", text, re.MULTILINE
        ):
            if kind == "namespace":
                if namespace is not None:
                    raise RuntimeError(f"Nested namespace in {source.name}")
                namespace = identifier
            elif kind == "end" and identifier == namespace:
                namespace = None
            elif kind == "theorem":
                if namespace is None or not identifier.isidentifier():
                    raise RuntimeError(f"Unrecognized theorem in {source.name}")
                module_names.append(f"{namespace}.{identifier}")

        if namespace is not None or not module_names:
            raise RuntimeError(f"Incomplete or empty theorem audit in {source.name}")
        names.extend(module_names)
        counts[module] = len(module_names)

    if len(names) != len(set(names)):
        raise RuntimeError("Duplicate fully-qualified theorem names")
    return names, counts


def run_lean(exe: Path, args: list[str], cwd: Path, env: dict[str, str],
             stdin: str | None = None, must_fail: bool = False) -> str:
    result = subprocess.run(
        [str(exe), "-t0", "-j", "1", "-DwarningAsError=true", *args],
        cwd=cwd,
        env=env,
        input=stdin,
        encoding="utf-8",
        capture_output=True,
        timeout=180,
    )
    output = result.stdout + result.stderr
    if must_fail:
        if result.returncode == 0 or "decide" not in output:
            raise RuntimeError("The invalid negative-control theorem was not rejected")
    elif result.returncode != 0:
        raise RuntimeError(output)
    return output


def audit(exe: Path) -> None:
    exe = exe.resolve()
    version = subprocess.check_output(
        [str(exe), "--version"], encoding="utf-8"
    ).strip()
    if not re.search(r"version 4\.22\.0,", version):
        raise RuntimeError(f"Expected Lean 4.22.0, found: {version}")
    print(version, flush=True)

    names, counts = declarations()
    with tempfile.TemporaryDirectory(prefix="hpg-lean-audit-") as temp:
        work = Path(temp)
        lib = work / "HPG21"
        lib.mkdir()
        env = dict(os.environ)
        for key in ("LEAN_PATH", "LEAN_SRC_PATH", "LEAN_SYSROOT", "LEAN_OPTS"):
            env.pop(key, None)
        env["LEAN_PATH"] = str(work)

        for module in MODULES:
            source = ROOT / "HPG21" / f"{module}.lean"
            target = lib / source.name
            shutil.copyfile(source, target)
            run_lean(
                exe,
                ["-o", f"HPG21/{module}.olean", f"HPG21/{module}.lean"],
                work,
                env,
            )
            print(f"compiled {module}: {counts[module]} theorems", flush=True)

        imports = "".join(f"import HPG21.{module}\n" for module in MODULES)
        audit_input = imports + "\n".join(
            f"#print axioms {name}" for name in names
        ) + "\n"
        output = run_lean(exe, ["--stdin"], work, env, stdin=audit_input)

        for name in names:
            match = re.search(
                "'" + re.escape(name)
                + r"' (?:depends on axioms:\s*\[([^\]]*)\]|does not depend on any axioms)",
                output,
            )
            if match is None:
                raise RuntimeError(f"Missing axiom report for {name}")
            used = {
                item.strip()
                for item in (match.group(1) or "").split(",")
                if item.strip()
            }
            unexpected = used - ALLOWED_AXIOMS
            if unexpected:
                raise RuntimeError(f"{name} uses unexpected axioms: {sorted(unexpected)}")

        negative_control = (
            "import HPG21.Discovery\n"
            "open HPG21.Discovery\n"
            "theorem wrong : Law .x .y 1 0 0 0 := "
            "witness_sound _ _ _ _ _ _ (by decide)\n"
        )
        run_lean(
            exe, ["--stdin"], work, env,
            stdin=negative_control, must_fail=True,
        )

    total = len(names)
    print(
        f"PASS: {total} theorem declarations across {len(MODULES)} modules; "
        f"all dependencies within {sorted(ALLOWED_AXIOMS)}; "
        "negative control rejected."
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--lean",
        type=Path,
        default=None,
        help="Path to the Lean 4.22.0 executable",
    )
    options = parser.parse_args()
    lean_exe = options.lean
    if lean_exe is None:
        elan = shutil.which("elan")
        resolved = None
        if elan is not None and (ROOT / "lean-toolchain").is_file():
            probe = subprocess.run(
                [elan, "which", "lean"],
                cwd=ROOT,
                encoding="utf-8",
                capture_output=True,
                check=False,
            )
            if probe.returncode == 0 and probe.stdout.strip():
                candidate = Path(probe.stdout.strip())
                if candidate.is_file():
                    resolved = candidate
        lean_exe = resolved or Path(shutil.which("lean") or "lean")
    audit(lean_exe)