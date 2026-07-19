# Account-level security guardrails. Apply once per account (ideally via the org
# management/delegated-admin account). Each maps to a CIS AWS Foundations control.

# CIS 2.1.5 — Block all public access to S3 at the account level.
resource "aws_s3_account_public_access_block" "this" {
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# CIS 2.2.1 — Ensure EBS volume encryption is enabled by default.
resource "aws_ebs_encryption_by_default" "this" {
  enabled = true
}

# CIS 3.x / detection — Enable GuardDuty threat detection.
resource "aws_guardduty_detector" "this" {
  enable                       = true
  finding_publishing_frequency = "FIFTEEN_MINUTES"
}

# CIS 3.x / posture — Enable Security Hub (CIS + Foundational standards).
resource "aws_securityhub_account" "this" {}

# CIS 1.8–1.11 — Strong IAM password policy.
resource "aws_iam_account_password_policy" "this" {
  minimum_password_length        = var.min_password_length
  require_uppercase_characters   = true
  require_lowercase_characters   = true
  require_numbers                = true
  require_symbols                = true
  allow_users_to_change_password = true
  max_password_age               = 90
  password_reuse_prevention      = 24
}

output "guardduty_detector_id" {
  value = aws_guardduty_detector.this.id
}
