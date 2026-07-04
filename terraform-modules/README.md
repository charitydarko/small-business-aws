# Terraform Modules

Reusable Terraform modules live here. The intent is to keep episode folders focused on composition and documentation while shared infrastructure logic remains centralized and reusable.

Current modules:

- `iam-admin-user`
- `aws-budget-alert`

Module design conventions:

- explicit input variables with descriptions and validation where it improves safety
- clear outputs
- conservative defaults
- tags applied consistently where supported
- no embedded provider configuration inside modules
