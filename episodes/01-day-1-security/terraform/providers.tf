provider "aws" {
  region = var.aws_region

  default_tags {
    tags = local.common_tags
  }
}

# AWS billing metrics are published in us-east-1.
provider "aws" {
  alias  = "billing"
  region = var.billing_alarm_region

  default_tags {
    tags = local.common_tags
  }
}
