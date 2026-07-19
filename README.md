<div align="center">

# ☁️ Cloud Security Baseline

**Opinionated, policy-as-code security baselines for Azure & AWS — account/tenant guardrails mapped to the CIS Foundations Benchmarks and NIST CSF, with a CSPM operating model. Built from real multi-cloud enterprise experience.**

![CIS Benchmark](https://img.shields.io/badge/CIS_Foundations-Mapped-D22730?style=for-the-badge)
![Azure](https://img.shields.io/badge/Azure_Policy-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)
![AWS](https://img.shields.io/badge/AWS_Guardrails-FF9900?style=for-the-badge&logo=amazonwebservices&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge)

</div>

---

## 📖 Overview

Cloud breaches cluster around a short list of misconfigurations: public storage, missing encryption,
disabled logging, weak identity, and no baseline detection. This repo encodes the **preventive
guardrails** that stop those at the account/tenant level — as **Azure Policy** and **AWS
Terraform** — plus a **CSPM operating model** for the detective side. Preventive + detective =
defense in depth.

## 🧱 What's inside

| Area | Azure | AWS |
|------|-------|-----|
| **Storage** | Deny public blob access ([policy](azure/policies/deny-public-storage.json)) | Account-wide S3 public access block |
| **Encryption** | Require storage encryption / HTTPS ([policy](azure/policies/require-secure-transfer.json)) | EBS encryption by default |
| **Location** | Allowed regions only ([policy](azure/policies/allowed-locations.json)) | (pair with SCP region guardrail) |
| **Identity** | (Entra CA — see zero-trust repo) | Strong IAM password policy |
| **Detection** | Defender for Cloud | GuardDuty + Security Hub enabled |

AWS guardrails are shipped as Terraform in **[aws/terraform/](aws/terraform/)**.

## 🗺️ Framework mapping

**[docs/CIS-MAPPING.md](docs/CIS-MAPPING.md)** maps each guardrail to the relevant CIS Azure/AWS
Foundations Benchmark item and NIST CSF function — the language auditors and leadership expect.

## 🔭 CSPM operating model

**[docs/CSPM.md](docs/CSPM.md)** covers the detective layer: continuous posture assessment with
Microsoft Defender for Cloud & AWS Security Hub, a secure-score target, and a remediation workflow
(who owns findings, SLAs by severity, exception handling).

## 🚀 Usage

**AWS guardrails (Terraform):**
```bash
cd aws/terraform
terraform init
terraform plan      # review before applying to an account
terraform apply
```

**Azure policies:** assign the JSON definitions at the management-group or subscription scope via
Portal, Bicep, or `az policy definition create` + `az policy assignment create`. Start in **Audit**
`effect`, review compliance, then switch to **Deny**.

## 🧭 Rollout principles
- **Audit before Deny.** Every policy ships in audit mode; measure impact, then enforce.
- **Management-group / Organization scope.** Apply once at the top so new subscriptions/accounts
  inherit the baseline automatically.
- **Preventive + detective.** Guardrails stop misconfig; CSPM catches drift and the long tail.
- **Exceptions are tracked, time-boxed, and owned** — never silent.

## 📚 Contents
```
cloud-security-baseline/
├── azure/policies/*.json          # Azure Policy definitions
├── aws/terraform/*.tf             # account guardrails (GuardDuty, SecurityHub, S3 PAB, IAM, EBS)
├── docs/
│   ├── CIS-MAPPING.md             # CIS + NIST CSF mapping
│   └── CSPM.md                    # detective/posture operating model
├── .github/workflows/…            # fmt/validate + checkov (report)
└── README.md · LICENSE · CONTRIBUTING.md
```

## 🤝 Contributing & License
See **[CONTRIBUTING.md](CONTRIBUTING.md)**. Licensed **[MIT](LICENSE)** © 2026 devsecforge (S. Naz).

> ⚠️ Baselines are starting points. Test in a non-production subscription/account and align to your
> organization's risk appetite before enforcing.
