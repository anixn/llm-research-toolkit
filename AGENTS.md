# Toolkit agent rules

This directory is the Research Workflow Toolkit. It is the source of the
standards used by research projects. `create_project.bat` writes a separate
project-specific `AGENTS.md` into each new project root; this file governs work
on the toolkit itself.

Before changing a rule or document, read:

- `WORKFLOW.md` for project structure, naming, runs, data documentation, and
  handover.
- `WRITING.md` for writing and communication rules.
- `FIGURES.md` for figure and map rules.
- `PRIOR_ART.md` for novelty and validation rules.
- `VERIFICATION.md` for claim ledgers, fact-audit tiers, and audit records.
- `README.md` for the document map.

## Rules for toolkit changes

- Change a rule only in its owning document.
- Use the owning prefix: `R` for workflow, `P` for prior art, `W` for writing,
  `F` for figures, and `V` for verification.
- Variable-level data documentation is part of WORKFLOW.md R4 and its
  `DATA_DICTIONARY` template; there is no separate data standard and no `D`
  prefix.
- Keep the meaning of `MUST`, `SHOULD`, and `MAY` consistent with WORKFLOW.md.
- Update every cross-reference and the toolkit version when behaviour changes.
- Update the project router written by `create_project.bat` if the standards
  layout or file names change.
- Keep one source of truth. Remove superseded rules instead of adding parallel
  ones.
- Update `assets/README.md` if a fixed asset changes.
- After editing, run `python verify_toolkit.py` and check all Markdown links
  and version strings across the toolkit.
- Record each audit as a dated `AUDIT-*.md` file in the toolkit's `.audits/`
  folder (VERIFICATION.md V6); audits are records, not standards.
- Do not rewrite user-provided assets unless the change is requested and
  recorded.
