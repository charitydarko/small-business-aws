output "admin_user_name" {
  description = "Created IAM administrator user name."
  value       = module.admin_user.user_name
}

output "admin_user_arn" {
  description = "Created IAM administrator user ARN."
  value       = module.admin_user.user_arn
}

output "admin_console_login_url" {
  description = "AWS console login URL for the account."
  value       = module.admin_user.console_login_url
}

output "admin_console_encrypted_password" {
  description = "PGP-encrypted initial console password for the IAM administrator."
  value       = module.admin_user.encrypted_password
  sensitive   = true
}

output "budget_name" {
  description = "AWS Budget name."
  value       = module.budget_alerting.budget_name
}

output "billing_alert_sns_topic_arn" {
  description = "SNS topic ARN used for billing notifications."
  value       = module.budget_alerting.sns_topic_arn
}

output "billing_alarm_arn" {
  description = "CloudWatch billing alarm ARN."
  value       = module.budget_alerting.billing_alarm_arn
}
