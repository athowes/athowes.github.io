# Adam Howes — Quarto site

Work from `site2/`.
The GitHub Pages workflow still publishes the Distill site in the parent directory.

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

Create `posts/YYYY-MM-DD-slug/index.qmd` with a header like this.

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

Remove `draft: true` and run `quarto render` to include the post in Writing and the RSS feed.

## Before switching to Quarto

- Check the site URL and January role wording.
- Preserve the old `index.xml` feed URL when switching to `writing.xml`.
- Decide what to do with the Guide, drafts and two HTML-only retrospectives.
  The five migrated articles keep their existing URLs.
  The 2020 article links to the original tweets.
