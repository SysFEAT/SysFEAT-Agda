#!/usr/bin/env python3
"""Invariant 8 — "keep --safe on every module that has no postulate".

    python scripts/safe-audit.py                         # perimeter: scripts/scope.txt
    python scripts/safe-audit.py --scope UpperOntology

Agda's --safe is TRANSITIVE: a --safe module may not import a module that is
not itself --safe, and a module containing a postulate can never be --safe.
So "has no postulate" is not on its own a sufficient condition, and reporting
every postulate-free module without --safe would mostly produce noise.

Each module is therefore classified against its whole import closure:

  VIOLATION  no postulate anywhere in its closure, yet no --safe
             -> invariant 8 is actually broken here, and it is fixable today
  blocked    postulate somewhere in its closure
             -> cannot be --safe until that postulate is discharged
  ok         already --safe

Exit code is the number of violations (0 = clean).
"""

from __future__ import annotations

import argparse
import sys

import os

# Run as `python -I scripts/...` too: -I drops the script directory from
# sys.path, so put it back before importing the shared helper.
_HERE = os.path.dirname(os.path.abspath(__file__))
if _HERE not in sys.path:
    sys.path.insert(0, _HERE)
import agdagraph as ag


def closure(graph: dict[str, set[str]], start: str) -> set[str]:
    """Every module reachable from `start`, including itself."""
    seen = {start}
    stack = [start]
    while stack:
        for succ in graph.get(stack.pop(), ()):
            if succ in graph and succ not in seen:
                seen.add(succ)
                stack.append(succ)
    return seen


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--scope", action="append", default=[],
                    help="restrict to SysFEAT/<scope> (repeatable)")
    ap.add_argument("--quiet", action="store_true", help="only print violations")
    args = ap.parse_args()

    scopes = args.scope or ag.default_scopes()
    graph, where = ag.collect(scopes)

    own_postulate: dict[str, bool] = {}
    is_safe: dict[str, bool] = {}
    for name, path in where.items():
        text = ag.read_source(path)
        own_postulate[name] = ag.has_postulate(text)
        is_safe[name] = "--safe" in ag.options_of(text)

    violations: list[str] = []
    blocked = 0
    ok = 0

    for name in sorted(where):
        if is_safe[name]:
            ok += 1
            continue
        # Postulates anywhere in the closure make --safe impossible.
        tainted = [m for m in closure(graph, name) if own_postulate.get(m)]
        if tainted:
            blocked += 1
            continue
        violations.append(name)

    scope_label = ", ".join(scopes) if scopes else "all"
    print(f"modules: {len(where)}   scope: {scope_label}")
    print(f"  --safe already:            {ok}")
    print(f"  blocked by a postulate:    {blocked}")
    print(f"  VIOLATIONS (fixable now):  {len(violations)}")

    if violations and not args.quiet:
        print()
        for name in violations:
            rel = where[name].relative_to(ag.REPO_ROOT).as_posix()
            print(f"  {ag.short(name):<22} {rel}")
        print()
        print("  These have no postulate in their entire import closure:")
        print("  add --safe to their OPTIONS pragma.")

    return len(violations)


if __name__ == "__main__":
    sys.exit(main())
