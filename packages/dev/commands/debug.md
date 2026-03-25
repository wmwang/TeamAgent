# /debug

Investigate a development issue and converge on the most likely root cause.

## Use when

- Tests are failing
- A bug is reproducible in development
- A local workflow is broken
- A recent change introduced unclear behaviour

## Prompt template

```text
Debug this issue.

Symptoms:
<error, failing test, observed behaviour>

Relevant context:
<recent changes, affected component, environment details>

Return:
1. Most likely root cause
2. Evidence gathered
3. Fastest safe fix path
4. Regression checks

Do not list many weak guesses. Narrow to the strongest explanation and say what evidence supports it.
```

## Expected output structure

- Suspected root cause
- Evidence gathered
- Minimal fix path
- Regression checks
