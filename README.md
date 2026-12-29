# Adam Howes — Quarto site

The Quarto project lives at the repository root.
Run the commands below from that directory.
The Pages workflow uses Quarto 1.10.19.

## Preview and build

- `quarto preview` starts a local server and watches for edits.
- `quarto render --profile drafts` includes drafts in a separate local copy in `_drafts/`.
  The Writing page and RSS feed in that copy include unpublished posts.
- `quarto render` builds the complete site in `_site/`.
  The homepage embeds its styling for standalone previews.
  Keep the full directory together for navigation and articles.

If Quarto is missing from your shell, use RStudio’s Render button or run `/Applications/RStudio.app/Contents/Resources/app/quarto/bin/quarto preview` on this Mac.

## Where to edit

| File | Purpose |
| --- | --- |
| `_quarto.yml` | Navigation, page width and build settings |
| `theme.scss` | Colours, typography and layout |
| `index.qmd` | Introduction, contacts and redirect from the old About URL |
| `research.qmd` | Expandable research areas and links |
| `writing.qmd` | Archive order, dates and RSS feed |
| `templates/writing.ejs` | Markup for each archive entry |
| `posts/_metadata.yml` | Article defaults including author, notes and contents |

For a research area, copy a `<details>` block, give it a unique ID and edit the title and description in `<summary>`.
Leave blank lines around the Markdown.
The `.resources` links are optional.

## Add a post

Keep private work under `posts/drafts/YYYY-MM-DD-slug/`.
Git ignores these folders and the directory metadata marks their posts as drafts.
A draft flag alone does not keep committed source private.
Keep a separate backup of unpublished work.

Create `index.qmd` in the new folder.

```yaml
---
title: "A new post"
description: "A one-sentence summary."
date: 2027-01-04
draft: true
---
```

Keep figures and bibliography files beside the post.
For citations, add `bibliography: citations.bib` to the header.
For executable R chunks, install R, knitr and rmarkdown.
With `freeze: auto`, explicitly render the post when only its external data or code changes.

To publish, move the folder to `posts/YYYY-MM-DD-slug/`, remove `draft: true` and run `quarto render`.
Review the rendered post, Writing page and feed before committing the source and assets.

## Publishing

Pull requests targeting `master` render and check the site.
Only a push to `master` deploys `_site/` to GitHub Pages.
Keep generated files out of Git.
The existing articles keep their original paths.
The About and Guide URLs redirect to the homepage.
A post-render script also serves the Writing feed at `index.xml` using the original article IDs for Distill subscribers.
