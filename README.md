# Small Business Cloud Stack on AWS

`small-business-aws` is the companion repository for the YouTube series **Small Business Cloud Stack on AWS**. It is designed as a long-lived open-source project that shows how to build a practical AWS foundation for small businesses using Terraform, with each episode adding a focused, production-oriented increment.

The goal is simple: make every episode usable on its own while keeping the repository coherent as the series grows from a handful of lessons to dozens of infrastructure topics. The structure, naming, reusable modules, and documentation are all intended to scale cleanly as new episodes are published.

## Why This Repository Exists

Small businesses often need cloud patterns that are:

- understandable without a large platform team
- opinionated enough to be safe
- affordable to operate
- modular enough to extend over time

This repository exists to turn those principles into working, reviewable infrastructure code. Instead of isolated snippets, the series uses a single repository that grows over time and preserves context between episodes.

## Project Principles

- Build with production habits from day one.
- Prefer readable Terraform over clever Terraform.
- Separate reusable logic from episode-specific composition.
- Keep costs visible and explicitly documented.
- Treat security, naming, and documentation as first-class concerns.

## Series Roadmap

The current roadmap is organized by episode folders under [`episodes/`](/Users/charity_darko/Desktop/Edits_Codex/small-business-aws/episodes).

1. `01-day-1-security`
   Day 1 account security baseline with an administrative IAM user, AWS Budget notifications, and billing alarms.
2. `02-static-website`
   Static website hosting patterns for low-cost public workloads.
3. `03-networking`
   VPC design, subnets, routing, and foundational network controls.
4. `04-compute`
   Compute patterns for small business applications.
5. `05-database`
   Managed database foundations and operational guardrails.
6. `06-monitoring`
   Logging, metrics, alarms, and visibility patterns.

Future episodes will continue to add focused examples under the same structure without changing the repository layout.

## Repository Structure

```text
small-business-aws/
├── .github/
│   ├── ISSUE_TEMPLATE/
│   ├── PULL_REQUEST_TEMPLATE.md
│   └── workflows/
├── assets/
├── diagrams/
├── docs/
├── episodes/
│   ├── 01-day-1-security/
│   │   ├── docs/
│   │   ├── screenshots/
│   │   ├── terraform/
│   │   └── README.md
│   ├── 02-static-website/
│   ├── 03-networking/
│   ├── 04-compute/
│   ├── 05-database/
│   └── 06-monitoring/
├── examples/
├── screenshots/
├── terraform-modules/
│   ├── aws-budget-alert/
│   └── iam-admin-user/
├── .gitignore
├── LICENSE
└── README.md
```

## Architecture Overview

Episode 1 establishes a minimal but meaningful AWS account baseline:

- Terraform manages the configuration.
- A reusable IAM module creates an administrative user and console login profile.
- A reusable budget module creates a monthly AWS Budget, an SNS topic, an email subscription, and a CloudWatch billing alarm.
- Shared tags make ownership and cost context explicit.

### Episode 1 Flow

```mermaid
flowchart TD
    Developer["Developer"] --> Terraform["Terraform"]
    Terraform --> AWS["AWS Account"]
    AWS --> IAM["IAM Admin User + Login Profile"]
    AWS --> Budget["AWS Budget"]
    Budget --> SNS["SNS Topic + Email Subscription"]
    AWS --> CloudWatch["CloudWatch Billing Alarm"]
    CloudWatch --> SNS
```

### Repository Composition Model

```mermaid
flowchart LR
    Modules["terraform-modules"] --> Episodes["episodes/*/terraform"]
    Episodes --> Docs["Episode Documentation"]
    Episodes --> Screens["Episode Screenshots"]
```

## Prerequisites

Before using this repository, make sure you have:

- an AWS account
- permissions to create IAM users, budgets, SNS topics, and CloudWatch alarms
- Terraform `1.15.7`
- AWS provider credentials configured locally
- a PGP public key for securely creating the initial IAM console password

Terraform `1.15.7` is pinned because it is the latest stable Terraform release listed on HashiCorp Releases as of July 4, 2026.

## AWS Account Setup

For the first episode, use an AWS account that you control directly. Recommended preparation:

1. Sign in as the account root user only for initial account setup tasks.
2. Enable MFA on the root user before creating any IAM users.
3. Confirm billing access for IAM users is enabled in the AWS account billing preferences if you want the created administrator to review billing resources.
4. Generate or provide a trusted PGP public key for the initial console password encryption flow.

## Installation

Clone the repository and move into the Episode 1 Terraform directory:

```bash
git clone git@github.com:charitydarko/small-business-aws.git
cd small-business-aws/episodes/01-day-1-security/terraform
```

## Configuration

Copy the example variables file and update it for your environment:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Key settings you will need to review:

- `aws_region`
- `billing_alarm_region`
- `project_name`
- `environment`
- `owner`
- `admin_user_name`
- `admin_user_pgp_key`
- `budget_email`
- `monthly_budget_limit_usd`
- `monthly_billing_alarm_threshold_usd`

## Terraform Init

```bash
terraform init
```

## Terraform Plan

```bash
terraform plan
```

Review the plan carefully. Pay special attention to:

- IAM user naming
- the budget threshold
- the billing alarm threshold
- notification email address
- tags applied to resources

## Terraform Apply

```bash
terraform apply
```

After apply completes:

1. confirm the budget exists in the AWS Billing console
2. confirm the SNS email subscription was received and accepted
3. retrieve and decrypt the encrypted console password output using the matching private key
4. sign in with the new IAM user and rotate credentials as required by your security policy

## Terraform Destroy

```bash
terraform destroy
```

Destroy is useful for lab environments. For long-lived accounts, remove resources intentionally and verify whether the IAM user or notifications should remain in place before tearing everything down.

## Directory Guide

- [`docs/`](/Users/charity_darko/Desktop/Edits_Codex/small-business-aws/docs): repository-level documentation and standards notes
- [`assets/`](/Users/charity_darko/Desktop/Edits_Codex/small-business-aws/assets): static assets used in documentation or future episodes
- [`diagrams/`](/Users/charity_darko/Desktop/Edits_Codex/small-business-aws/diagrams): architecture diagrams and diagram source material
- [`screenshots/`](/Users/charity_darko/Desktop/Edits_Codex/small-business-aws/screenshots): repository-level screenshots
- [`examples/`](/Users/charity_darko/Desktop/Edits_Codex/small-business-aws/examples): focused reference examples that are not tied to one episode
- [`terraform-modules/`](/Users/charity_darko/Desktop/Edits_Codex/small-business-aws/terraform-modules): reusable Terraform building blocks used by multiple episodes
- [`episodes/`](/Users/charity_darko/Desktop/Edits_Codex/small-business-aws/episodes): episode-specific code, docs, and screenshots

## Screenshots

Screenshot directories are included so each episode can document actual console views, plans, and results over time.

Current locations:

- [`screenshots/`](/Users/charity_darko/Desktop/Edits_Codex/small-business-aws/screenshots)
- [`episodes/01-day-1-security/screenshots/`](/Users/charity_darko/Desktop/Edits_Codex/small-business-aws/episodes/01-day-1-security/screenshots)

## Architecture Diagrams

Repository and episode diagrams live in:

- [`diagrams/`](/Users/charity_darko/Desktop/Edits_Codex/small-business-aws/diagrams)
- [`episodes/01-day-1-security/docs/`](/Users/charity_darko/Desktop/Edits_Codex/small-business-aws/episodes/01-day-1-security/docs)

## Common Mistakes

- Running the billing alarm in a region other than `us-east-1`.
- Supplying a malformed or unusable PGP key for the IAM login profile.
- Forgetting to confirm the SNS email subscription.
- Setting budget thresholds without understanding real monthly AWS usage patterns.
- Using administrative credentials more broadly than necessary after the initial bootstrap phase.

## Troubleshooting

### `terraform validate` fails before provider installation

Run:

```bash
terraform init
terraform validate
```

### Billing alarm does not appear

CloudWatch billing metrics are published in `us-east-1`. Make sure the billing alarm provider alias is set to `us-east-1`.

### No email notifications are received

Check:

- the email address in `budget_email`
- the SNS subscription confirmation status
- whether the threshold was actually crossed

### IAM password cannot be used

The login profile password is output in encrypted form. Decrypt it with the private key that matches `admin_user_pgp_key`, then complete the first sign-in flow and reset the password.

## Security Notes

- Treat this repository as infrastructure code, not as a secret store.
- Never commit AWS access keys, decrypted passwords, or state files containing sensitive values.
- The Episode 1 administrator user is intentionally high privilege for bootstrap purposes. Reduce or replace broad permissions as the series matures and workload-specific roles are introduced.
- The initial console password is encrypted with a PGP public key. That avoids storing a plain-text password in Terraform output.

## AWS Cost Notes

- The resources in Episode 1 are low cost, but not always zero cost.
- AWS Budgets may incur charges depending on account usage and AWS pricing changes.
- SNS email notifications are typically inexpensive, but you should still review AWS pricing for your region and usage profile.
- CloudWatch alarms can incur small recurring charges.

Always confirm current pricing before using the code in production accounts.

## Contributing

Contributions are welcome if they improve correctness, readability, security, or maintainability.

Recommended workflow:

1. open an issue for significant changes
2. create a focused branch in your own fork
3. keep pull requests small and reviewable
4. include documentation updates with code changes
5. run formatting and validation before submitting

The repository includes issue templates, a pull request template, and CI checks to keep changes consistent.

## Future Roadmap

Planned areas of growth include:

- reusable networking modules
- static website hosting patterns
- compute modules and deployment examples
- managed database patterns
- monitoring and alerting baselines
- reference architectures for common small business workloads

## Support

This repository is maintained as a public companion to the YouTube series. For bugs, documentation gaps, or feature requests, open a GitHub issue with enough detail to reproduce the problem or explain the proposed improvement.

## License

This project is licensed under the MIT License. See [`LICENSE`](/Users/charity_darko/Desktop/Edits_Codex/small-business-aws/LICENSE).
