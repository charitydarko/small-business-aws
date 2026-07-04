variable "user_name" {
  description = "Name of the IAM administrative user to create."
  type        = string

  validation {
    condition     = length(trimspace(var.user_name)) >= 3
    error_message = "user_name must be at least 3 characters long."
  }
}

variable "pgp_key" {
  description = "PGP public key used to encrypt the generated initial console password."
  type        = string

  validation {
    condition     = length(trimspace(var.pgp_key)) > 0
    error_message = "pgp_key must not be empty."
  }
}

variable "path" {
  description = "IAM path for the administrative user."
  type        = string
  default     = "/"
}

variable "force_destroy" {
  description = "Whether to force destroy the IAM user even if access artifacts still exist."
  type        = bool
  default     = false
}

variable "password_reset_required" {
  description = "Whether the IAM user must change the password on first sign-in."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags to apply to the IAM user."
  type        = map(string)
  default     = {}
}
