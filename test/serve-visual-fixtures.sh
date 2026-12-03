#!/usr/bin/env bash
set -euo pipefail

tmp_dir="$(mktemp -d)"
trap 'rm -rf -- "${tmp_dir}"' EXIT
site_source="${tmp_dir}/source"
mkdir -p "${site_source}"
cp -R _pages _posts _layouts _sass _news _data assets "${site_source}/"
cp -R test/fixtures/site/. "${site_source}/"

bundle exec jekyll serve --source "${site_source}" --destination "${tmp_dir}/site" \
  --config "_config.yml,test/fixtures/theme.yml" --disable-disk-cache \
  --host 127.0.0.1 --port 4000 --baseurl /al-folio --quiet
