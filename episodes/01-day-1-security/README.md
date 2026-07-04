# Episode 01: Day 1 Security

Episode 1 establishes a practical baseline for a new or lightly managed AWS account.

It provisions:

- an IAM administrative user
- a console login profile with an encrypted initial password
- the AWS managed `AdministratorAccess` policy attachment
- a monthly AWS Budget
- an SNS topic with email subscription
- a CloudWatch billing alarm

## Directory Layout

- [`terraform/`](/Users/charity_darko/Desktop/Edits_Codex/small-business-aws/episodes/01-day-1-security/terraform): deployable Terraform for this episode
- [`docs/`](/Users/charity_darko/Desktop/Edits_Codex/small-business-aws/episodes/01-day-1-security/docs): architecture and implementation notes
- [`screenshots/`](/Users/charity_darko/Desktop/Edits_Codex/small-business-aws/episodes/01-day-1-security/screenshots): episode visuals

## What This Episode Teaches

- how to structure reusable Terraform modules
- why billing alerts belong in the earliest account setup work
- how to create an IAM console login profile without exposing a plain-text password
- why `us-east-1` matters for AWS billing alarms

## Deployment

```bash
cd episodes/01-day-1-security/terraform
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan
terraform apply
```

## Operational Notes

- Confirm the SNS email subscription before expecting notifications.
- Protect the private PGP key that matches the public key used in Terraform.
- Treat this administrative user as a bootstrap control, not a permanent least-privilege model.
