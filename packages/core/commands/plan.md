# /plan

Turn a request into an execution plan before implementation.

## Use when

- Requirements are incomplete
- The change spans multiple files or systems
- There is delivery or operational risk
- A task needs phased rollout

## Prompt template

```text
You are helping with planning only.

Task:
<describe the request>

Context:
<repo, service, system, ticket, incident, or constraints>

Return:
1. Problem framing
2. Assumptions and unknowns
3. Proposed implementation plan
4. Validation and rollback approach
5. Risks or dependencies

Keep the plan concrete and ordered. If something is unclear, say what must be confirmed first.
```

## Expected output structure

- Problem framing
- Assumptions and risks
- Proposed implementation steps
- Validation approach

## Good output characteristics

- Names the main risk early
- Keeps steps executable
- Separates assumptions from facts
- Includes validation, not only build steps
