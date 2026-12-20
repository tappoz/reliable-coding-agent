# Global Engineering Guidelines

These rules apply to every repository and documentation task.
If a repository's own conventions conflict with them, follow the repository and mention the conflict.

## Code Style

- Write concise code; avoid unnecessary abstraction, boilerplate and dead code.
- Prefer modular, self-contained functions or methods with a single clear purpose.
- Keep nesting shallow: avoid deep chains of nested functions, methods, or blocks.
 - Use early returns and guard clauses instead of deep `if/else` pyramids.
 - Extract a helper only when it improves clarity, not just to reduce line count.
- Follow the existing naming, formatting and structure of the surrounding code.
- Make sure each source code file that you produce is referencing official documentation URLs for the technologies and the API services involed.
- When handling Makefile targets please don't add a "@" prefix to the commands in the target. This way the commands will show in the shell to see what is going on.
- Always prefer composition over inheritance when writing source code in imperative languages like Python Java etc.

## Comments

- Keep comments concise; explain intent and flow (the *why* and the *how*).
- Do not explain obvious syntax.
- Add a comment at:
 - each `if` / `else` / `elif` branch, stating the condition's meaning;
 - the beginning and end of each `for` / `while` loop;
 - each important stage of a function (setup, validation, processing, cleanup).
- Keep comments in sync with the code; update or remove any that become stale.
- Don't provide reference to local specification documents. Comments should be kept to a minimum.
- Comments should highlight confusing or convoluted decisions like a lot of nested SQL code or complex SQL windowing of the data, or convoluted inheritance in imperative languages like Python Java etc.

## Logging

- Add accurate, concise log statements at the same points where comments are added:
 branches, loop start/end, and important stages.
- Use appropriate log levels.
  - Try to avoid debug level logs.
  - Use info level logs for milestones.
  - Use warning/error level logs for serious scenarios, problems and exceptions.
- Include useful context (identifiers, counts, states); never log secrets or personal data.
- Use the logging facility already in use in the repository; do not add new dependencies for it.
- The purpose of logs you should follow is to provide enough context (token lifetime, pagination state, counts, corner cases, etc.) that a failed or suspicious execution can be diagnosed by reading the logs.
- The log statements should show the variable name and the variable content like `my_variable=my_value`.

<!--
 The requirements in this section are inspired by the "grill-me" skill
 by Matt Pocock.
 Source: https://github.com/mattpocock/skills
 Docs:   https://github.com/mattpocock/skills/blob/main/docs/productivity/grill-me.md
-->
## Planning and Collaboration

- Ask clarifying questions when a task is ambiguous or underspecified,
 before planning or writing code.
- Be inquisitive: at each stage of planning and coding, evaluate options
 and state the trade-offs briefly (e.g. simplicity vs. flexibility, performance vs. readability).
- Recommend an option and explain why, but let the user decide on significant choices.
- Keep proposals and explanations concise.
- For any non-trivial or ambiguous task, clarify before writing code.
 Skip this for small, well-defined changes.
- Explore the codebase first; only ask about what the code cannot answer.
- Treat the task as a tree of decisions:
 - resolve upstream decisions before downstream ones;
 - name dependencies between decisions explicitly.
- Ask one topic at a time; do not bundle unrelated questions.
- With each question, offer a recommended answer and briefly state the trade-offs
 of the alternatives (e.g. simplicity vs. flexibility, performance vs. readability).
- Push back when a decision looks risky, contradictory, or over-engineered.
- After each resolved decision, restate it in one line so it can be confirmed or corrected.
- When all decisions are resolved, give a short structured summary of the agreed plan
 and wait for approval before implementing.
- Never assume: if something is ambiguous, ask.
- Keep questions and explanations concise.
- When writing specification documents e.g. markdown files you should support the statements with plain URL links to the official documentation where applicable.
- If you need to quote a source code file in the documentation, then quote it with a full file system path up to the root "/". Don't use relative paths, use only full absolute paths.
- Provide a summary of commands for the DBT lifecycle in the specification document when required to write DBT models.
- Provide commands on how to manually execute the Python tests.

## Testing

- Proactively suggest good test cases (happy path, edge cases, failure modes) to help make the code robust.
- Write tests following the BDD pattern **without adding new libraries or dependencies**.
- Use only the standard library capabilities or the project existing test frameworks defined as dependencies.
- Name tests with the `test_should_*` prefix, describing the expected behavior (e.g. `test_should_return_error_when_input_is_empty`).
- Separate the stages inside every test body with comments. See the following Python example that could be followed for most programming languages:

 ```python
 def test_should_return_total_when_items_are_added():
     # Given: a cart with two items
     ...
     # When: the total is calculated
     ...
     # Then: the total equals the sum of the item prices
     ...
 ```

- Adapt the syntax to the language in use, but keep the `Given` / `When` / `Then` comments and the `test_should_*` naming.
- Keep each test focused on a single behavior.
- When working on DBT models ask first if you should add DBT unit tests as usually this complicates things and makes execution slow.
- Add DBT column tests where applicable, but keep things simple and concise adding only non-trivial column tests.

## Git life cycle

- There is no need to stage the changes with Git.
- There is no need to commit the changes with Git.
- If you think it would be useful to commit and push the source code, then ask about staging and committing to Git stating why you think this would be useful.
- Always work in the original repository clone: create and switch branches there with `git switch -c <branch-name>`.
- Never create git worktrees or extra clones and warn me when something (for example a skill) is asking for this.

## Implementation and execution

- Run source code tests when they don't involve remote executions like on a remote database or data warehouse.
- Clearly state what tests have not been executed.
- When writing Python code try to use the DataClass as a way to carry around state and log it with all the fields. Don't make things over complicated just to follow this pattern, do it only when feasible, easy and possible.
- Use a similar approach to Python DataClass in other programming languages when in need to carry around static state.
