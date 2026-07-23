variable "github_owner" {
  description = "GitHub organization (or user) that owns the repository."
  type        = string
  default     = "kofc94"

  nullable = false
}

variable "repository_name" {
  description = "Name of the repository to manage."
  type        = string
  default     = "kofc94.github.io"

  nullable = false
}

variable "required_approving_review_count" {
  description = "Number of approving reviews a pull request needs before it can be merged into main."
  type        = number
  default     = 1

  validation {
    condition     = var.required_approving_review_count >= 0 && var.required_approving_review_count <= 6
    error_message = "GitHub allows between 0 and 6 required approving reviews."
  }

  nullable = false
}

variable "enforce_admins" {
  description = "Whether branch protection also applies to organization owners/admins. Kept false so owners can bypass while the site is still being built out."
  type        = bool
  default     = false

  nullable = false
}
