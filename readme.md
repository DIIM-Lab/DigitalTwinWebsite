# Human Digital Twin Research | MIS Lab

The Manufacturing and Intelligent Systems Lab's website presents research on human digital twins and collaborative manufacturing at the University of Guelph. The site uses standalone HTML, CSS, and JavaScript.

## Pages

| Page | File |
| --- | --- |
| Home and project cards | `index.html` |
| Human Digital Twin modelling and simulation | `modeling/index.html` |
| LightPose | `lightpose/index.html` |
| PRECNet | `precnet/index.html` |
| Gated MLP | `gatedmlp/index.html` |
| Mutual trust | `trust/index.html` |

## Preview locally

Open `index.html` in a web browser, then follow a project card. You can also open a project's `index.html` directly. After editing, save the file and refresh the browser. No build, local server, Ruby, or browser extension is needed. Online fonts and external links require an internet connection.

To check the mobile layout in Chrome, open Developer Tools with **F12**, select the device toolbar with **Ctrl+Shift+M**, and choose a phone size. Check the menu and scroll through the full page. Toggle the device toolbar again to return to desktop view.

## Edit the site

- Edit each page's HTML file directly. The homepage project cards are in the root `index.html`.
- Each project page has its own header, navigation, content, and footer. Apply shared content changes to each page as needed.
- `css/styles.css` controls the homepage; `css/project.css` controls the project pages; `css/variables.css` contains shared design variables.
- `js/main.js` controls the mobile menu and page animations. Images are in `images/`.
- Use paths relative to the HTML file: for example, a project page refers to an image as `../images/modeling/hero.png` and the homepage as `../index.html`.

After making changes, preview the affected pages, follow their links, and check desktop and mobile layouts.

## Publish

Publish the repository root with GitHub Pages. `CNAME` contains the site's custom domain. Publishing settings and DNS must be configured for that domain.
