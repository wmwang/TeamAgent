# /doc-sync

Use this command to keep docs aligned with delivered changes.

## Use when

- A workflow changed
- A deploy or incident revealed missing knowledge
- A new engineer would struggle without more context
- A change altered setup, operations, or debugging steps

## Prompt template

```text
Update the documentation scope for this change.

Change summary:
<what changed>

Current docs:
<README, runbook, onboarding, architecture notes, or none>

Return:
1. Docs that should be updated
2. Missing knowledge to add
3. Suggested edits or sections
4. Whether a new runbook or FAQ entry is needed
```

## Expected output structure

- Files that should be updated
- Missing runbook or onboarding notes
- Suggested edits for consistency

## Team defaults

When relevant, prefer updating one of these artifacts:

- README
- onboarding guide
- runbook
- incident summary
- API change note
- release checklist
