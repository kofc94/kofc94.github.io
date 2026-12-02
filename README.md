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

## Publishing changes

Commit your changes and push to the `main` branch. GitHub Pages rebuilds and
deploys the site automatically within a minute or two.

```bash
git add .
git commit -m "Add summer fundraiser post"
git push origin main
```
