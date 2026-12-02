# Lexington Knights of Columbus — Council 94

Website for the Knights of Columbus Lexington Council 94, built with
[Jekyll](https://jekyllrb.com/) using a small hand-built theme (see
`_layouts`, `_includes`, `_sass` under [`docs/`](docs/)) designed to match
the council's previous site, and published via GitHub Pages. See
[`kofc94-migration.md`](kofc94-migration.md) for migration background and
status.

The site lives in the [`docs/`](docs/) folder.

## Local development

You need Ruby and Bundler installed. From the repository root:

```bash
cd docs
bundle install          # first time only — installs Jekyll and dependencies
bundle exec jekyll serve
```

Then open <http://localhost:4000> in your browser. The site rebuilds
automatically as you edit files (refresh the page to see changes).

> **Note:** if you change `_config.yml`, stop the server (`Ctrl+C`) and run
> `bundle exec jekyll serve` again — that file is only read at startup.

To just build the site without serving it:

```bash
cd docs
bundle exec jekyll build   # output goes to docs/_site (not committed)
```

## Adding a post to "News & Events"

News posts live in [`docs/_posts/`](docs/_posts/). To add one:

1. Create a new file in `docs/_posts/` named with the date and a short slug,
   using the format `YEAR-MONTH-DAY-title.markdown`, for example:

   ```
   docs/_posts/2026-07-23-summer-fundraiser.markdown
   ```

2. Start the file with front matter, then write the post body in Markdown:

   ```markdown
   ---
   title: "Summer Fundraiser"
   date: 2026-07-23 18:00:00 -0500
   categories: news
   ---

   Join us on Saturday for our annual summer fundraiser supporting local
   families and veterans. Details and tickets to follow.
   ```

   - **`title`** — shown as the post heading and in the News & Events list.
   - **`date`** — controls ordering; newest posts appear first.
   - **`categories: news`** — keep this so the post is grouped with council news.
   - No `layout` needed — posts automatically use the site's `post` layout
     (set in `_config.yml`).

3. Save the file. It will appear automatically on the
   [News & Events](https://lexingtonkofc.org/news/) page (`/news/`), newest
   first. Run `bundle exec jekyll serve` locally to preview it before pushing.

### Adding images and links to a post

The body of a post is written in [Markdown](https://www.markdownguide.org/basic-syntax/),
so you can add links and images with a few simple patterns.

**Links** use the form `[text to show](destination)`:

```markdown
Register on our [donation page](https://lexingtonkofc.org/donate/).
Email questions to <knightscouncil94@gmail.com>.
```

- Link to another page on this site with its path, e.g. `(/donate/)` or `(/halls/)`.
- Link to an outside website with the full address, e.g. `(https://example.org)`.

**Images** must first be added to the site, then referenced in the post:

1. Put the image file in [`docs/assets/images/`](docs/assets/images/) — for
   example `docs/assets/images/summer-picnic.jpg`. (When editing on GitHub, see
   "Uploading a file on GitHub" below.)
2. Reference it in the post body with an exclamation mark, alt text in square
   brackets, and the path in parentheses:

   ```markdown
   ![Members at the summer picnic](/assets/images/summer-picnic.jpg)
   ```

   The path always starts with `/assets/images/`. The alt text (the part in
   `[ ]`) describes the image for screen readers and is shown if the image
   fails to load.

3. You can make an image clickable by wrapping it in a link:

   ```markdown
   [![Buy tickets](/assets/images/tickets-banner.jpg)](https://example.org/tickets)
   ```

> **Tip:** keep photos reasonably sized (roughly 1–2 MB or less) so pages load
> quickly. Use lowercase file names with dashes instead of spaces.

## Publishing changes

**Please don't commit directly to `main`.** All changes should go through a
branch and a pull request (PR) so they can be reviewed before they go live.
When a PR is merged into `main`, GitHub Pages rebuilds and deploys the site
automatically within a minute or two.

### Using Git on your computer

1. Make sure you're up to date, then create a branch for your change:

   ```bash
   git checkout main
   git pull origin main
   git checkout -b add-summer-fundraiser
   ```

2. Make your edits (add a post, image, etc.), then commit and push the branch:

   ```bash
   git add .
   git commit -m "Add summer fundraiser post"
   git push -u origin add-summer-fundraiser
   ```

3. Open the pull request. The push command prints a link you can click, or run:

   ```bash
   gh pr create --fill        # requires the GitHub CLI (https://cli.github.com)
   ```

   You can also go to the repository on GitHub.com and click the **"Compare &
   pull request"** button that appears after pushing.

4. Once the PR is reviewed and merged, delete the branch (GitHub offers a button
   for this) and the site updates automatically.

### Editing directly on GitHub (no computer setup needed)

If you'd rather not clone the repository, you can add and edit files right in
your web browser:

**Editing an existing file**

1. Go to the repository on [GitHub.com](https://github.com/kofc94/kofc94.github.io)
   and navigate to the file (for example `docs/_posts/`).
2. Click the file, then click the **pencil icon** (✏️ "Edit this file") near the
   top right.
3. Make your changes in the editor.
4. At the bottom, choose **"Create a new branch for this commit and start a pull
   request"**, give the branch a short name, and click **Propose changes**.
5. On the next screen click **Create pull request**.

**Creating a new file (e.g. a new post)**

1. Navigate to the folder where the file belongs (e.g. open `docs`, then
   `_posts`).
2. Click **Add file → Create new file** near the top right.
3. Type the file name (e.g. `2026-07-23-summer-fundraiser.markdown`) and paste
   in the content.
4. At the bottom, choose **"Create a new branch for this commit and start a pull
   request"** and follow the same steps as above.

**Uploading a file on GitHub (e.g. a photo)**

1. Navigate to `docs/assets/images/`.
2. Click **Add file → Upload files** and drag your image in.
3. Choose **"Create a new branch for this commit and start a pull request"** and
   open the PR.

> While we're still building the skeleton site, committing to `main` is
> tolerated — but we plan to require pull requests (and disable direct pushes to
> `main`) soon, so it's best to get in the habit now.
