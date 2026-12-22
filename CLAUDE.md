# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

Personal résumé site of Marijn Doeve (marijndoeve.nl): a single-page Jekyll site. Dutch at `/`, English at `/en/`.

## Commands

- `make install`: `bundle install` (also needed after Dependabot bumps `Gemfile.lock`)
- `make serve`: local server with livereload
- `make cv`: build the CV PDFs into `cv/build/` (needs TeX Live). `make cv-private` adds the personal details from the ignored `cv/private.yml`

There are no tests or linter.

## Architecture

- **Text lives in `_data/nl.yml` and `_data/en.yml`** (`about_*` and the `content:` list of sections, each with a `layout`). Change both. `_config.yml` holds what the languages share: contact details, social usernames and `skills`. `jekyll serve` does not reload `_config.yml`, so restart it after editing that.
- **One page per language:** `index.md` and `en/index.md` contain only front matter (`lang`, `language`, `title`). The layout picks `site.data[page.lang]`; the header switcher and `hreflang` links list every page that has a `lang`.
- **Theme is in this repo**, copied from `MarijnDoeve/modern-resume-theme` (MIT, `LICENSE-theme`): `_layouts/default.html` loops over the `content` of the page's data file and renders each section with `_includes/section-<layout>.html`. `theme: null` in the config stops `github-pages` from applying its default theme.
- **Styling:** `assets/main.scss` imports `_sass/modern-resume-theme.scss` (the theme's partials) and then `_sass/main.scss`, the site's own overrides.
- **Skills list:** `skills` in `_config.yml` is one string shared by both languages, kept sorted by hand; `__name__` makes a skill bold.

## CV

`cv/build.rb` turns `_data/{nl,en}.yml` and `_config.yml` into LaTeX (`cv/template.tex.erb`, moderncv), so the site and CV share their text. Entry type follows the data: `layout: top-middle` is education (`sub_title` is the dates), an item with a `caption` is a job, anything else a project. `location` and `cv_description` (a shorter text that replaces `description` in the PDF) are only used by the CV. Both repo and public PDF must stay free of address, phone and birth date.

## Deployment

`.github/workflows/site.yml` builds the site and the CV on every push and deploys from `main` (Pages source must be set to "GitHub Actions"). A new TeX package in the CV must be added to the workflow's package list. Jekyll publishes root files by default: add repo-only files to `exclude:` in `_config.yml`.
