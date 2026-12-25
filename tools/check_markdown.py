#!/usr/bin/env python3
"""Check GitHub-rendered Markdown, math delimiters, and local links.

This is deliberately dependency-free so documentation checks run on a
standard GitHub Actions runner without installing a Markdown toolchain.
"""

from __future__ import annotations

import re
from pathlib import Path
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[1]
FENCE_OPEN_RE = re.compile(r"^\s*(`{3,}|~{3,})")
INLINE_CODE_RE = re.compile(r"(?<!`)(`+)(?!`)(.*?)\1(?!`)")
INLINE_MATH_RE = re.compile(r"(?<!\\)\$(?!\$)")
NONSTANDARD_MATH_RE = re.compile(r"\\[()[\]]")
LINK_RE = re.compile(r"!?\[[^\]]*\]\((<[^>]+>|[^)\s]+)(?:\s+[^)]*)?\)")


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

    active_fence: tuple[str, int, int] | None = None
    display_math_open = False
    display_math_line = 0
    outside_fence_lines: list[tuple[int, str]] = []
    lines = source.splitlines()

    for line_index, line in enumerate(lines):
        line_number = line_index + 1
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

        if line.strip() == "$":
            if not display_math_open:
                # GitHub parses display math as its own Markdown block. The
                # opening fence must be separated from preceding prose/code.
                if line_index > 0 and lines[line_index - 1].strip():
                    errors.append(
                        f"{relative}:{line_number}: add a blank line before the opening display-math $"
                    )
                display_math_open = True
                display_math_line = line_number
            else:
                # The closing fence must be followed by a blank line before
                # ordinary Markdown continues (unless the file ends here).
                if line_index + 1 < len(lines) and lines[line_index + 1].strip():
                    errors.append(
                        f"{relative}:{line_number}: add a blank line after the closing display-math $"
                    )
                display_math_open = False
                display_math_line = 0
            continue

        # Inline code is literal text; math-looking characters inside it do not
        # participate in delimiter checks.
        without_code = INLINE_CODE_RE.sub("", line)

        if "$$" in without_code:
            errors.append(
                f"{relative}:{line_number}: put display-math $$ delimiters on their own lines"
            )

        if NONSTANDARD_MATH_RE.search(without_code):
            errors.append(
                f"{relative}:{line_number}: use GitHub math delimiters $...$ or $$...$$, "
                r"not \( \) or \[ \]"
            )

        if len(INLINE_MATH_RE.findall(without_code)) % 2:
            errors.append(f"{relative}:{line_number}: unmatched inline math $ delimiter")

    if active_fence is not None:
        _, _, opening_line = active_fence
        errors.append(f"{relative}:{opening_line}: unclosed fenced code block")
    if display_math_open:
        errors.append(
            f"{relative}:{display_math_line}: display-math block opened here has no closing $$"
        )

    # Validate relative Markdown links and images. Anchors are left to GitHub's
    # heading renderer; absolute web/mail links are outside this local check.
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
                target.relative_to(ROOT.resolve())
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
        print("Markdown validation failed:")
        for error in errors:
            print(f" - {error}")
        print(f"\n{len(errors)} issue(s) across {len(files)} Markdown file(s).")
        return 1

    print(
        f"Markdown validation passed: {len(files)} files checked for UTF-8, "
        "LF endings, final newlines, code fences, GitHub math delimiters, "
        "and local links."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
