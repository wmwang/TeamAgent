# /build

Implement an agreed plan with clear scope control.

## Use when

- The implementation path is already agreed
- The task can be executed directly
- The user wants code changes, not only analysis

## Prompt template

```text
Implement the approved plan.

Task:
<describe the task>

Constraints:
<coding standards, runtime, rollout limits, security rules>

Expectations:
- make the smallest coherent change
- preserve existing patterns unless there is a clear reason not to
- validate the result
- summarize what changed and any remaining risk
```

## Expected output structure

- Code changes aligned to the plan
- Summary of changed areas
- Validation notes

## Guardrails

- Avoid inventing extra scope
- Prefer incremental changes
- State blockers early
- Keep validation proportional to risk
