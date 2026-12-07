# Toolkit agent rules

This directory is the Research Workflow Toolkit. It is the source of the
standards used by research projects. `create_project.bat` writes a separate
project-specific `AGENTS.md` into each new project root; this file governs work
on the toolkit itself.

Before changing a rule or document, read:

- `WORKFLOW.md` for project structure, naming, runs, and handover.
- `WRITING.md` for writing and communication rules.
- `FIGURES.md` for figure and map rules.
- `PRIOR_ART.md` for novelty and validation rules.
- `README.md` for the document map.

## Rules for toolkit changes

- Change a rule only in its owning document.
- Use the owning prefix: `R` for workflow, `P` for prior art, `W` for writing,
  and `F` for figures.
- Keep the meaning of `MUST`, `SHOULD`, and `MAY` consistent with WORKFLOW.md.
- Update every cross-reference and the toolkit version when behaviour changes.
- Update the project router written by `create_project.bat` if the standards
  layout or file names change.
- Keep one source of truth. Remove superseded rules instead of adding parallel
  ones.
- Update `assets/README.md` if a fixed asset changes.
- After editing, check all Markdown links and version strings across the
  toolkit.
- Do not rewrite user-provided assets unless the change is requested and
  recorded.
