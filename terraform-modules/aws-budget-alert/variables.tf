variable "budget_name" {
  description = "Name of the monthly AWS cost budget."
  type        = string

  validation {
    condition     = length(trimspace(var.budget_name)) >= 3
    error_message = "budget_name must be at least 3 characters long."
  }
}

variable "budget_limit_amount" {
  description = "Monthly AWS budget limit in USD."
  type        = number

  validation {
    condition     = var.budget_limit_amount > 0
    error_message = "budget_limit_amount must be greater than 0."
  }
}

variable "budget_email" {
  description = "Email address that will receive budget and SNS notifications."
  type        = string

  validation {
    condition     = can(regex("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$", var.budget_email))
    error_message = "budget_email must be a valid email address."
  }
}

variable "monthly_billing_alarm_threshold" {
  description = "Threshold in USD for the CloudWatch EstimatedCharges billing alarm."
  type        = number

  validation {
    condition     = var.monthly_billing_alarm_threshold > 0
    error_message = "monthly_billing_alarm_threshold must be greater than 0."
  }
}

variable "sns_topic_name" {
  description = "Name of the SNS topic used for billing notifications."
  type        = string
}

variable "tags" {
  description = "Tags to apply to supported resources."
  type        = map(string)
  default     = {}
}
