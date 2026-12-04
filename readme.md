# Human Digital Twin Research | MIS Lab

A GitHub Pages site for Human Digital Twin and collaborative manufacturing research at the Manufacturing and Intelligent Systems Lab, University of Guelph. The configured custom domain is `humandt.mislab.ca`.

## Pages

| Project | Page URL | Content file |
| --- | --- | --- |
| Human Digital Twin modelling and simulation | `/modeling/` | `modeling/index.md` |
| LightPose | `/lightpose/` | `lightpose/index.md` |
| PRECNet | `/precnet/` | `precnet/index.md` |
| Gated MLP | `/gatedmlp/` | `gatedmlp/index.md` |
| Mutual trust | `/trust/` | `trust/index.md` |

Each project has one Markdown file containing its text, page metadata, and homepage card details. The homepage (`index.html`) generates cards from pages with `show_on_home: true`; `home_order` sets their order.

## Files

- `_templates/project.md` — starter to copy for a new project; this folder is not published by Jekyll.
- `_layouts/project.html` — shared project-page header, navigation, and footer.
- `_includes/project-*.html` — shared homepage card, gallery, figure, tool, author, and publication components.
- `css/variables.css` — shared design variables; `css/styles.css` styles the homepage and `css/project.css` styles project pages.
- `js/main.js` — shared navigation and animation behavior.
- `images/` — homepage images and folders containing project-specific figures.
- `_config.yml`, `Gemfile`, and `Gemfile.lock` — Jekyll configuration and dependencies.
- `CNAME` — the GitHub Pages custom domain; it must agree with Pages settings and DNS.

## Edit a project

Open its `index.md` file. The fields between the first two `---` lines control the title, byline, card, images, navigation, and optional components. The Markdown below them contains the article text. Keep image paths such as `/images/modeling/hero.png` rooted at `/images/`; shared templates apply the Jekyll base URL.

`journal_status` is optional and defaults to “Published in.” Use a value such as “Submitted to” where appropriate. For publication entries, `publication` holds one paper; `publications` holds a list. See `trust/index.md` for a list and an extra figure. A paper with no link can use `url: "#"`; replace it with a DOI or article URL once available.

The `navigation` IDs must match the IDs immediately following Markdown headings (for example `{: #problem}`) or the IDs supplied by components (`gallery` and `publication`). If a section is removed, remove its navigation entry too. Includes such as `{% include project-gallery.html %}` control where their components appear.

## Add a project

1. Create a descriptive folder, for example `fatigue`, and copy `_templates/project.md` to `fatigue/index.md`.
2. Replace the example values, including `permalink: /fatigue/`, title, byline, card text, and image paths. Keep the `---` lines and quote values containing YAML punctuation such as a colon.
3. Add project images under `images/fatigue/` and provide descriptive alt text. The hero image and journal fields may be removed if they do not apply.
4. Write the article in Markdown. Update section headings, their IDs, and the `navigation` list together.
5. For a gallery, tool, authors, or publication, uncomment its example metadata and the corresponding include near the bottom of the file. Add or remove navigation entries to match the displayed sections. See existing project files for examples.
6. Set `show_on_home: true` and choose a `home_order` to show a card automatically. Set it to `false` to omit the card.
7. Preview the site and check the project page, its homepage card, images, and links before publishing.

## Preview locally

On this Windows computer, double-click `Preview Website.cmd` in the project folder. Choose the home page or a project from the list; it starts the local Jekyll server and opens the complete rendered page in your default browser. You can also drag a project?s `index.md` onto `Preview Website.cmd` to open that page directly. Saved changes rebuild and refresh the page automatically. Close the preview command window or press Ctrl+C when finished; the server does not start automatically at sign-in. The project-local Ruby and gems are installed under `.ruby-preview/`.

The site requires a Jekyll build. Opening Markdown directly or using PyCharm's static preview server does not process the project templates. With Ruby and Bundler installed, open a terminal in the project folder:

```sh
bundle install
bundle exec jekyll serve --force_polling
```

Open `http://127.0.0.1:4000/` and follow a project card. Jekyll rebuilds after saved edits; refresh the browser to see changes. `--force_polling` helps the watcher detect changes on Windows and synced folders. Stop the server with Ctrl+C. To check GitHub's project-site prefix, run `bundle exec jekyll serve --force_polling --baseurl /DigitalTwinWebsite` and open `http://127.0.0.1:4000/DigitalTwinWebsite/`.

## Publish

In GitHub **Settings → Pages → Build and deployment**, select a Jekyll-capable publishing method. With **Deploy from a branch**, select the branch and root folder containing these files. A custom Actions workflow must build with Jekyll and deploy the generated `_site` directory. After pushing, check the Pages deployment and the published links. Custom-domain settings and DNS are configured separately from this repository.
