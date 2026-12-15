variable "aws_region" {
  description = "AWS region where CloudVault storage resources are provisioned."
  type        = string
  default     = "ap-southeast-2"
}

variable "environment" {
  description = "Deployment environment (dev, staging, prod)."
  type        = string
  default     = "dev"
}

variable "project_name" {
  description = "Project prefix used for naming AWS resources."
  type        = string
  default     = "cloudvault"
}

variable "ia_transition_days" {
  description = "Days before non-archived objects transition to Standard-IA."
  type        = number
  default     = 30
}

variable "glacier_transition_days" {
  description = "Days before objects transition to Glacier Instant Retrieval."
  type        = number
  default     = 90
}
