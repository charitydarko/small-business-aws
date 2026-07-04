# IAM Admin User Module

Creates an IAM user intended for initial administrative bootstrap use, including:

- IAM user
- console login profile
- `AdministratorAccess` policy attachment

## Notes

- The login profile expects a PGP public key so the generated initial password can be encrypted.
- The user is intentionally broad in scope because this module supports early account bootstrapping. For mature environments, prefer narrower role-based access patterns.
