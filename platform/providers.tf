provider "github" {
  # The organization that owns the repository. Authentication is read from
  # the GITHUB_TOKEN environment variable (e.g. `export GITHUB_TOKEN=$(gh auth token)`).
  # The token must belong to a user with admin rights on the repository.
  owner = var.github_owner
}
