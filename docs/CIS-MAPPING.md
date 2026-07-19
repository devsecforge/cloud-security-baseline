# CIS & NIST CSF Mapping

Each guardrail in this repo mapped to the relevant CIS Foundations Benchmark control and NIST CSF
function. Use this to demonstrate coverage to auditors and leadership.

## AWS (CIS AWS Foundations Benchmark)

| Guardrail (Terraform) | CIS control | NIST CSF | What it prevents |
|-----------------------|-------------|----------|------------------|
| `aws_s3_account_public_access_block` | 2.1.5 | PR.AC / PR.DS | Public S3 data exposure |
| `aws_ebs_encryption_by_default` | 2.2.1 | PR.DS-1 | Unencrypted data at rest |
| `aws_guardduty_detector` | 3.x (monitoring) | DE.CM | Missing threat detection |
| `aws_securityhub_account` | 1.x / 3.x | ID.RA / DE.CM | No continuous posture assessment |
| `aws_iam_account_password_policy` | 1.8–1.11 | PR.AC-1 | Weak credentials |

## Azure (CIS Microsoft Azure Foundations Benchmark)

| Guardrail (Policy) | CIS control | NIST CSF | What it prevents |
|--------------------|-------------|----------|------------------|
| `deny-public-storage.json` | 3.x | PR.AC / PR.DS | Anonymous blob access |
| `require-secure-transfer.json` | 3.1 | PR.DS-2 | Cleartext data in transit |
| `allowed-locations.json` | Governance | ID.GV | Data-residency / sprawl |

## How to use in an assessment
1. Map your **Statement of Applicability** controls to the rows above.
2. Evidence = policy assignment + compliance state (Azure) / Terraform state + Security Hub score (AWS).
3. Track exceptions with an owner, justification, and expiry.

> Control numbers reference current CIS Benchmark versions at time of writing — confirm against the
> version your organization is certifying to.
