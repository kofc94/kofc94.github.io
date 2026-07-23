output "repository_full_name" {
  description = "The full name (owner/repo) of the managed repository."
  value       = github_repository.this.full_name
}

output "repository_html_url" {
  description = "The repository's web URL."
  value       = github_repository.this.html_url
}

output "pages_url" {
  description = "The published GitHub Pages URL."
  value       = "https://${var.repository_name}/"
}

output "main_protected" {
  description = "Whether branch protection is active on main."
  value       = github_branch_protection.main.pattern == "main"
}
