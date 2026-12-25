#!/usr/bin/env python3
"""Validate Unicode-first Markdown documentation and local links.

Published mathematics is plain UTF-8 Unicode text. LaTeX math delimiters and
commands are intentionally rejected so GitHub file views never depend on a
math-rendering extension.
"""

from __future__ import annotations

import re
from pathlib import Path
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[1]
FENCE_OPEN_RE = re.compile(r"^\s*(\x60{3,}|~{3,})")
INLINE_CODE_RE = re.compile(r"(?<!\x60)(\x60+)(?!\x60)(.*?)\1(?!\x60)")
LATEX_COMMAND_RE = re.compile(r"\\[A-Za-z]+")
LINK_RE = re.compile(r"!?\[[^\]]*\]\((<[^>]+>|[^)\s]+)(?:\s+[^)]*)?\)")
MOJIBAKE_RE = re.compile(r"(?:Ã.|Â.|â€™|â€œ|â€�|â€“|â€”|â€¦|ðŸ)")


def markdown_files() -> list[Path]:
    """Return repository Markdown files, excluding generated environments."""
    ignored = {".git", ".lake", ".venv", "venv", "node_modules"}
    return sorted(
        path
        for path in ROOT.rglob("*.md")
        if not any(part in ignored for part in path.relative_to(ROOT).parts)
    )


def check_file(path: Path) -> list[str]:
    errors: list[str] = []
    relative = path.relative_to(ROOT).as_posix()
    raw = path.read_bytes()

    try:
        source = raw.decode("utf-8")
    except UnicodeDecodeError as exc:
        return [f"{relative}: is not valid UTF-8 ({exc})"]

    if b"\r" in raw:
        errors.append(f"{relative}: contains CR/CRLF line endings; use LF")
    if raw and not raw.endswith(b"\n"):
        errors.append(f"{relative}: is missing a final newline")
    if "\ufffd" in source:
        errors.append(f"{relative}: contains the Unicode replacement character U+FFFD")
    if MOJIBAKE_RE.search(source):
        errors.append(f"{relative}: contains text that looks like mojibake")

    active_fence: tuple[str, int, int] | None = None
    outside_fence_lines: list[tuple[int, str]] = []

    for line_number, line in enumerate(source.splitlines(), start=1):
        fence_match = FENCE_OPEN_RE.match(line)

        if active_fence is not None:
            fence_char, fence_length, _ = active_fence
            close_re = re.compile(
                r"^\s*" + re.escape(fence_char) + "{" + str(fence_length) + r",}\s*$"
            )
            if close_re.match(line):
                active_fence = None
            continue

        if fence_match:
            marker = fence_match.group(1)
            active_fence = (marker[0], len(marker), line_number)
            continue

        outside_fence_lines.append((line_number, line))
        plain_line = INLINE_CODE_RE.sub("", line)

        if "$" in plain_line:
            errors.append(
                f"{relative}:{line_number}: use Unicode math characters, not dollar-delimited LaTeX"
            )

        if LATEX_COMMAND_RE.search(plain_line):
            errors.append(
                f"{relative}:{line_number}: replace LaTeX commands with their Unicode symbols"
            )

    if active_fence is not None:
        _, _, opening_line = active_fence
        errors.append(f"{relative}:{opening_line}: unclosed fenced code block")

    # Validate relative Markdown links and images. Anchors are left to GitHub's
    # heading renderer; absolute web/mail links are outside this local check.
    root = ROOT.resolve()
    for line_number, line in outside_fence_lines:
        markdown_line = INLINE_CODE_RE.sub("", line)
        for match in LINK_RE.finditer(markdown_line):
            destination = match.group(1)
            if destination.startswith("<") and destination.endswith(">"):
                destination = destination[1:-1]

            parsed = urlsplit(destination)
            if parsed.scheme or parsed.netloc or destination.startswith("#"):
                continue

            target_text = unquote(parsed.path)
            target = (path.parent / target_text).resolve() if target_text else path.resolve()

            try:
                target.relative_to(root)
            except ValueError:
                errors.append(
                    f"{relative}:{line_number}: link escapes repository: {destination}"
                )
                continue

            if not target.exists():
                errors.append(
                    f"{relative}:{line_number}: broken local link: {destination}"
                )

    return errors


def main() -> int:
    files = markdown_files()
    errors: list[str] = []

    for path in files:
        errors.extend(check_file(path))

    if errors:
        print("Documentation validation failed:")
        for error in errors:
            print(f" - {error}")
        print(f"\n{len(errors)} issue(s) across {len(files)} Markdown file(s).")
        return 1

    print(
        f"Documentation validation passed: {len(files)} Markdown files checked "
        "for UTF-8, Unicode-first math, line endings, final newlines, code fences, "
        "mojibake, and local links."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
