# Episodes

Each episode lives in its own directory so the repository can grow to dozens of installments without restructuring.

Episode layout convention:

- `README.md`: episode overview and usage notes
- `terraform/`: episode-specific Terraform composition
- `docs/`: supporting architecture or walkthrough notes
- `screenshots/`: visuals for the episode

Reusable logic should stay in [`terraform-modules/`](/Users/charity_darko/Desktop/Edits_Codex/small-business-aws/terraform-modules) unless there is a clear reason to keep it episode-local.
