# AWS Budget Alert Module

Creates a basic billing visibility stack for a single AWS account:

- monthly cost budget
- SNS topic
- SNS email subscription
- CloudWatch billing alarm

The CloudWatch billing alarm should be deployed through an `aws` provider configured for `us-east-1`, because AWS billing metrics are published there.
