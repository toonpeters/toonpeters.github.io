#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
docker run --rm -it \
  -v "$PWD":/site -w /site \
  -e BUNDLE_PATH=/site/vendor/bundle \
  -p 4000:4000 \
  ruby:3.3 \
  bash -lc 'bundle install && bundle exec jekyll serve --host 0.0.0.0 --force_polling'
