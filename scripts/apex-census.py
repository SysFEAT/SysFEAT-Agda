#!/usr/bin/env python3
"""Recensement porteur / caracteristique.

For every concept of the corpus, answer the two questions of the ADR-2a
criterion:

  * does the definition change the CARRIER (porteur), or is it an alias?
  * does anything DISTINGUISH the concept from its carrier (a Char)?

and, for every declared subtyping witness, whether its target coincides with
the carrier -- in which case the witness is necessarily degenerate.

Usage:
  scripts/apex-census.py --out reports/census            # perimeter: scripts/scope.txt
  scripts/apex-census.py --scope SOF --out reports/sof   # one layer only
"""
from __future__ import annotations
import argparse, csv, os, re, sys
from collections import defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)

# Run as `python -I scripts/apex-census.py` too: -I drops the script directory
# from sys.path, so put it back before importing the shared helper.
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import agdagraph as ag

# ---------------------------------------------------------------- source prep
BLOCK = re.compile(r"\{-.*?-\}", re.S)


def strip_comments(text):
    text = BLOCK.sub(lambda m: "\n" * m.group(0).count("\n"), text)
    out = []
    for line in text.split("\n"):
        cut = None
        instr = False
        i = 0
        while i < len(line) - 1:
            c = line[i]
            if c == '"' and (i == 0 or line[i - 1] != "\\"):
                instr = not instr
            elif not instr and line[i:i + 2] == "--":
                cut = i
                break
            i += 1
        out.append(line[:cut] if cut is not None else line)
    return "\n".join(out)


# ------------------------------------------------------------------- patterns
IDENT = u"[A-Za-z_][A-Za-z0-9_′À-ɏ₀-₟\\-]*"
NAME = u"[A-Za-z0-9_][A-Za-z0-9_\u2032\u00c0-\u024f\u2080-\u209f\\-]*"
SIG = re.compile(u"^(" + NAME + u")\\s*:(?!=)\\s*(.*)$")
DEF = re.compile(u"^(" + NAME + u")((?:\\s+(?:\\{[^}]*\\}|\\([^)]*\\)|" + NAME
                 + u"))*)\\s*=\\s*(.*)$")

# subtyping operators, longest first so the match is unambiguous
OPS = [
    u"⊏⋆ₑ",   # subtypeStar entity
    u"⊏⋆ᵣ",   # subtypeStar relation
    u"⊏ₘₑ",   # mixed-order entity
    u"⊏ₐₑ",   # aspect entity
    u"⊏⋆",         # subtypeStar
    u"⊏ₑ",         # entity
    u"⊏ₘ",         # element meta
    u"⊏",               # bare
    # instantiation operators, longest first
    u"∷ᵣ⋆",   # inst relation star
    u"∷ᵣₚ",   # inst relation powertype
    u"∷ₚₑ",   # powerInstanceOf entity
    u"∷⋆",          # inst star
    u"∷ₚ",          # inst powertype
    u"∷ₑ",          # inst entity
    u"∷ₘ",          # inst meta
    u"∷ᵣ",          # inst relation
    u"∷",                 # bare inst
]


def op_kind(op):
    return "inst" if op.startswith(u"∷") else "sub"

DEGEN = re.compile(u"^(polySubTypeOf-identity|subTypeOf-identity"
                   u"|polySubTypeOfRel-identity|trivial[A-Za-z]*"
                   u"|[A-Za-z]*-identity|[A-Za-z]*-fromCoercion)")

SKIP_PREFIX = ("Hom", "make_", "Is", "Linkage", "Closure", "_")
SKIP_EXACT = {"Level", "Set", "String"}
ARROW = u"→"


def head(expr):
    expr = expr.strip()
    expr = re.sub(r"^\(\s*", "", expr)
    m = re.match(u"(" + IDENT + u")", expr)
    return m.group(1) if m else ""


def structural(body):
    b = body.strip()
    if b.startswith(u"Σ") or b.startswith("Sigma"):
        return "sigma"
    if b.startswith("record") or b.startswith("data"):
        return "record"
    if re.match(u"^Set(ω|[0-9 (]|$)", b):
        return "set"
    return None


def level_arg(body):
    """Level argument of an alias body, as (lsuc count, base).

    base is 'param' when the argument is the concept's own level parameter,
    'zero' when it is lzero (so the alias is ANCHORED at an absolute level),
    'none' when the body is eta-contracted (no argument), 'other' otherwise.
    """
    b = body.strip()
    m = re.match(u"^" + NAME + u"\\s*(.*)$", b)
    if not m:
        return 0, "other"
    arg = m.group(1).strip()
    if not arg:
        return 0, "none"
    k = len(re.findall(r"lsuc", arg))
    if re.search(r"lzero", arg):
        return k, "zero"
    if re.search(r"\b[uvw]\b", arg):
        return k, "param"
    return k, "other"


def last_arrow_rhs(ty):
    """Right-hand side of the last top-level arrow, i.e. the result type."""
    if ARROW in ty:
        return ty.rsplit(ARROW, 1)[1]
    return ty


def parse_module(path):
    raw = open(path, encoding="utf-8-sig").read()
    src = strip_comments(raw)
    lines = src.split("\n")
    modname = os.path.basename(path)[:-5]
    label = ""
    m = re.search(r"^module\s+\S+\s+where\s*--\s*=*\s*(.+)$", raw, re.M)
    if m:
        label = m.group(1).strip()

    sigs = {}
    concepts, witnesses = [], []
    in_post = False
    for i, ln in enumerate(lines):
        if not ln.strip():
            continue
        # --- postulate blocks: the witness has no implementation at all
        if ln[0] not in " \t":
            in_post = bool(re.match(r"^postulate\b", ln))
        elif in_post:
            mp = re.match(u"^\\s+(" + NAME + u")\\s*:(?!=)\\s*(.*)$", ln)
            if mp:
                nm, ty = mp.group(1), mp.group(2).strip()
                j = i + 1
                while j < len(lines) and lines[j].strip() and not SIG.match(lines[j].strip()):
                    ty += " " + lines[j].strip()
                    j += 1
                op = next((o for o in OPS if o in ty), None)
                if op:
                    lhs, rhs = ty.split(op, 1)
                    witnesses.append(dict(
                        module=modname, concept=label, witness=nm, op=op,
                        lhs=head(last_arrow_rhs(lhs)), rhs=head(rhs),
                        kind=op_kind(op), impl="POSTULATE",
                        degenerate="postulated"))
            continue
        if ln[0] in " \t":
            continue
        ms = SIG.match(ln)
        if ms:
            nm, ty = ms.group(1), ms.group(2).strip()
            j = i + 1
            while j < len(lines) and lines[j][:1] in (" ", "\t") and lines[j].strip():
                ty += " " + lines[j].strip()
                j += 1
            sigs[nm] = ty
            continue
        md = DEF.match(ln)
        if not md:
            continue
        nm, body = md.group(1), md.group(3).strip()
        ty = sigs.get(nm, "")
        op = next((o for o in OPS if o in ty), None)
        if op:
            lhs, rhs = ty.split(op, 1)
            witnesses.append(dict(
                module=modname, concept=label, witness=nm, op=op,
                lhs=head(last_arrow_rhs(lhs)), rhs=head(rhs),
                kind=op_kind(op), impl=head(body),
                degenerate="yes" if DEGEN.match(body) else "no"))
            continue
        if not nm[:1].isupper() or nm.startswith(SKIP_PREFIX) or nm in SKIP_EXACT:
            continue
        if not ty:
            continue
        struct = structural(body)
        concepts.append(dict(
            module=modname, concept=label, name=nm,
            declared_type=head(last_arrow_rhs(ty)),
            declared_type_full=ty,
            carrier="" if struct else head(body),
            structure=struct or "alias",
            lvl_k=level_arg(body)[0] if not struct else 0,
            lvl_base=level_arg(body)[1] if not struct else "",
            body=body))
    return concepts, witnesses


def main():
    try:
        sys.stdout.reconfigure(encoding="utf-8")
    except Exception:
        pass
    ap = argparse.ArgumentParser()
    ap.add_argument("--scope", action="append", default=[])
    ap.add_argument("--out", default="reports/census")
    a = ap.parse_args()
    scopes = a.scope or ag.default_scopes()

    files = []
    for s in scopes:
        d = os.path.join(ROOT, "SysFEAT", s)
        for f in sorted(os.listdir(d)):
            if f.endswith(".agda") and not f.startswith("sysfeat-domain-"):
                files.append((s, os.path.join(d, f)))

    concepts, witnesses = [], []
    for s, p in files:
        c, w = parse_module(p)
        for x in c:
            x["scope"] = s
        for x in w:
            x["scope"] = s
        concepts += c
        witnesses += w

    by_name = {}
    for c in concepts:
        by_name.setdefault(c["name"], c)

    def root_of(nm):
        """Follow the alias chain, accumulating the level shift.

        Returns (root, depth, level) where level is 'u+k' for a family and
        'abs:k' once the chain hits an lzero-anchored alias: two concepts are
        definitionally equal only if BOTH the root and the level agree.
        """
        seen = []
        cur = nm
        k = 0
        anchored = None
        while cur in by_name and cur not in seen:
            seen.append(cur)
            c = by_name[cur]
            if c["structure"] != "alias" or not c["carrier"]:
                break
            if c["lvl_base"] == "zero":
                # the chain becomes absolute here; everything above it is
                # measured from that absolute level
                anchored = c["lvl_k"] + k if anchored is None else anchored + c["lvl_k"]
                k = 0
            else:
                k += c["lvl_k"]
            cur = c["carrier"]
        lvl = ("abs:%d" % anchored) if anchored is not None else ("u+%d" % k)
        return cur, max(0, len(seen) - 1), lvl

    for c in concepts:
        r, d, lvl = root_of(c["name"])
        c["carrier_root"], c["chain_depth"], c["root_level"] = r, d, lvl

    carrier_of = dict((c["name"], c["carrier"]) for c in concepts)
    for w in witnesses:
        w["rhs_is_carrier"] = "yes" if carrier_of.get(w["lhs"]) == w["rhs"] else "no"

    out = os.path.join(ROOT, a.out)
    d = os.path.dirname(out)
    if d:
        os.makedirs(d, exist_ok=True)
    cp, wp = out + "-concepts.csv", out + "-witnesses.csv"
    with open(cp, "w", newline="", encoding="utf-8") as f:
        cols = ["scope", "module", "concept", "name", "declared_type", "structure",
                "carrier", "lvl_k", "lvl_base", "carrier_root", "root_level",
                "chain_depth", "declared_type_full", "body"]
        wr = csv.DictWriter(f, fieldnames=cols, extrasaction="ignore")
        wr.writeheader()
        wr.writerows(concepts)
    with open(wp, "w", newline="", encoding="utf-8") as f:
        cols = ["scope", "module", "concept", "witness", "kind", "op", "lhs",
                "rhs", "impl", "degenerate", "rhs_is_carrier"]
        wr = csv.DictWriter(f, fieldnames=cols, extrasaction="ignore")
        wr.writeheader()
        wr.writerows(witnesses)

    print("files parsed: %d   concepts: %d   witnesses: %d"
          % (len(files), len(concepts), len(witnesses)))
    print("")
    print("--- cellules porteur / caracteristique --------------------------------")
    cells = defaultdict(int)
    for c in concepts:
        cells[c["structure"]] += 1
    for k in sorted(cells, key=lambda x: -cells[x]):
        print("  %-10s %5d" % (k, cells[k]))
    print("")
    print("--- classes d'effondrement (meme porteur racine) ----------------------")
    groups = defaultdict(list)
    for c in concepts:
        if c["structure"] == "alias":
            groups[(c["carrier_root"], c["root_level"])].append(c["name"])
    big = sorted([(k, v) for k, v in groups.items() if len(v) > 1],
                 key=lambda kv: -len(kv[1]))
    print("  classes with >1 member: %d   concepts involved: %d"
          % (len(big), sum(len(v) for _, v in big)))
    for (rt, lv), v in big[:20]:
        print("  %-10s %-8s %4d  e.g. %s"
              % (rt, lv, len(v), ", ".join(sorted(v)[:6])))
    print("")
    print("--- temoins de sous-typage --------------------------------------------")
    tot = len(witnesses)
    deg = sum(1 for w in witnesses if w["degenerate"] == "yes")
    coin = sum(1 for w in witnesses if w["rhs_is_carrier"] == "yes")
    post = sum(1 for w in witnesses if w["degenerate"] == "postulated")
    print("  total %d   degenerate impl %d   postulated %d   target == carrier %d"
          % (tot, deg, post, coin))
    perop = defaultdict(lambda: [0, 0, 0, 0])
    for w in witnesses:
        e = perop[w["op"]]
        e[0] += 1
        e[1] += w["degenerate"] == "yes"
        e[2] += w["degenerate"] == "postulated"
        e[3] += w["rhs_is_carrier"] == "yes"
    print("  %-8s %6s %6s %6s %10s"
          % ("op", "total", "degen", "postul", "==carrier"))
    for op, (t, dd, pp, c) in sorted(perop.items(), key=lambda kv: -kv[1][0]):
        print("  %-8s %6d %6d %6d %10d" % (op, t, dd, pp, c))
    print("")
    print("--- anomalies ---------------------------------------------------------")
    seen = defaultdict(list)
    for c in concepts:
        seen[c["name"]].append(c["module"])
    dup = sorted((n, m) for n, m in seen.items() if len(m) > 1)
    print("  concepts defined in more than one module: %d" % len(dup))
    for n, m in dup:
        print("    %-26s %s" % (n, ", ".join(m)))
    unres = sorted(set(c["carrier"] for c in concepts
                       if c["structure"] == "alias" and c["carrier"]
                       and c["carrier"] not in by_name))
    print("  carriers referring to an unknown name: %d" % len(unres))
    if unres:
        print("    %s" % ", ".join(unres[:20]))
    selfpt = sorted(c["name"] for c in concepts
                    if c["declared_type"] == c["name"])
    print("  concepts whose declared type is their own name: %d" % len(selfpt))
    if selfpt:
        print("    %s" % ", ".join(selfpt[:20]))
    print("")
    print("--- critere ADR-2a : axes par concept ---------------------------------")
    # For every concept, how many of its declared sur-types coincide with its
    # carrier?  The criterion predicts AT MOST ONE (that one being the Apex);
    # every other sur-type leaves the carrier unchanged, hence is a mixin.
    axes = defaultdict(lambda: [0, 0])
    for w in witnesses:
        # concepts only: a relation's sur-typing says nothing about a carrier
        if w["kind"] != "sub" or w["lhs"] not in by_name:
            continue
        e = axes[w["lhs"]]
        e[0] += 1
        e[1] += w["rhs_is_carrier"] == "yes"
    dist = defaultdict(int)
    for nm, (t, c) in axes.items():
        dist[c] += 1
    print("  concepts with a sub-typing witness: %d" % len(axes))
    for k in sorted(dist):
        print("    %d sur-type(s) coinciding with the carrier : %d concepts" % (k, dist[k]))
    orphan = sorted(nm for nm, (t, c) in axes.items() if c == 0)
    if orphan:
        print("  carrier named by NO declared sur-type (%d): %s"
              % (len(orphan), ", ".join(orphan[:12])))
    bad = sorted(nm for nm, (t, c) in axes.items() if c > 1)
    if bad:
        print("  FALSIFICATION (>1 carrier-determining axis): %s" % ", ".join(bad))
    else:
        print("  no concept has more than one carrier-determining axis")
    print("")
    print("CSV: %s" % cp)
    print("CSV: %s" % wp)


if __name__ == "__main__":
    main()
