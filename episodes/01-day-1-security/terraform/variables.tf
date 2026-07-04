variable "aws_region" {
  description = "Primary AWS region for IAM-adjacent resources and general provider operations."
  type        = string
  default     = "eu-west-1"

  validation {
    condition     = can(regex("^[a-z]{2}-[a-z]+-\\d+$", var.aws_region))
    error_message = "aws_region must look like a valid AWS region identifier."
  }
}

variable "billing_alarm_region" {
  description = "AWS region for billing alarms. Billing metrics should be monitored from us-east-1."
  type        = string
  default     = "us-east-1"

  validation {
    condition     = var.billing_alarm_region == "us-east-1"
    error_message = "billing_alarm_region must be us-east-1 for AWS billing metrics."
  }
}

variable "project_name" {
  description = "Project name used in naming and tagging."
  type        = string
  default     = "small-business-cloud-stack"
}

variable "environment" {
  description = "Environment label for tags and naming."
  type        = string
  default     = "management"
}

variable "owner" {
  description = "Owner tag value for created resources."
  type        = string
}

variable "admin_user_name" {
  description = "IAM administrator user name to create."
  type        = string
  default     = "small-business-admin"
}

variable "admin_user_pgp_key" {
  description = "PGP public key used to encrypt the administrator's initial console password."
  type        = string

  validation {
    condition     = length(trimspace(var.admin_user_pgp_key)) > 0
    error_message = "admin_user_pgp_key must not be empty."
  }
}

variable "budget_email" {
  description = "Email address to receive AWS Budget and SNS notifications."
  type        = string

  validation {
    condition     = can(regex("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$", var.budget_email))
    error_message = "budget_email must be a valid email address."
  }
}

variable "monthly_budget_limit_usd" {
  description = "Monthly AWS Budget limit in USD."
  type        = number
  default     = 25

  validation {
    condition     = var.monthly_budget_limit_usd > 0
    error_message = "monthly_budget_limit_usd must be greater than 0."
  }
}

variable "monthly_billing_alarm_threshold_usd" {
  description = "EstimatedCharges threshold in USD for the CloudWatch billing alarm."
  type        = number
  default     = 20

  validation {
    condition     = var.monthly_billing_alarm_threshold_usd > 0
    error_message = "monthly_billing_alarm_threshold_usd must be greater than 0."
  }
}
