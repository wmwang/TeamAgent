# /deploy-check

Use this command before deployment, rollback, or production change approval.

## Use when

- Before a release
- Before a risky config change
- Before a rollback
- When preparing a release checklist

## Prompt template

```text
Prepare a deployment readiness check.

Change:
<what is being deployed or changed>

Environment:
<service, region, infra dependencies, timing>

Return:
1. Preconditions
2. Main release risks
3. Smoke test checklist
4. Rollback criteria
5. Owner handoff notes

Keep it short enough to use during real release execution.
```

## Expected output structure

- Preconditions
- Release risks
- Smoke test checklist
- Rollback criteria
