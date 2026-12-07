"""Shared Agda source parsing for the SysFEAT harness.

Used by import-cycles.py and safe-audit.py. Keeps one definition of "what is a
module", "what is an import" and "what is a comment".
"""

from __future__ import annotations

import re
from collections import defaultdict
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent

# Agda module names may carry dots and the generated hex identifiers.
MODULE_RE = re.compile(r"^\s*module\s+([\w.'-]+)\s", re.MULTILINE)
IMPORT_RE = re.compile(r"^\s*(?:open\s+)?import\s+([\w.'-]+)", re.MULTILINE)
PRAGMA_RE = re.compile(r"\{-#\s*OPTIONS\s+(.*?)#-\}", re.DOTALL)
POSTULATE_RE = re.compile(r"(?:^|[^A-Za-z])postulate(?:[^A-Za-z]|$)")

BLOCK_COMMENT_RE = re.compile(r"\{-.*?-\}", re.DOTALL)
LINE_COMMENT_RE = re.compile(r"--.*$", re.MULTILINE)


def strip_comments(text: str) -> str:
    """Remove Agda comments so that prose in file headers is never parsed.

    The generated modules carry long {- -} banners full of URLs and prose; a
    bare `import` word in there would otherwise become a phantom edge.
    """
    text = BLOCK_COMMENT_RE.sub(" ", text)
    return LINE_COMMENT_RE.sub(" ", text)


def read_source(path: Path) -> str:
    # utf-8-sig transparently drops the BOM several generated modules carry.
    return path.read_text(encoding="utf-8-sig", errors="replace")


def module_name_for(path: Path, text: str) -> str:
    """Prefer the declared module name; fall back to the path."""
    m = MODULE_RE.search(text)
    if m:
        return m.group(1)
    return path.relative_to(REPO_ROOT).with_suffix("").as_posix().replace("/", ".")


def agda_files(scopes: list[str]) -> list[Path]:
    roots = [REPO_ROOT / "SysFEAT" / s for s in scopes] if scopes else [REPO_ROOT / "SysFEAT"]
    return sorted(p for root in roots for p in root.rglob("*.agda"))


def collect(scopes: list[str]) -> tuple[dict[str, set[str]], dict[str, Path]]:
    """Return (import graph restricted to SysFEAT.* edges, module -> path)."""
    graph: dict[str, set[str]] = defaultdict(set)
    where: dict[str, Path] = {}

    for path in agda_files(scopes):
        text = read_source(path)
        name = module_name_for(path, text)
        where[name] = path
        graph.setdefault(name, set())
        for target in IMPORT_RE.findall(strip_comments(text)):
            if target.startswith("SysFEAT"):
                graph[name].add(target)
    return graph, where


def options_of(text: str) -> set[str]:
    """The union of every {-# OPTIONS ... #-} pragma in the file."""
    flags: set[str] = set()
    for body in PRAGMA_RE.findall(text):
        flags.update(body.split())
    return flags


def has_postulate(text: str) -> bool:
    return POSTULATE_RE.search(strip_comments(text)) is not None


def short(name: str) -> str:
    """Generated modules are named by hex id; the tail is what identifies them."""
    return name.rsplit(".", 1)[-1]
