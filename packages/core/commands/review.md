# /review

Review a change with bug risk, regression risk, and operational impact as the primary focus.

## Use when

- Before merge
- Before release
- After a large refactor
- During incident follow-up

## Prompt template

```text
Review this change like a senior engineer.

Scope:
<files, PR summary, or change description>

Focus:
- bugs
- regressions
- missing tests
- operational risk

Return findings first, ordered by severity.
For each finding include:
- what is wrong
- why it matters
- where it appears
- what should be checked or changed

If there are no findings, say that explicitly and note residual risks or test gaps.
```

## Expected output structure

- Findings ordered by severity
- Behavioural regressions
- Missing tests
- Operational risks

## Review standard

- Findings first
- No generic praise
- Evidence over speculation
- Mention test gaps even if code looks correct
