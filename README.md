# Personal Portfolio

A personal portfolio and writing site built with Jekyll and hosted on GitHub Pages. The layout takes inspiration from the concise portfolio structure at [yohandev.github.io](https://yohandev.github.io/): introduction, experience, selected projects, and an archive.

## Publish with GitHub Pages

This repository is named `toonpeters99.github.io`, so it is set up as an account site. In the repository on GitHub:

1. Open **Settings** and select **Pages**.
2. Under **Build and deployment**, choose **Deploy from a branch**.
3. Select the `main` branch and `/ (root)`, then save.
4. Wait for the Pages deployment to finish. The site will be available at `https://toonpeters99.github.io/`.

GitHub Pages builds the Jekyll files in this repository automatically. The root `index.html` is the entry page.

## Run the site locally

The site is served from a Docker container, so no Ruby or Jekyll needs to be installed on the machine.

```bash
./serve.sh
```

Then open `http://localhost:4000/`. Press `ctrl-c` to stop. The first run downloads the `ruby:3.3` image and installs the gems into `vendor/bundle`, which takes a few minutes; later runs start in seconds. Edits to the source files rebuild automatically.

Notes:

- The gem versions are pinned in `Gemfile` by the `github-pages` gem, so the local build matches what GitHub Pages produces.
- `_config.yml` sets `theme: null` on purpose. Without it the `github-pages` gem applies its default Primer theme, which overrides `assets/css/style.css` and makes the local site look nothing like the published one.
- `serve.sh` passes `BUNDLE_PATH` as an environment variable rather than using `bundle config`, because the `ruby` image sets `BUNDLE_APP_CONFIG` and would otherwise write the setting inside the container, where it is lost.

## Personalize the site

- Replace the sample name, introduction, experience, and project entries in `index.html`.
- Update the site title and description in `_config.yml`.
- Add social links or a portrait to the intro in `index.html` when you have those assets.
- Add a project under `_projects/` as `title.md` (no date in the filename) and set `date:` in its front matter.

## Add a new project

1. Create a new `.md` file in `_projects/`. The filename becomes the URL: `my_part.md` → `/projects/my-part/`.
2. Copy the front matter from an existing project and update every field:

   ```yaml
   ---
   layout: post
   title: "My Part"
   date: 2026-12-04
   description: "One-line summary shown on the project page."
   image: /assets/images/images_my_part/cover.jpg
   image_alt: "Short description of the cover photo"
   ---
   ```

   - `date` must be a real date in `YYYY-MM-DD` form. A value like `N/A` makes the whole build fail. The homepage sorts projects newest first by this date, so use an older date to place a project lower in the list.
   - `image` is the thumbnail on the homepage. Change it when you copy front matter from another project, or the card will show that project's photo.
3. Put the images in their own folder, such as `assets/images/images_my_part/`, and add them with the figure include:

   ```liquid
   {% include figure.html src="/assets/images/images_my_part/photo.jpg" caption="Caption text" size="medium" %}
   ```

   Wrap several figures in `<div class="figure-grid">…</div>` to show them side by side.
4. Preview locally with `./serve.sh` (see "Run the site locally"). If a page doesn't update, check the terminal for build errors: when the build fails, the old version of the site keeps being served. GitHub Pages fails the same way after a push.

The first article is based on the visible slide content in the linked Google Slides presentation and is published from `_projects/earplug-insert-holder.md`.