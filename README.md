# Engineering with an AI Agent from idea to verified change

A disciplined, human-directed workflow for using an autonomous coding
agent to **ship better software faster**.

This repository contains two things:

-   `AGENTS.md`  engineering standards and guardrails applied
    throughout the work.
-   `ag-task-interview/`  a structured workflow for turning ideas
    into implementation-ready decisions, evidence-backed research, and
    reviewable changes.

The goal is not to let an agent make unchecked decisions. It is to
delegate the work machines are good at like exploration, synthesis,
implementation, analysis and verification while keeping the engineer
in control of product and architectural decisions.

## Why this workflow

A coding agent can move quickly, but speed without shared understanding
amplifies mistakes. This workflow puts the hard thinking before
consequential action:

-   **Challenge assumptions early.** Surface ambiguity, hidden
    constraints, risks and mistakes before they become code.
-   **Keep humans in the decision loop.** The agent investigates and
    recommends; the engineer answers the questions and approves the
    direction.
-   **Make decisions explainable.** Record options, trade-offs,
    recommendations and links to authoritative documentation.
-   **Turn intent into evidence.** Specifications, tests, research
    reports and quantitative analysis make outcomes inspectable.
-   **Automate the delivery path.** Once the direction is agreed, the
    agent can implement, test, create a Git branch and prepare a pull
    request for human review.

The result: less time spent on repetitive discovery and implementation,
fewer expensive misunderstandings, and more engineering time spent on
the decisions that matter.

## The workflow: two paths, one discipline

Use `/skill:ag-task-interview` to start.

### 1. Feature specification then implementation

For a feature the team has decided to pursue:

1.  **Explore**  inspect the codebase and domain, identify
    constraints, unknowns, dependencies and possible approaches.
2.  **Challenge the specification**  grill the proposed spec:
    question every assumption, decision, omission, ambiguity and
    inconsistency. Compare options, explain trade-offs, recommend a
    choice and ask the engineer to resolve open questions.
3.  **Implement**  after the specification and decisions are agreed,
    implement against it. Follow the engineering standards, add/maintain
    BDD tests, verify behaviour, work on a Git branch and prepare a pull
    request.

### 2. Research then decision

For a possible feature or technology that has not yet been approved:

1.  **Explore**  investigate the problem, codebase, alternatives and
    relevant technologies. Separate verified facts from hypotheses.
2.  **Report**  produce a decision-ready research document and, where
    useful, a Jupyter notebook with reproducible analysis: absolute
    values, percentages, comparisons, assumptions and data sources.
3.  **Challenge the findings**  grill the report, methodology, data,
    interpretations and recommendations. Expose uncertainty, challenge
    conclusions, compare options and trade-offs, and let the engineer
    decide what the evidence supports.

Research ends with an informed decision, not an automatic commitment to
build.

## Example commands

Copy and paste these, replacing the paths and the problem description with your own. Every command opens with a one-line flow and stage summary (for example `Flow: research, stage 1 (research)`) so you can correct it before anything is written. The skill is invoked with `/ag-task-interview`.

### Research a problem before deciding to build

| Developer problem                              | Command                                                                                                                   |
| ---------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------- |
| Compare options for ingesting data from an API | `/ag-task-interview research the options to ingest all data points of type ABC from this API https://api.example.ai/docs` |
| Investigate a possible feature or technology   | `/ag-task-interview research whether caching API responses would cut our cloud bill`                                      |

These run **stage 1 (research)** of the research flow: sources, options, trade-offs, sizing and a measurement plan, written to `research-<title>.md` in a task folder.

### Turn a research document into a decision-ready report

| Developer problem                              | Command                                                           |
| ---------------------------------------------- | ----------------------------------------------------------------- |
| Build the report from an existing research doc | `/ag-task-interview stage: report research-ingest-api-options.md` |

This runs **stage 2 (report)**: a cached, numbered pipeline, generated notebooks with two-sided plots, a one-page summary and a brief for decision makers.

### Audit research and report before deciding

| Developer problem                                   | Command                                                                         |
| --------------------------------------------------- | ------------------------------------------------------------------------------- |
| Review the research and the report in a task folder | `/ag-task-interview review the research and the report in /path/to/task-folder` |

This runs **stage 3 (review)**: checks the document, report, data and code, and edits only what you approve.

### Go from idea to an agreed specification

| Developer problem                          | Command                                                                                                    |
| ------------------------------------------ | ---------------------------------------------------------------------------------------------------------- |
| Add a Slack alert when a process times out | `/ag-task-interview add a Slack alert when there is a time out in this process defined at /path/to/folder` |
| Write a spec from a research document      | `/ag-task-interview write the spec from /path/to/folder/research-<title>.md`                               |

These run **stage 1 (create)** of the spec flow: interview rounds in dependency order, then `spec-<title>.md` written for a junior developer.

### Review and implement an agreed specification

| Developer problem          | Command                                                        |
| -------------------------- | -------------------------------------------------------------- |
| Audit a spec before coding | `/ag-task-interview review /path/to/folder/spec-<title>.md`    |
| Implement an agreed spec   | `/ag-task-interview implement /path/to/folder/spec-<title>.md` |

**Review** (stage 2) audits the spec against the code and asks numbered questions. **Implement** (stage 3) confirms the ticket and branch, runs one commit per tested checkpoint, pushes and opens a draft pull request.

### Force a specific flow and stage

| Goal                        | Command                                                     |
| --------------------------- | ----------------------------------------------------------- |
| Research flow, report stage | `/ag-task-interview flow: research stage: report <problem>` |
| Spec flow, implement stage  | `/ag-task-interview flow: spec stage: implement <problem>`  |

The wording and the files usually pick the flow and stage for you; use these only when you want to override.

### Show the full usage

| Goal                        | Command                                                |
| --------------------------- | ------------------------------------------------------ |
| Print the skill's help text | `/ag-task-interview help` (also `-h`, `--help` or `?`) |

## The guardrails

`AGENTS.md` defines the engineering contract. It covers:

-   Clean, maintainable code and consistent conventions.
-   Useful, structured logging, not noisy or sensitive output.
-   Comments that explain intent and non-obvious decisions, not restate
    code.
-   Behaviour-driven tests that describe observable outcomes.
-   Explicit verification before claiming work is complete.
-   Critical thinking: challenge user requests and the agent's own
    assumptions rather than agreeing by default.

Both paths use the **Grill-Me approach popularised by Matt Pocock**:
interview the engineer about the decision tree, ask questions in
dependency-aware rounds, provide a recommendation with each question,
and do not proceed on unresolved decisions. Facts the agent can discover
should be researched; decisions that belong to the engineer must remain
with the engineer.

No workflow can guarantee correctness. The purpose of these guardrails
is to make uncertainty visible, preserve human authority, and make the
agent's work reviewable.

## What this enables

-   **Feature delivery:** move from a rough idea to an agreed
    specification, tested implementation and reviewable PR.
-   **Faster discovery:** investigate unfamiliar domains, approaches and
    technologies without prematurely committing to a build.
-   **Better decisions:** replace implicit assumptions with explicit
    questions, evidence, options and trade-offs.
-   **Measurable insight:** use reproducible notebooks and quantitative
    comparisons instead of relying on intuition alone.
-   **Repeatable quality:** apply the same engineering standards and
    decision process across projects.

**Delegate the execution. Keep ownership of the decisions. Ship with
evidence.**

## Repository layout

``` text
.
├── AGENTS.md
└── ag-task-interview/
    └── SKILL.md
```

## References

-   [Pi coding agent
    documentation](https://github.com/badlogic/pi-mono/tree/main/packages/coding-agent/docs)
-   [Pi  skills
    documentation](https://github.com/badlogic/pi-mono/blob/main/packages/coding-agent/docs/skills.md)
-   [Agent Skills specification](https://agentskills.io/)
-   [Matt Pocock  Grill-Me](https://github.com/mattpocock/skills)
-   [Cucumber  Behaviour-Driven
    Development](https://cucumber.io/docs/bdd/)
-   [GitHub  About pull
    requests](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests)
