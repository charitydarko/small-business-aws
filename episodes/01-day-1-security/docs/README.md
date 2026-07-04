# Episode 1 Architecture Notes

Episode 1 is intentionally small in scope but foundational in effect. It combines identity, cost awareness, and notification plumbing into a single baseline deployment.

## Architecture Diagram

```mermaid
flowchart TD
    Dev["Developer"] --> TF["Terraform Root Module"]
    TF --> IAMMod["iam-admin-user Module"]
    TF --> BudgetMod["aws-budget-alert Module"]
    IAMMod --> IAMUser["IAM User"]
    IAMMod --> LoginProfile["Login Profile"]
    BudgetMod --> Budget["AWS Budget"]
    BudgetMod --> Topic["SNS Topic"]
    BudgetMod --> Email["Email Subscription"]
    BudgetMod --> Alarm["CloudWatch Billing Alarm"]
    Alarm --> Topic
```

## Design Choices

- Reusable logic lives in top-level modules so later episodes can consume it without copying code.
- The billing alarm is intended for `us-east-1` because AWS billing metrics are published there.
- The initial console password is encrypted with PGP rather than exposed directly.
- Tags are composed in the root module so the episode defines ownership and context explicitly.

## Follow-On Opportunities

Natural extensions for later episodes include:

- IAM groups and role-based access
- MFA-related guardrails
- CloudTrail and Config baselines
- account-level logging and central alert routing
