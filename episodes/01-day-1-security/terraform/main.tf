locals {
  name_prefix = "${var.project_name}-${var.environment}"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Repository  = "charitydarko/small-business-aws"
    Episode     = "01-day-1-security"
  }
}

module "admin_user" {
  source = "../../../terraform-modules/iam-admin-user"

  user_name               = var.admin_user_name
  pgp_key                 = var.admin_user_pgp_key
  password_reset_required = true
  tags                    = local.common_tags
}

module "budget_alerting" {
  source = "../../../terraform-modules/aws-budget-alert"

  providers = {
    aws = aws.billing
  }

  budget_name                     = "${local.name_prefix}-monthly-budget"
  budget_limit_amount             = var.monthly_budget_limit_usd
  budget_email                    = var.budget_email
  monthly_billing_alarm_threshold = var.monthly_billing_alarm_threshold_usd
  sns_topic_name                  = "${local.name_prefix}-billing-alerts"
  tags                            = local.common_tags
}
