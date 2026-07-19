# CSPM Operating Model

Guardrails prevent misconfiguration; **Cloud Security Posture Management (CSPM)** catches the drift,
the exceptions, and the long tail. This is the detective layer and the operating model around it.

## Tooling
- **Azure:** Microsoft Defender for Cloud — Secure Score, regulatory compliance dashboard
  (CIS/NIST/ISO), and recommendations with quick-fix remediation.
- **AWS:** Security Hub (CIS + AWS Foundational Security Best Practices) + GuardDuty findings,
  aggregated to a delegated-admin account.
- **Multi-cloud:** Defender for Cloud can also assess AWS/GCP for a single pane.

## Operating rhythm

| Cadence | Activity |
|---------|----------|
| Continuous | Findings stream to SIEM (Sentinel/Security Hub → EventBridge) |
| Daily | Triage new High/Critical findings; auto-remediate known-safe ones |
| Weekly | Secure-score review; assign remediation owners |
| Monthly | Compliance-standard drift review; report score trend to leadership |
| Quarterly | Exception review; benchmark version updates |

## Remediation SLAs (example)
| Severity | SLA to remediate |
|----------|------------------|
| Critical | 24–48 hours |
| High | 7 days |
| Medium | 30 days |
| Low | Backlog / risk-accept |

## Principles
- **Score is a trend, not a trophy.** Track direction over time; 100% is rarely the goal — risk-based is.
- **Auto-remediate the safe, ticket the rest.** Logic Apps / EventBridge for known-safe fixes.
- **Exceptions are first-class:** owner, business justification, compensating control, expiry date.
- **Feed findings to detection:** posture drift (e.g., public bucket created) should also raise a SOC alert.
