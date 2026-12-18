# SysFEAT-Agda

SysFEAT (Systemic Framework for Enterprise Architecture & Transformation) is an upper ontology and a set of domain extensions, formalised in cubical Agda.

## Aim

The SysFEAT upper ontology describes what exists: individuals extended in space and time, and the classes, properties and relations that hold of them. It does not describe a language, a data model or a modelling notation ([cmt-01](COMMITMENTS.md#cmt-01)).

SysFEAT has two layers ([cmt-02](COMMITMENTS.md#cmt-02)):

- the **predication substrate** (Element, Linkage, universe levels) is a logical framework: it says how anything can be classified, linked and composed, and makes no ontological commitment;
- the **upper ontology** starts at Entity: every ontological commitment applies from there on.

## Ontological commitments

The full list, with justification, lineage, Agda evidence and verification status, is in [COMMITMENTS.md](COMMITMENTS.md). In short:

| Topic | Commitment | Ref. |
| --- | --- | --- |
| Space and time | Four-dimensional: individuals are whole-life spatio-temporal extents; states are temporal parts | [cmt-03](COMMITMENTS.md#cmt-03) |
| Parts | Extensional mereology for individuals (M0); template mereology for classes (M1+) | [cmt-05](COMMITMENTS.md#cmt-05), [cmt-06](COMMITMENTS.md#cmt-06) |
| Types | Higher-order, one mechanism at every level, non-well-founded classes allowed | [cmt-07](COMMITMENTS.md#cmt-07) |
| Properties | Classes of abstract entities without proper instances, borne by individuals and qualifying their classes; no dependent particulars | [cmt-08](COMMITMENTS.md#cmt-08) |
| Identity | Extensional for individuals and classes; classes without proper instances identified by definition | [cmt-09](COMMITMENTS.md#cmt-09), [cmt-10](COMMITMENTS.md#cmt-10) |
| Locality | Relations owned by their source; inverses derived; views take an explicit context | [cmt-11](COMMITMENTS.md#cmt-11) |
| Dependence | An existence constraint on every relation: each relation is dependent [1..1] or independent [0..*] | [cmt-12](COMMITMENTS.md#cmt-12) |

## Lineage

SysFEAT builds on ISO 15926-2, BORO, MODEM/IDEAS and the work of Matthew West for its four-dimensional grounding, the extensional identity of individuals and classes, and property types as powertypes. It takes owned features and composite ownership from KerML, and term/concept separation from SBVR. It rejects dependent particulars, inherence and constitution (UFO) as primitives: dependence is an existence constraint on relations. Details: [Relation to other schools](COMMITMENTS.md#relation-to-other-schools).

Beyond the upper ontology, the domain extensions incorporate Russell Ackoff's formalisation of human behaviour (agent-driven and socially constructed systems) and enterprise economics principles (architecture decisions aligned with economic rationale).

## Repository layout

| Folder | Content |
| --- | --- |
| `SysFEAT/UpperOntology` | Predication substrate and upper ontology |
| `SysFEAT/SOF`, `C-SOF`, `R-SOF`, `S-SOF`, `H-SOF` | System-functioning ontology and its extensions |
| `SysFEAT/EA` | Enterprise architecture extension |
| `docs`, `reports`, `scripts` | Design decisions, measurement reports, verification harness |

## Checking

Toolchain: Agda 2.8.0, `cubical`, `standard-library` (see `scripts/setup.sh`). Modules use `--safe --cubical --guardedness`. Remaining postulates are labelled in the source.

## Documentation

Online documentation: <https://framework.sysfeat.com>. Each concept page links to its Agda module; each commitment links to the modules that carry it.

## License

MIT. See [LICENSE](LICENSE).
