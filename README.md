# Personal Portfolio

Portfolio site built with Jekyll and hosted on GitHub Pages at `https://toonpeters99.github.io/`. Layout inspired by [yohandev.github.io](https://yohandev.github.io/).

## Publish

GitHub Pages builds the site from the `main` branch on every push (**Settings → Pages → Deploy from a branch → `main`, `/ (root)`**). The entry page is `index.html`; the site title and description are in `_config.yml`.

## Run locally

Runs in Docker, so no Ruby or Jekyll is needed on the machine.

```bash
./serve.sh        # Linux / macOS (Docker must be running)
.\serve.ps1       # Windows PowerShell (starts Docker Desktop if needed)
```

Open `http://localhost:4000/`; edits rebuild automatically, `ctrl-c` stops. The first run takes a few minutes to download the image and gems. Both scripts run the same Docker command, so change them together.

Gotchas:

- `Gemfile` pins the `github-pages` gem so the local build matches GitHub Pages. `theme: null` in `_config.yml` stops it from applying its default theme over `assets/css/style.css`.
- `.gitattributes` keeps `*.sh` at LF line endings; with CRLF, bash fails on the first line.
- On Windows, run `serve.ps1`, not `./serve.sh`: PowerShell can't run bash scripts and opens the file in an editor.

## Add a project

1. Create `_projects/my_part.md` (served at `/projects/my-part/`) with this front matter:

   ```yaml
   ---
   layout: post
   title: "My Part"
   date: 2026-12-04
   description: "One-line summary."
   image: /assets/images/images_my_part/cover.jpg
   image_alt: "Short description of the cover photo"
   ---
   ```

   - `date` must be a real `YYYY-MM-DD` date: anything else (like `N/A`) breaks the whole build. The homepage lists projects newest first.
   - `image` is the homepage thumbnail; update it when copying front matter from another project.

2. Put images in `assets/images/images_my_part/` and add them with:

   ```liquid
   {% include figure.html src="/assets/images/images_my_part/photo.jpg" caption="Caption text" size="medium" %}
   ```

   - `size`: `small`, `medium`, `large` or `full` (default).
   - Wrap figures in `<div class="figure-grid">…</div>` for a two-column grid with square crops. Add `crop=false` to show a photo uncropped, or `wide=true` to span both columns.

3. Preview locally. If a page doesn't update, check the terminal for build errors: a failed build keeps serving the old site, and GitHub Pages behaves the same after a push.
