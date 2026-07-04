output "budget_name" {
  description = "Name of the AWS budget."
  value       = aws_budgets_budget.monthly_cost.name
}

output "sns_topic_arn" {
  description = "SNS topic ARN used for billing notifications."
  value       = aws_sns_topic.billing_alerts.arn
}

output "billing_alarm_arn" {
  description = "CloudWatch billing alarm ARN."
  value       = aws_cloudwatch_metric_alarm.estimated_charges.arn
}
