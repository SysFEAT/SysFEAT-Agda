#!/usr/bin/env python3
"""Build the SysFEAT module import graph and report cycles.

    python scripts/import-cycles.py                     # whole repo
    python scripts/import-cycles.py                      # perimeter: scripts/scope.txt
    python scripts/import-cycles.py --scope UpperOntology
    python scripts/import-cycles.py --path A B          # why does A reach B?
    python scripts/import-cycles.py --dot graph.dot     # graphviz export

Only SysFEAT.* modules are graph nodes; Cubical/stdlib/Agda.Builtin imports are
ignored. Cycles are the strongly connected components with more than one node
(plus any genuine self-import).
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

REPO_ROOT = ag.REPO_ROOT
short = ag.short


def collect(scopes: list[str]):
    """Parsing lives in agdagraph, shared with scripts/safe-audit.py."""
    return ag.collect(scopes)


def tarjan(graph: dict[str, set[str]]) -> list[list[str]]:
    """Iterative Tarjan: the graph is deep enough to blow the recursion limit."""
    index: dict[str, int] = {}
    low: dict[str, int] = {}
    on_stack: dict[str, bool] = {}
    stack: list[str] = []
    result: list[list[str]] = []
    counter = 0

    for root in graph:
        if root in index:
            continue
        work = [(root, iter(sorted(graph.get(root, ()))))]
        index[root] = low[root] = counter
        counter += 1
        stack.append(root)
        on_stack[root] = True

        while work:
            node, it = work[-1]
            advanced = False
            for succ in it:
                if succ not in graph:
                    continue  # import of a module outside the scanned scope
                if succ not in index:
                    index[succ] = low[succ] = counter
                    counter += 1
                    stack.append(succ)
                    on_stack[succ] = True
                    work.append((succ, iter(sorted(graph.get(succ, ())))))
                    advanced = True
                    break
                if on_stack.get(succ):
                    low[node] = min(low[node], index[succ])
            if advanced:
                continue
            work.pop()
            if work:
                parent = work[-1][0]
                low[parent] = min(low[parent], low[node])
            if low[node] == index[node]:
                comp = []
                while True:
                    w = stack.pop()
                    on_stack[w] = False
                    comp.append(w)
                    if w == node:
                        break
                result.append(comp)
    return result


def find_path(graph: dict[str, set[str]], src: str, dst: str) -> list[str] | None:
    """Shortest import chain src -> ... -> dst, or None."""
    if src not in graph:
        return None
    seen = {src}
    queue = [[src]]
    while queue:
        chain = queue.pop(0)
        for succ in sorted(graph.get(chain[-1], ())):
            if succ == dst:
                return chain + [succ]
            if succ not in seen and succ in graph:
                seen.add(succ)
                queue.append(chain + [succ])
    return None


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--scope", action="append", default=[],
                    help="restrict to SysFEAT/<scope> (repeatable)")
    ap.add_argument("--path", nargs=2, metavar=("FROM", "TO"),
                    help="print the shortest import chain between two modules")
    ap.add_argument("--dot", metavar="FILE", help="write the graph as graphviz")
    args = ap.parse_args()

    scopes = args.scope or ag.default_scopes()
    graph, where = collect(scopes)
    edges = sum(len(v) for v in graph.values())
    scope_label = ", ".join(scopes) if scopes else "all"
    print(f"modules: {len(graph)}   internal import edges: {edges}   scope: {scope_label}")

    if args.dot:
        with open(args.dot, "w", encoding="utf-8") as fh:
            fh.write("digraph imports {\n")
            for node, succs in sorted(graph.items()):
                for succ in sorted(succs):
                    if succ in graph:
                        fh.write(f'  "{short(node)}" -> "{short(succ)}";\n')
            fh.write("}\n")
        print(f"graphviz written to {args.dot}")

    if args.path:
        src, dst = args.path
        # Accept either the full module name or just the trailing id.
        resolve = {short(n): n for n in graph}
        src = resolve.get(src, src)
        dst = resolve.get(dst, dst)
        chain = find_path(graph, src, dst)
        if chain:
            print(f"\npath {short(src)} -> {short(dst)}:")
            for step in chain:
                print(f"  {step}")
        else:
            print(f"\nno import path {short(src)} -> {short(dst)}")
        return 0

    cycles = [c for c in tarjan(graph) if len(c) > 1]
    selfs = sorted(n for n in graph if n in graph[n])

    print()
    if not cycles and not selfs:
        print("no import cycle found")
    for comp in sorted(cycles, key=len, reverse=True):
        print(f"CYCLE ({len(comp)} modules):")
        for node in sorted(comp):
            loc = where.get(node)
            rel = loc.relative_to(REPO_ROOT).as_posix() if loc else "?"
            internal = sorted(short(s) for s in graph[node] if s in comp)
            print(f"  {short(node):<20} {rel}")
            print(f"      -> {', '.join(internal)}")
        print()
    for node in selfs:
        print(f"SELF-IMPORT: {node}")

    return 1 if (cycles or selfs) else 0


if __name__ == "__main__":
    sys.exit(main())
