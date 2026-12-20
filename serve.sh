#!/usr/bin/env bash
# Serve the site locally at http://localhost:4000/ from a Docker container.
# Works on Linux and macOS, and on Windows from Git Bash: run `bash serve.sh`.
set -euo pipefail
cd "$(dirname "$0")"

site_dir="$PWD"
tty_flags=(-i)
[ -t 0 ] && [ -t 1 ] && tty_flags=(-it)

case "$(uname -s)" in
  MINGW* | MSYS* | CYGWIN*)
    # Git Bash rewrites arguments that look like paths (/site -> C:/Program Files/Git/site).
    # Turn that off and hand Docker the Windows form of the folder instead.
    export MSYS_NO_PATHCONV=1
    site_dir="$(pwd -W)"
    ;;
esac

docker run --rm "${tty_flags[@]}" \
  -v "$site_dir":/site -w /site \
  -e BUNDLE_PATH=/site/vendor/bundle \
  -p 4000:4000 \
  ruby:3.3 \
  bash -lc 'bundle install && bundle exec jekyll serve --host 0.0.0.0 --force_polling'
