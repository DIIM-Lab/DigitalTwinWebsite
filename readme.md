# Human Digital Twin Research | MIS Lab

A GitHub Pages site for Human Digital Twin and collaborative manufacturing research at the Manufacturing and Intelligent Systems Lab, University of Guelph.

## Structure

- `index.html` — home page; it automatically displays project pages marked `show_on_home: true`. Existing external project cards remain in the home page HTML.
- `modeling/index.md` — modeling project content and its metadata. Its permalink is `/modeling/`.
- `_templates/project.md` — copy-and-fill starter for a new project.
- `_layouts/project.html` — shared project page layout.
- `_includes/project-*.html` — reusable gallery, tool, author, and publication components.
- `css/variables.css` — shared colors and design variables; `css/styles.css` styles the home page and `css/project.css` styles project pages.
- `js/main.js` — shared navigation and animation behavior.
- `images/` — shared images and project-specific image folders.
- `CNAME` — custom domain configuration for GitHub Pages.

## Editing the modeling page

Edit the prose in `modeling/index.md` using Markdown. The front matter between the `---` lines holds the title, byline, hero image, navigation, gallery, tool, authors, and publication. For example, edit a gallery item's `image`, `alt`, and `caption` together. Paths beginning with `/images/` are resolved relative to the site base URL by Jekyll.

The navigation entries' `id` values must match the section IDs in the Markdown (for example, `{: #problem}`) or the IDs provided by the included components (`gallery` and `publication`). Includes such as `{% include project-gallery.html %}` determine where those components appear; omit an include and its navigation entry if a project does not need it.

## Adding a project page

1. Create a folder with a short name, for example `fatigue`, and copy `_templates/project.md` to `fatigue/index.md`. Each project has one Markdown file for its text, metadata, and homepage card; it uses the shared layout and components.
2. Replace the example values, including `permalink: /fatigue/`, the title, authors, and description. Keep the `---` lines around the metadata. Quote text values containing punctuation such as a colon.
3. Add images under `images/fatigue/` and update the card and optional hero image paths and their descriptive alt text.
4. Write the page in Markdown. The `navigation` IDs must match the IDs immediately after headings, such as `{: #overview}`. Remove navigation entries for sections you do not use.
5. For a gallery, tool, authors, or publication, uncomment its example metadata and the corresponding include near the bottom of the file. Add navigation entries for gallery or publication if desired. Delete unused examples.
6. Set `show_on_home: true` to generate a homepage card from the same file; `home_order` controls the order among Markdown project cards. Set it to `false` to omit the card. The four existing external-project cards are still maintained in `index.html`.
7. Run the Jekyll preview below, visit the home page and the new project URL, and check the card, images, links, and mobile layout.

## Preview and publish

This site requires a Jekyll build; opening the Markdown file directly or serving the source directory as static files does not render the project page. With Ruby and Bundler installed, run:

```sh
bundle install
bundle exec jekyll serve
```

Open the local URL printed by Jekyll and visit `/modeling/`. To preview the default project-site URL prefix, use `bundle exec jekyll serve --baseurl /DigitalTwinWebsite` and open `/DigitalTwinWebsite/modeling/`.

For GitHub Pages, configure **Settings → Pages → Build and deployment** to build with Jekyll (for example, **Deploy from a branch**, using the branch and root folder containing these files). If using a custom GitHub Actions deployment, its workflow must run Jekyll and deploy the generated `_site` directory. Check the Pages deployment result after pushing. The custom domain is managed in Pages settings and DNS; keep `CNAME` consistent with that configuration.
