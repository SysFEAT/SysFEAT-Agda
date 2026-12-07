#!/usr/bin/env python3
"""ADR-2a: test the Apex criterion on a census produced by apex-census.py.

Three measurements, all read off the CSVs:

  1. DISTANCE  -- how far, in alias steps, the generated body sits from the
     nearest DECLARED structural parent (0 = it names the parent itself).
  2. DICHOTOMY -- for each concept carrying a declared structural parent,
     does the body name a parent that CHANGES the carrier, or a shared
     ancestor that every parent already carries?
  3. UNDER-DETERMINATION -- among concepts with several declared parents,
     how many have two parents that are DEFINITIONALLY THE SAME TYPE (same
     alias root, same level) and therefore cannot be told apart by Agda?

Usage: scripts/apex-dichotomy.py reports/census-uo-sof-<base>
"""
from __future__ import annotations
import csv, sys
from collections import defaultdict

STRUCT = {"⊏e".replace("e", "ₑ"), "⊏⋆ₑ", "⊏", "⊏⋆"}
STRUCT = {"⊏ₑ", "⊏⋆ₑ", "⊏", "⊏⋆"}


def main():
    try:
        sys.stdout.reconfigure(encoding="utf-8")
    except Exception:
        pass
    base = sys.argv[1]
    C = {r["name"]: r for r in csv.DictReader(open(base + "-concepts.csv", encoding="utf-8"))}
    W = [r for r in csv.DictReader(open(base + "-witnesses.csv", encoding="utf-8"))]

    parents = defaultdict(set)
    aspects = defaultdict(set)
    for r in W:
        if r["lhs"] not in C:
            continue
        if r["op"] in STRUCT and r["rhs"] in C:
            parents[r["lhs"]].add(r["rhs"])
        elif r["op"] == "⊏ₐₑ" and r["rhs"] in C:
            aspects[r["lhs"]].add(r["rhs"])

    def chain(nm):
        """names on the alias chain of nm, nm first"""
        out, cur, seen = [], nm, set()
        while cur in C and cur not in seen:
            seen.add(cur)
            out.append(cur)
            c = C[cur]
            if c["structure"] != "alias" or not c["carrier"]:
                break
            cur = c["carrier"]
        if cur not in out:
            out.append(cur)
        return out

    # 1. distance
    dist = defaultdict(int)
    for c in C:
        body = C[c]["carrier"]
        if not body:
            continue
        if not parents[c]:
            dist["aspect only" if aspects[c] else "no declared parent"] += 1
            continue
        best = None
        for p in parents[c]:
            ch = chain(p)
            if body in ch:
                d = ch.index(body)
                best = d if best is None else min(best, d)
        dist["unrelated" if best is None else ("parent itself" if best == 0 else "ancestor at %d step(s)" % best)] += 1

    # 2. dichotomy
    dicho = defaultdict(int)
    for c in C:
        body = C[c]["carrier"]
        if not body or not parents[c]:
            continue
        named = [p for p in parents[c] if p == body]
        if named:
            dicho["body names a declared parent (that parent changes the carrier)"] += 1
        elif any(body in chain(p)[1:] for p in parents[c]):
            dicho["body names a shared ancestor (every parent carries it)"] += 1
        else:
            dicho["neither (residue)"] += 1

    # 3. under-determination
    multi = [c for c in C if len(parents[c]) > 1]
    equal, shifted = [], []
    for c in multi:
        g, gr = defaultdict(list), defaultdict(set)
        for p in parents[c]:
            g[(C[p]["carrier_root"], C[p]["root_level"])].append(p)
            gr[C[p]["carrier_root"]].add(C[p]["root_level"])
        if any(len(v) > 1 for v in g.values()):
            equal.append(c)
        elif any(len(v) > 1 for v in gr.values()):
            shifted.append(c)

    print("base: %s   concepts: %d   witnesses: %d\n" % (base, len(C), len(W)))
    print("--- 1. distance body -> nearest declared parent -------------------")
    for k in sorted(dist, key=lambda x: -dist[x]):
        print("  %-34s %4d" % (k, dist[k]))
    print("\n--- 2. ADR-2a dichotomy -------------------------------------------")
    for k in sorted(dicho, key=lambda x: -dicho[x]):
        print("  %-62s %4d" % (k, dicho[k]))
    print("\n--- 3. under-determination among multi-parent concepts ------------")
    print("  concepts with >= 2 declared structural parents      %4d" % len(multi))
    print("    two parents DEFINITIONALLY EQUAL                  %4d" % len(equal))
    print("    two parents equal only after a level shift        %4d" % len(shifted))
    print("    parents genuinely distinct types                  %4d"
          % (len(multi) - len(equal) - len(shifted)))


if __name__ == "__main__":
    main()
