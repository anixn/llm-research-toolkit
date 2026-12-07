# Toolkit Audit — llm-research-toolkit 3.7

**Object:** github.com/anixn/llm-research-toolkit, uncommitted working tree on
`55db624` ("Initial commit"): 7 modified files (AGENTS.md, FIGURES.md,
PRIOR_ART.md, README.md, WORKFLOW.md, WRITING.md, create_project.bat) plus
untracked VERIFICATION.md, verify_toolkit.py, `.gitignore`, and `.audits/`.
**Version audited:** 3.7 — 2026-12-07
**Date:** 2026-12-07
**Auditor:** automated agent audit, plus a fresh-context adversarial review
**Standard followed:** [VERIFICATION.md](../VERIFICATION.md) (V1–V7)
**Method:** full read of all documents; `verify_toolkit.py` run in the toolkit
and in a freshly generated project; seeded-defect test; external facts opened
at their sources; arithmetic recomputed; `create_project.bat` executed in a
temporary copy; independent review of the diff, with every finding fixed and
re-checked before this record was finalised.

## Result summary

**35 ledger rows: 35 PASS, 0 FAIL, 0 WARN. One item is unverifiable (version
provenance).**

The independent review raised 13 findings (one FAIL, the rest WARN/INFO); all
were fixed in this cycle and re-checked. No finding is left open.

This audit covers the adoption of VERIFICATION.md, the folding of the proposed
data standard into WORKFLOW.md R4/R7 (no separate `DATA.md`), the closure of
the eight defects recorded by the prior v3.6 audit, the adoption of the audit
checker, and the version bump to 3.7.

### Prior defects, closed

The prior audit called these D1–D8. They are shown as PD1–PD8 here so that
defect IDs are not confused with rule IDs. The prior audit was supplied as
`AUDIT-v3.6.md` (2026-12-07) and is not copied into the toolkit.

| ID | Prior problem | Fix now in place | Re-check |
|---|---|---|---|
| PD1 | `PRIOR_ART.md` named "Geof_Abstracts", a database that does not exist | P1 now names GeoRef | GeoRef confirmed at AGI; checker guards the old string |
| PD2 | Hydrologist's surname misspelled "Kleměs" | Annex now reads Klemeš | DOI resolved to Klemeš (1986); checker guards the old form |
| PD3 | Validation statement pointed to WORKFLOW.md R6 | P6 now points to R5 | R5 owns "A computational success MUST NOT be described as scientific validation"; checker presence check |
| PD4 | Tol Muted listed 8 of its 9 canonical colours | `FIGURES.md` restores sand `#DDCC77` with a pale-colour note | Set equality with Tol's muted scheme, 9/9; checker presence check |
| PD5 | Flesch 25–45 labelled "Moderately difficult" | W3 now uses 30–45, "Difficult scientific prose" | Band table: 30–50 difficult, 0–30 very difficult; checker presence check |
| PD6 | Toolkit prose ignored its own em-dash ban | W3 states the ban applies to deliverable text, not toolkit documentation | Scope note present |
| PD7 | README template structure table omitted standard folders | README template lists `00`–`07` and the data dictionary | Compared with R1; checker presence check |
| PD8 | Reserved-name guard missed `COM¹²³`/`LPT¹²³` | `create_project.bat` adds `\u00B9\u00B2\u00B3` via a .NET regex escape | Rejection test below; checker presence check |

### Independent review findings, fixed

| # | Finding | Severity | Fix and re-check |
|---|---|---|---|
| X1 | V4 promised the checker could inspect a project deliverable; it only scanned the standards directory | WARN | V4 reworded: run the standards checker on the standards copy and a project checker on project records |
| X2 | R4 cited FIGURES.md F1 for variable-use and stable-identity rules that F1 does not contain | WARN | Variable use now cites F5; stable identity cites the Colour rules |
| X3 | R8 and the RUN_SUMMARY template had no field for excluded or flagged counts, although R4 requires them | FAIL | R8 item 4 and the RUN_SUMMARY template now require counts by flag |
| X4 | V3 implied the checker extracts every numeral and named entity | WARN | V3 now says grep or equivalent; the checker covers internal consistency |
| X5 | Checker blind spots: a second stale version line, a reintroduced D rule, and the `**Toolkit version:**` template form were not checked | WARN | Every version line is tested; D headings are rejected while DATA.md is absent; all template forms are tested |
| X6 | Known-bad patterns cannot express omission defects (missing colour, row, or regex alternative) | WARN | V5 distinguishes absence tests from presence checks; 9 presence checks added |
| X7 | The retired `D` prefix collided with defect IDs in the audit | WARN | Prior defects renamed PD1–PD8; V6 states defect IDs never reuse a rule prefix |
| X8 | R2 required lowercase snake_case for files but the fixed records use UPPER_SNAKE_CASE | WARN | R2 gained a "Fixed record file" row |
| X9 | Four DATA.md clauses were dropped rather than folded: preferred unit form, code reuse, QC thresholds and restated counts, project column check | WARN | All four restored in R4, R8, and V5 |
| X10 | Audit header and machine-output block were not exact | WARN | Header names the working tree; outputs below are verbatim or marked abridged |
| X11 | README `Data` template could not record access date or resolution, both required by R4 | INFO | Columns added |
| X12 | V1 placed the project claim ledger in PROJECT_STATUS.md "per R7", but R7 had no such row | INFO | R7 now names the claim-ledger summary |
| X13 | The name error did not explain reserved device names | INFO | `create_project.bat` now names CON, COM1, and LPT1 in the error |

### Data-standard consolidation

`DATA.md` is not shipped. Its rules keep one home (the supplied document
numbered them D1–D7):

| Data rule (retired numbering) | Now owned by |
|---|---|
| One dictionary per project | WORKFLOW.md R4 bullets, R7 record table, DATA_DICTIONARY template |
| Document every variable | WORKFLOW.md R4 row fields and template table |
| Units and CRS bound to data | WORKFLOW.md R4 and R5; FIGURES.md F5 |
| Codes, flags, identifiers | WORKFLOW.md R4, including renaming and reuse |
| QC recorded as data | WORKFLOW.md R4; R8 exclusion counts; RUN_SUMMARY field |
| Version datasets and bind processed to raw | WORKFLOW.md R4 and R6 |
| Mechanical schema check | WORKFLOW.md R5; VERIFICATION.md V5 project checks |

## Claim ledger

### A. Version, governance, and documents

| # | Claim | Check | Result |
|---|---|---|---|
| A1 | All six standards state 3.7 — 2026-12-07 | Checker: 10 version lines, 6 exact and 4 template form, every standard represented | PASS |
| A2 | README document map covers five standards and assets | All targets exist; 41 links and their anchors resolve | PASS |
| A3 | Prefixes R/P/W/F/V map one-to-one to owning documents; `D` is retired | Checker enforces the five ranges and rejects a D heading while DATA.md is absent | PASS |
| A4 | The toolkit ships the checker V5 promises | `verify_toolkit.py` uses only the standard library; `result: 0 FAIL, 0 WARN`, exit 0 | PASS |
| A5 | The checker also runs on a generated project | Project standards copy: `0 FAIL`, exit 0, 8/8 presence checks; project records need a project checker (V4) | PASS |
| A6 | Router, AGENTS.md, and README point agents to verification | Checker route-line test names all five routed standards; read of AGENTS.md and README | PASS |

### B. Rule structure and references

| # | Claim | Check | Result |
|---|---|---|---|
| B1 | Rule headings are sequential | Checker: R1–R10, P1–P7, W1–W10, F1–F9, V1–V7 | PASS |
| B2 | Every in-text rule reference resolves | 66 references on non-heading lines; none orphaned | PASS |
| B3 | The validation and split statements cite the rule that owns them | P6 cites R5; two checker presence checks fail if either pointer moves | PASS |
| B4 | Relative links and anchors resolve | 41 links checked, including GitHub-style `r5--...` anchors | PASS |
| B5 | Template structure table covers the standard layout | `00_project-info/` through `07_archive/` present; checker presence check | PASS |
| B6 | No document links to or names the withdrawn DATA.md | Grep sweep of scanned documents; none found | PASS |

### C. Data-dictionary integration

| # | Claim | Check | Result |
|---|---|---|---|
| C1 | One data dictionary, at `01_data/DATA_DICTIONARY.md` | R4 names the path; R1 tree and R7 record table repeat it; checker presence check | PASS |
| C2 | Dictionary is keyed to README `Data` rows | R4 and template both require the key | PASS |
| C3 | Every result or figure variable needs a dictionary row | R4 field list; FIGURES.md F5 forbids displaying an undocumented variable | PASS |
| C4 | Derived variables record inputs and producing script | R4 bullet; unknown derivation points to V2 | PASS |
| C5 | Units and CRS are explicit, native, single-form, and recorded | R4; preferred form recorded; converted values recomputed (V2 tier 1); F5 | PASS |
| C6 | Codes and QC flags have one authoritative table | R4 bullet; renaming or reuse is a schema change under R9; template has the table | PASS |
| C7 | Exclusions come from scripted flags and are counted | R4; R8 item 4; RUN_SUMMARY "Exclusions / flags" field | PASS |
| C8 | Raw version is repeated and processed files name one producer | R4; R6 one-producer rule | PASS |

### D. External facts and values changed

| # | Claim | Check (source; accessed 2026-12-07) | Result |
|---|---|---|---|
| D1 | GeoRef is a real geoscience bibliographic database | https://information.americangeosciences.org/georef/: AGI, since 1966, over 4.7 million references | PASS |
| D2 | The hydrologist is V. Klemeš, 1986, Hydrological Sciences Journal 31(1), 13–24 | https://doi.org/10.1080/02626668609491024 resolves to that title, author, journal, and pagination | PASS |
| D3 | Paul Tol Muted is a nine-colour scheme that includes sand `#DDCC77` | https://sronpersonalpages.nl/~pault/: nine muted colours, sand included; toolkit matches 9/9 | PASS |
| D4 | Flesch 30–45 is "difficult", not "moderately difficult" | https://www.readability.nl/readability: 30–50 difficult, 0–30 very difficult | PASS |
| D5 | The preprint server is now "ESS Open Archive (ESSOAr)" | https://essopenarchive.org/about and society guidance: "formerly ESSOAr" | PASS |
| D6 | Wikenigma is a community wiki, not a curated catalogue | https://wikenigma.org/: wiki-based, registered users edit; curator rejects unfalsifiable entries | PASS |
| D7 | .NET regex accepts `\u00B9` inside a character class | Local test: `COM` + U+00B9 returned codes 67,79,77,185 and matched the reserved pattern | PASS |
| D8 | F4 full-width figure remains 160 mm on A4 with 2.5 cm margins | 210 − 2 × 25 = 160 mm | PASS |

### E. Mechanical checks

| # | Claim | Check | Result |
|---|---|---|---|
| E1 | The checker catches regressions, not just clean files | Seeded test: 13 FAIL, exit 1 (version drift, stale line, D heading, R11, broken link, bad anchor, three known-bad strings, four presence guards) | PASS |
| E2 | Em-dash inventory is advisory and scoped | 77 occurrences counted; W3 scopes the ban to deliverable text | PASS |
| E3 | Colours, placeholders, references stay valid | 50 hex literals valid; no placeholder strings; no dangling reference | PASS |

### F. `create_project.bat`

| # | Claim | Check | Result |
|---|---|---|---|
| F1 | Reserved-name guard rejects superscript device names | Regex test: COM¹ and LPT³ rejected; COM0 and normal names accepted; checker presence check | PASS |
| F2 | Dated audit records are not copied into projects | Copy containing this audit, `.gitignore`, and setup files generated a project: 11 source files became 9; audit, `.audits/`, `.gitignore`, toolkit AGENTS.md, and setup script absent | PASS |
| F3 | Project standards contain the new standard and checker | Generated project holds all six standards plus `verify_toolkit.py`; no `.audits/`, `.gitignore`, toolkit AGENTS.md, or setup script | PASS |
| F4 | Router routes verification and states the V4 gate | Generated project AGENTS.md lists VERIFICATION.md and "V4 for claims"; checker route-line test | PASS |

## Machine output

Toolkit root, verbatim:

```text
==============================================================
info  version strings checked: 10 (6 exact, 4 template form)
info  rule headings sequential: F1-F9, P1-P7, R1-R10, V1-V7, W1-W10; 66 in-text references checked
info  markdown links checked: 41
info  hex colour literals checked: 50
info  no placeholder strings (TODO/XXX/【】/TBD)
info  known-bad patterns checked: 3 (0 found)
info  fixed-defect presence checks: 9/9 present
info  router routes the five routed standards
info  em-dash counts (advisory; W3 bans them in manuscripts, toolkit prose still uses them): FIGURES.md=21, PRIOR_ART.md=13, README.md=3, VERIFICATION.md=12, WORKFLOW.md=16, WRITING.md=12
==============================================================
result: 0 FAIL, 0 WARN (CLEAN) against llm-research-toolkit
```

Generated project standards copy, abridged (audit file and setup script are
excluded, so counts differ):

```text
info  version strings checked: 10 (6 exact, 4 template form)
info  rule headings sequential: F1-F9, P1-P7, R1-R10, V1-V7, W1-W10; 64 in-text references checked
info  markdown links checked: 40
info  hex colour literals checked: 48
info  known-bad patterns checked: 3 (0 found)
info  fixed-defect presence checks: 8/8 present
result: 0 FAIL, 0 WARN (CLEAN) against standards
```

Seeded-defect test on a temporary copy, abridged to the FAIL lines and the
result (the info lines are omitted):

```text
==============================================================
FAIL  version string mismatch in WORKFLOW.md: **Toolkit version:** 3.5 or a tagged release/commit
FAIL  version string mismatch in WORKFLOW.md: **Version:** 3.6 — 2026-12-05
FAIL  D rule headings found, but DATA.md is retired and absent: [1] (data rules live in WORKFLOW.md R4)
FAIL  dangling rule reference R11 (no such heading)
FAIL  PRIOR_ART.md: broken file link -> NOFILE.md
FAIL  PRIOR_ART.md: broken anchor -> WORKFLOW.md#nope
FAIL  PRIOR_ART.md: known-bad pattern 'Geof_Abstracts' -- nonexistent database name; use GeoRef or GEOBASE (audit closure table, prior defect PD1)
FAIL  PRIOR_ART.md: known-bad pattern 'Kleměs' -- misspelled surname; correct form is Klemeš (audit closure table, prior defect PD2)
FAIL  PRIOR_ART.md: known-bad pattern 'scientific validation (WORKFLOW.md R6)' -- wrong rule pointer; the rule lives in R5 (audit closure table, prior defect PD3)
FAIL  fixed-defect guard: Tol Muted lists all nine canonical colours, including #DDCC77
FAIL  fixed-defect guard: Klemeš is spelled correctly
FAIL  fixed-defect guard: the validation statement points to R5
FAIL  fixed-defect guard: the split statement points to R5
==============================================================
result: 13 FAIL, 0 WARN (NOT CLEAN) against toolkit
```

## Unverifiable or judgement-based items

- **Version provenance.** "Toolkit 3.7" is self-declared; the repository still
  holds a single commit and no tags or releases. The audited content is an
  uncommitted working tree. Commit and tag a release so "3.7 or a tagged
  release" becomes resolvable.
- **Semantic pointer attribution.** The checker proves that a reference
  resolves, not that every pointer attributes the statement correctly. The two
  critical pointers are presence-checked; the rest remain an audit judgement.
- **Readability targets.** 30–45 is an editorial policy target. The band label
  is verified; the target value itself is a toolkit decision.
- **Domain annex practices** (split-sample, flow signatures, blocked CV,
  hindcast skill, grouped CV, seed sensitivity) are required practice rather
  than sourced claims; unchanged from the prior audit.

## Re-audit triggers

1. Any change to a rule, template, asset, router, or checker.
2. Any version bump or release tag.
3. A rename, move, or ownership change of an external resource named in
   PRIOR_ART.md or FIGURES.md.
4. A change of drafting model or agent framework.
