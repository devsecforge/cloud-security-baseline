# Contributing

Baselines improve with real-world feedback.

- **New guardrail:** add the Terraform/Policy, map it in [docs/CIS-MAPPING.md](docs/CIS-MAPPING.md),
  and default any enforcing policy to **Audit** (not Deny).
- **Terraform:** run `terraform fmt -recursive`; keep it Checkov-clean where practical.
- **Azure Policy:** parameterize the `effect` (Audit/Deny/Disabled) so consumers can roll out safely.
- **No real IDs/secrets** — placeholders only.

Test in a non-production subscription/account before proposing enforcement. Contributions are
MIT-licensed and provided as reference material, not compliance guarantees.
