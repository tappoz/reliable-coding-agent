# Engineering with an AI Agent --- from idea to verified change

A disciplined, human-directed workflow for using an autonomous coding
agent to **ship better software faster**.

This repository contains two things:

-   `AGENTS.md` --- engineering standards and guardrails applied
    throughout the work.
-   `ag-task-interview/` --- a structured workflow for turning ideas
    into implementation-ready decisions, evidence-backed research, and
    reviewable changes.

The goal is not to let an agent make unchecked decisions. It is to
delegate the work machines are good at---exploration, synthesis,
implementation, analysis and verification---while keeping the engineer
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

### 1. Feature specification → implementation

For a feature the team has decided to pursue:

1.  **Explore** --- inspect the codebase and domain, identify
    constraints, unknowns, dependencies and possible approaches.
2.  **Challenge the specification** --- grill the proposed spec:
    question every assumption, decision, omission, ambiguity and
    inconsistency. Compare options, explain trade-offs, recommend a
    choice and ask the engineer to resolve open questions.
3.  **Implement** --- after the specification and decisions are agreed,
    implement against it. Follow the engineering standards, add/maintain
    BDD tests, verify behaviour, work on a Git branch and prepare a pull
    request.

### 2. Research → decision

For a possible feature or technology that has not yet been approved:

1.  **Explore** --- investigate the problem, codebase, alternatives and
    relevant technologies. Separate verified facts from hypotheses.
2.  **Report** --- produce a decision-ready research document and, where
    useful, a Jupyter notebook with reproducible analysis: absolute
    values, percentages, comparisons, assumptions and data sources.
3.  **Challenge the findings** --- grill the report, methodology, data,
    interpretations and recommendations. Expose uncertainty, challenge
    conclusions, compare options and trade-offs, and let the engineer
    decide what the evidence supports.

Research ends with an informed decision---not an automatic commitment to
build.

## The guardrails

`AGENTS.md` defines the engineering contract. It covers:

-   Clean, maintainable code and consistent conventions.
-   Useful, structured logging---not noisy or sensitive output.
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

-   [Pi coding agent ---
    documentation](https://github.com/badlogic/pi-mono/tree/main/packages/coding-agent/docs)
-   [Pi --- skills
    documentation](https://github.com/badlogic/pi-mono/blob/main/packages/coding-agent/docs/skills.md)
-   [Agent Skills specification](https://agentskills.io/)
-   [Matt Pocock --- Grill-Me](https://github.com/mattpocock/skills)
-   [Cucumber --- Behaviour-Driven
    Development](https://cucumber.io/docs/bdd/)
-   [GitHub --- About pull
    requests](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests)
