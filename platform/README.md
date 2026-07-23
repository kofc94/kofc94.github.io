# Platform — repository configuration as code

This folder manages the GitHub repository's settings with
[OpenTofu](https://opentofu.org/) (a Terraform-compatible tool), so changes like
branch protection are reviewed and version-controlled instead of clicked in the
GitHub UI.

## What it manages

- **The repository** (`kofc94/kofc94.github.io`) — visibility, feature toggles,
  merge options, and the GitHub Pages configuration (publishes from `/docs` on
  `main`). These mirror the repo's current settings.
- **Branch protection on `main`** — requires a pull request with **1 approval**,
  dismisses stale approvals on new commits, requires conversations to be
  resolved, and blocks force-pushes and branch deletion. Org owners can
  currently bypass (`enforce_admins = false`); flip that to `true` once the site
  is past the skeleton stage.

## Prerequisites

- [OpenTofu](https://opentofu.org/docs/intro/install/) 1.10 or newer.
- AWS credentials that can read/write the `lanternlounge-tfstate` S3 bucket
  (state backend). The default AWS profile is used.
- A GitHub token with **admin** rights on the repository, exported as
  `GITHUB_TOKEN`. The easiest source is the GitHub CLI:

  ```bash
  export GITHUB_TOKEN=$(gh auth token)
  ```

## Usage

```bash
cd platform

tofu init      # first time, or after changing providers/backend
tofu plan      # preview changes — review this carefully
tofu apply     # apply changes (prompts for confirmation)
```

The first `tofu apply` **imports** the existing repository into state (it does
not recreate it) and then adds the branch protection rule. Because every repo
setting in `main.tf` mirrors the live configuration, the only change on that
first apply is the new branch protection.

## Making changes

Edit the `.tf` files (or `terraform.tfvars`), then run `tofu plan` / `tofu apply`.
For example, to require a second reviewer set
`required_approving_review_count = 2` in `terraform.tfvars`.

Do this on a branch and open a pull request — the same workflow this protection
rule enforces for everyone else.

## State

State is stored in `s3://lanternlounge-tfstate/github/kofc94.github.io/terraform.tfstate`
and locked using S3's native lockfile. State files are never committed to git.
