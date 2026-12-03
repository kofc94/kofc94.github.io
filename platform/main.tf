# Bring the already-existing repository under OpenTofu management without
# recreating it. The import runs on the first `tofu apply`.
import {
  to = github_repository.this
  id = "kofc94.github.io"
}

# The repository itself. All settings below mirror the repository's current
# state, so importing it and running apply makes no changes to the repo — the
# only new thing this configuration introduces is the branch protection rule
# below. Adjust these values here (not in the GitHub UI) going forward.
resource "github_repository" "this" {
  name       = var.repository_name
  visibility = "public"

  has_issues    = true
  has_projects  = true
  has_wiki      = false
  has_downloads = false

  allow_merge_commit     = true
  allow_squash_merge     = true
  allow_rebase_merge     = true
  allow_auto_merge       = false
  delete_branch_on_merge = false

  # GitHub Pages: publish from the /docs folder on the main branch (classic
  # "deploy from a branch" mode). Do not remove this block, or Pages would be
  # torn down on the next apply.
  pages {
    build_type = "legacy"

    source {
      branch = "main"
      path   = "/docs"
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}

# Require pull requests (and block direct pushes) on the main branch.
resource "github_branch_protection" "main" {
  repository_id = github_repository.this.node_id
  pattern       = "main"

  required_pull_request_reviews {
    required_approving_review_count = var.required_approving_review_count
    dismiss_stale_reviews           = true
  }

  enforce_admins                  = var.enforce_admins
  require_conversation_resolution = true
  allows_deletions                = false
  allows_force_pushes             = false
}
