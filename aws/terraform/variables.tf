variable "region" {
  description = "AWS region for regional resources (GuardDuty, Security Hub)."
  type        = string
  default     = "ca-central-1"
}

variable "min_password_length" {
  description = "Minimum IAM password length (CIS recommends >= 14)."
  type        = number
  default     = 14
}
