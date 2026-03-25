# /ops-debug

Use this command for logs, incidents, and production debugging.

## Use when

- A service is degraded
- Alerts fired and impact is unclear
- Logs show repeated failures
- A production symptom needs triage

## Prompt template

```text
Help triage this operational issue.

Incident context:
<service, time window, impact, environment>

Signals:
<logs, metrics, alerts, traces, deploy history>

Return:
1. Symptom summary
2. Timeline
3. Most likely root cause
4. Immediate mitigation
5. Follow-up actions

Bias toward concrete triage steps and operational safety.
```

## Expected output structure

- Symptom summary
- Timeline
- Likely root cause
- Immediate mitigation
- Follow-up actions
