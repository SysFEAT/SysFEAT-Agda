# SysFEAT Ontological Commitments

Version 0.1 (draft) · based on repository commit `a5da81e` (18 Dec 2026)

This document lists the ontological commitments of the SysFEAT upper ontology, topic by topic. For each commitment it gives the statement, its justification, its lineage (what is adopted, adapted or rejected from other schools), the Agda modules that carry it, and its verification status.

**Stable anchors.** Every section below starts with an explicit anchor (`cmt-01`, `cmt-02`, …). Anchor ids never change and are never reused, even if a title changes or a commitment is withdrawn. Link to them from the online documentation or from other documents as:

- latest version: `https://github.com/SysFEAT/SysFEAT-Agda/blob/main/COMMITMENTS.md#cmt-09`
- citable, frozen version: `https://github.com/SysFEAT/SysFEAT-Agda/blob/<tag or commit>/COMMITMENTS.md#cmt-09`

This document states commitments, not progress. The state of their formalisation in Agda is summarised once, in [Formalisation status](#formalisation-status).

## Summary

| Id | Topic | Commitment in one line | Lineage |
| --- | --- | --- | --- |
| [cmt-01](#cmt-01) | Aim | Describes what exists, not a language or a model | BORO, ISO 15926-2 |
| [cmt-02](#cmt-02) | Layering | Predication substrate = logical framework; commitments start at Entity | SysFEAT |
| [cmt-03](#cmt-03) | Space and time | Four-dimensional: individuals are whole-life spatio-temporal extents; states are temporal parts | BORO, West, ISO 15926-2 |
| [cmt-04](#cmt-04) | Time in the world | Time is time of the represented world, bounded by Past, Today and Future; model versions are not ontological time | SysFEAT |
| [cmt-05](#cmt-05) | Parts of individuals (M0) | Extensional mereology (GEM) | BORO, West |
| [cmt-06](#cmt-06) | Parts of classes (M1+) | Template mereology of classes, without GEM | SysFEAT |
| [cmt-07](#cmt-07) | Types and levels | Higher-order, universe levels as type orders, non-well-founded classes allowed | West, BORO |
| [cmt-08](#cmt-08) | Properties | Classes of abstract entities, without proper instances; borne by individuals, qualify classes of individuals; no dependent particulars | Adapted from MODEM/IDEAS, ISO 15926-2 |
| [cmt-09](#cmt-09) | Identity of individuals | Extensional, by spatio-temporal extent | BORO |
| [cmt-10](#cmt-10) | Identity of classes | Extensional, except for classes without proper instances | BORO, with a declared exception |
| [cmt-11](#cmt-11) | Locality | Relations owned by their source; inverses derived; views take an explicit context | SysFEAT, KerML |
| [cmt-12](#cmt-12) | Existential dependence | An existence constraint on every semantic relation: each relation is either dependent or independent | SysFEAT |
| [cmt-13](#cmt-13) | Possibilia | No stance yet | — |
| [cmt-14](#cmt-14) | Terms and concepts | Terms and vocabularies kept distinct from the concepts they designate | SBVR |

---

<a id="cmt-01"></a>
## cmt-01 · Aim

**Statement.** The SysFEAT upper ontology describes what exists: individuals extended in space and time, and the classes, properties and relations that hold of them. It does not describe a language, a data model or a modelling notation. Models, data and diagrams are themselves things that exist and can be described, but they are not what the upper ontology is about.

**Justification.** Data exchange across an industrial supply chain needs a reference that does not depend on any one tool or notation. Only a description of the things themselves (the aircraft, the part, the test, the organisation) can arbitrate between two models of them.

**Lineage.** Adopted from BORO (grounding in physical reality) and ISO 15926-2.


<a id="cmt-02"></a>
## cmt-02 · Layering: logical substrate and ontology

**Statement.** SysFEAT has two layers.

1. The *predication substrate* (Element, Linkage, universe levels) is a logical framework. It says how anything can be classified, linked and composed. Like a logic, it makes no ontological commitment: an Element is neither an entity nor a relation, neither concrete nor abstract.
2. The *upper ontology* starts at Entity. All commitments in this document apply to Entity and below: individuals at level M0 and their classes at levels M1 and above.

**Justification.** Separating the logical framework from the ontology lets the same mechanism serve every level and every domain extension, while keeping the commitments few and explicit. The primitives are Element, Linkage and universe levels; any further primitive must be justified and its logical cost declared.

**Formal evidence.** Element [`23d5249e68510ff9`](SysFEAT/UpperOntology/23d5249e68510ff9.agda); Linkage [`0eb93b276855b2c1`](SysFEAT/UpperOntology/0eb93b276855b2c1.agda); Entity and Relation [`e8b2f7c7673d36d1`](SysFEAT/UpperOntology/e8b2f7c7673d36d1.agda).


<a id="cmt-03"></a>
## cmt-03 · Space and time

**Statement.** SysFEAT is four-dimensional. An individual is its whole extent in space and time. A Whole Life Individual includes its past and future and is not the temporal slice of any other individual. An Individual State is a temporal slice (temporal part) of a Bounded Individual. Change is the difference between successive states of the same individual.

**Justification.** Four-dimensionalism gives one identity criterion for individuals (their extent), treats change without special primitives, and matches the life-cycle view of engineered items (as designed, as built, as maintained).

**Lineage.** Adopted from BORO, West (*Developing High Quality Data Models*) and ISO 15926-2 (`whole_life_individual`, `arranged_individual`).

**Formal evidence.** WholeLifeIndividual [`342f74b166156e02`](SysFEAT/UpperOntology/342f74b166156e02.agda); BoundedIndividual [`28f07b2354be0d69`](SysFEAT/UpperOntology/28f07b2354be0d69.agda); IndividualState and `stateOf` [`29cd2db0661546c4`](SysFEAT/UpperOntology/29cd2db0661546c4.agda); StateClass [`342f43ae66156429`](SysFEAT/UpperOntology/342f43ae66156429.agda).


<a id="cmt-04"></a>
## cmt-04 · Time in the world

**Statement.** Time in SysFEAT is the time of the represented world: the life cycles of individuals are bounded by temporal boundings, and Past, Today and Future are temporal boundings of the world itself. The versioning of models and specifications is not ontological time; it belongs to model management.

**Justification.** Keeping the time of the world apart from the time of the model avoids confusing a change in the thing with a change in its description.

**Formal evidence.** TemporalBounding [`267b6a126675a0b9`](SysFEAT/UpperOntology/267b6a126675a0b9.agda); Past [`085717d25ed13f02`](SysFEAT/UpperOntology/085717d25ed13f02.agda), Today [`085717e35ed13f34`](SysFEAT/UpperOntology/085717e35ed13f34.agda), Future [`085717ea5ed13f63`](SysFEAT/UpperOntology/085717ea5ed13f63.agda).

<a id="cmt-05"></a>
## cmt-05 · Parts of individuals (M0)

**Statement.** At level M0, parthood between individuals satisfies General Extensional Mereology (GEM): parthood is a partial order, strong supplementation holds, and any non-empty collection of individuals has a sum (fusion). Two individuals with the same parts are identical. There is no null individual.

**Justification.** Extensional mereology gives individuals an integration-grade identity: two sources describing the same extent describe the same individual.

**Lineage.** Adopted from BORO and West.

**Formal evidence.** GEMAxioms and its extensionality theorems [`e8b2f7c7673d36d1`](SysFEAT/UpperOntology/e8b2f7c7673d36d1.agda); First Order Entity [`5425a2df6aa225cf`](SysFEAT/UpperOntology/5425a2df6aa225cf.agda).

<a id="cmt-06"></a>
## cmt-06 · Parts of classes (M1 and above)

**Statement.** Classes carry their own parthood, a template mereology (design decomposition, attributed bill of materials), declared through `classOfHolonymy` and `classOfMeronymy`. GEM is not assumed at class level. Membership (instance of) is distinct from parthood at every level.

**Justification.** A design decomposition says which kinds of parts an item of a kind has; it is not a sum of sets of individuals.

**Formal evidence.** ClassParthood in [`c463c6106aa23c35`](SysFEAT/UpperOntology/c463c6106aa23c35.agda).


<a id="cmt-07"></a>
## cmt-07 · Types and levels

**Statement.** SysFEAT is higher-order. Universe levels are used as type orders, with one linkage mechanism at every level: classes can classify classes, and classification, specialisation and parthood are declared the same way at every order. Classes may be non-well-founded: a class may be an instance of itself (Class of Entity is an instance of Class of Entity).

**Justification.** Industrial data mixes orders (a part, its part number, the class of part numbers). One mechanism at every level avoids order confusions and duplicated constructs.

**Lineage.** West (non-well-founded sets, *Ontology meets Business*, 2009); BORO multi-level work (KCL 2024).

**Formal evidence.** ClassOfElement [`20702b2568e9694d`](SysFEAT/UpperOntology/20702b2568e9694d.agda); ClassOfEntity [`20702bc568e969f4`](SysFEAT/UpperOntology/20702bc568e969f4.agda); Second-, Third-, Fourth-Order Class [`a599a7e46aa370fb`](SysFEAT/UpperOntology/a599a7e46aa370fb.agda), [`bab6c7346ad70999`](SysFEAT/UpperOntology/bab6c7346ad70999.agda), [`003302806ae27b7c`](SysFEAT/UpperOntology/003302806ae27b7c.agda).


<a id="cmt-08"></a>
## cmt-08 · Properties

**Statement.** Properties are classes of abstract entities, not classes of individuals. The instances of Property are property values (red, 12 kg, Top Secret); a property value has no proper instances: there are no instances of red, only red individuals. An individual bears a property value through `propertyOfIndividual`; a class of individuals is qualified by one through `qualifyingProperty`. Property values specialise one another (`specializedProperty`) and are classified by property types (`propertyClassification`), which are powertypes. Properties are not dependent particulars: SysFEAT has no inherence primitive and no moments or tropes.

**Justification.** Two properties can have exactly the same bearers and still differ (the classic case: "has a heart" and "has kidneys"). Making a property the class of its bearers would merge them. Typing the qualification from classes of individuals to properties also excludes a property qualifying another property, which a model where Property is a subtype of Individual Type allows (IDEAS `propertyOfType` between two properties) and which has no clear meaning.

**Lineage.** Adapted from MODEM/IDEAS (Property, PropertyType as powertype, `propertyOfIndividual`, `propertyOfType`) and ISO 15926-2 (`class_of_property`). Departs from IDEAS, where Property is a subtype of Individual Type.

**Formal evidence.** Property [`746ac18368905aa2`](SysFEAT/UpperOntology/746ac18368905aa2.agda); PropertyType [`87d3062666e33965`](SysFEAT/UpperOntology/87d3062666e33965.agda); PropertyValue [`b85efd0868df48b1`](SysFEAT/UpperOntology/b85efd0868df48b1.agda); `propertyOfIndividual` in Individual [`4df9512266826e23`](SysFEAT/UpperOntology/4df9512266826e23.agda); `qualifyingProperty` in ClassOfIndividual [`6aa8cbcb65b32971`](SysFEAT/UpperOntology/6aa8cbcb65b32971.agda).
<a id="cmt-09"></a>
## cmt-09 · Identity of individuals

**Statement.** Two individuals are identical if and only if they have the same spatio-temporal extent.

**Lineage.** Adopted from BORO.

**Formal evidence.** Follows from extensional mereology at M0 ([cmt-05](#cmt-05)).

<a id="cmt-10"></a>
## cmt-10 · Identity of classes

**Statement.** Classes are identified by their members: two classes with the same instances are the same class. The exception is classes that have no proper instances, such as Mixed-Order Entity, Abstract Entity and property values ([cmt-08](#cmt-08)): their identity is given by their definition.

**Justification.** Extensional identity of classes is what makes integration possible: two sources that classify the same things the same way use the same class. A class without proper instances has no extension to compare, so only its definition can identify it.

**Lineage.** Adopted from BORO, with the exception above declared.

**Formal evidence.** MixedOrderEntity [`6ef572f868f1366f`](SysFEAT/UpperOntology/6ef572f868f1366f.agda); AbstractEntity [`3aca52346aa6418d`](SysFEAT/UpperOntology/3aca52346aa6418d.agda).

<a id="cmt-11"></a>
## cmt-11 · Locality

**Statement.** A relation is a Linkage owned by its source: it is declared on the dependent side only, inverses are derived and never declared, so no redundant declaration can conflict. Questions of the form "all the properties of x" or "all the successors of x" take an explicit context as a parameter. Composite ownership (a part captive of its whole) is distinguished from referential ownership (a part shared between contexts).

**Justification.** Locality is required for modularity: a module can be checked and reused without knowing every other module that refers to its concepts.

**Lineage.** SysFEAT ([Locality Principle](https://framework.sysfeat.com/resources/framework/SysFEAT-TheoraticalFoundations-LocalityPrinciple.pdf)); KerML (owned features, composite features).

**Formal evidence.** Linkage [`0eb93b276855b2c1`](SysFEAT/UpperOntology/0eb93b276855b2c1.agda); LexicalScope [`a39aaa7f685e5118`](SysFEAT/UpperOntology/a39aaa7f685e5118.agda); AggregateBlock [`23d5c5ce68514283`](SysFEAT/UpperOntology/23d5c5ce68514283.agda).


<a id="cmt-12"></a>
## cmt-12 · Existential dependence

**Statement.** Existential dependence is not a semantic relation among others and not a category of entity. It is an existence constraint, set at the level of the syntax of relations, that applies to every semantic relation (classification, specialisation, holonymy, meronymy, ordering). Every relation is therefore either *dependent* (the source cannot exist without its target, as with a cardinality [1..1]) or *independent* (the source exists whatever its targets, as with [0..*]).

**Justification.** One constraint covers every case where other schools add a dedicated primitive (dependent particulars, inherence) or a dedicated relation. It also gives each relation a clear deletion semantics.

**Lineage.** SysFEAT. Rejects UFO's dependent particulars (moments) as the carrier of dependence.

**Formal evidence.** Structural aspects of relations, `existentialDependency` and `existentialIndependence`, in [`e8b2f7c7673d36d1`](SysFEAT/UpperOntology/e8b2f7c7673d36d1.agda) (section VI).

<a id="cmt-13"></a>
## cmt-13 · Possibilia

**Statement.** No stance yet on non-actual individuals. Today, non-actual things (planned configurations, designs not built) appear only as classes.


<a id="cmt-14"></a>
## cmt-14 · Terms and concepts

**Statement.** Terms, names and vocabularies are distinct from the concepts they designate. A concept may have several designations in several speech communities.

**Formal evidence.** Term [`67d36e746aa44590`](SysFEAT/UpperOntology/67d36e746aa44590.agda); Designation [`d2b1d3fd6ab779a3`](SysFEAT/UpperOntology/d2b1d3fd6ab779a3.agda); Vocabulary [`c0ad88b36b1689fa`](SysFEAT/UpperOntology/c0ad88b36b1689fa.agda); SpeechCommunity [`c0ad7e7a6b16875d`](SysFEAT/UpperOntology/c0ad7e7a6b16875d.agda).


---

<a id="relation-to-other-schools"></a>
## Relation to other schools

| School | Adopted | Adapted | Rejected |
| --- | --- | --- | --- |
| BORO | 4D, extensional identity of individuals and classes, grounding in reality | Multi-level types | — (exception declared for classes without proper instances) |
| ISO 15926-2 | Whole-life individuals, states, classes of properties | — | Single global relation set without locality |
| West | Non-well-founded classes, 4D | — | — |
| MODEM / IDEAS | Property types as powertypes, property of individual | Properties: classes of abstract entities rather than subtypes of Individual Type | Qualification of a property by a property |
| KerML | Owned features, composite versus referential ownership | — | Language-first stance |
| UFO | — | — | Dependent particulars (moments), inherence, constitution |

<a id="formalisation-status"></a>
## Formalisation status

This section changes with the code; the commitments above do not. At commit `a5da81e`:

| Id | State in Agda |
| --- | --- |
| cmt-03, cmt-08 | Typed; power-instance links postulated |
| cmt-04 | Typed; no ordering axioms between Past, Today and Future |
| cmt-05, cmt-09 | GEM not postulated at M0; non-trivial model in progress |
| cmt-02, cmt-06, cmt-07, cmt-11, cmt-12, cmt-14 | Typed under `--safe` |
| cmt-01, cmt-10 | Stated in documentation |
| cmt-13 | No stance yet |

<a id="changes"></a>
## Changes

| Version | Date | Change |
| --- | --- | --- |
| 0.1 | 2026-12-18 | First draft |
