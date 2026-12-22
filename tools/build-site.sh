#!/bin/sh

set -eu

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
site_dir="${repo_root}/site"
docs_dir="${repo_root}/docs"

if [ ! -f "${site_dir}/index.html" ]; then
    echo "Missing site source: ${site_dir}/index.html" >&2
    exit 1
fi

rm -rf "${docs_dir}"
mkdir -p "${docs_dir}"

cp "${site_dir}/index.html" "${docs_dir}/index.html"
if [ -d "${site_dir}/assets" ]; then
    cp -R "${site_dir}/assets" "${docs_dir}/assets"
fi

# Prevent GitHub Pages from running Jekyll over static assets.
: > "${docs_dir}/.nojekyll"

cat <<'EOF' > "${docs_dir}/README.md"
# Generated GitHub Pages Output

This folder is generated from `site/` by `tools/build-site.sh`.

- Do not edit files in `docs/` by hand; rebuild with `./tools/build-site.sh`.
- General repository documentation lives in `project-docs/`.
- If you copied this repository for your own personal vault and do not need a showcase website, delete `docs/`, `site/`, `tools/build-site.sh`, and root `DESIGN.md`.
EOF

echo "Built GitHub Pages output in ${docs_dir} from ${site_dir}."
