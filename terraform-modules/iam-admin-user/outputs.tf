output "user_name" {
  description = "IAM user name."
  value       = aws_iam_user.this.name
}

output "user_arn" {
  description = "IAM user ARN."
  value       = aws_iam_user.this.arn
}

output "console_login_url" {
  description = "Default AWS console sign-in URL for the account."
  value       = "https://${data.aws_caller_identity.current.account_id}.signin.aws.amazon.com/console"
}

output "encrypted_password" {
  description = "PGP-encrypted initial console password."
  value       = aws_iam_user_login_profile.this.encrypted_password
  sensitive   = true
}

data "aws_caller_identity" "current" {}
