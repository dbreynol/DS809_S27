#!/usr/bin/env bash
# Codespaces runs setup once. The VS Code task uses the same script for weekly updates.
set -euo pipefail
cd "$(dirname "$0")"

case "${1:-}" in
    --setup) ;;
    "")
        if ! git pull --ff-only; then
            echo "Update stopped. Keep your work and ask your instructor for help with the Git message above." >&2
            exit 1
        fi
        ;;
    *) echo "Run bash update.sh from the course folder." >&2; exit 2 ;;
esac

uv sync --locked
if [[ "${1:-}" == "--setup" ]]; then
    .venv/bin/python -m ipykernel install --user --name time-series --display-name "Time Series (Python 3.13)"
fi

mkdir -p work
shopt -s nullglob
added=0
for starter in notebooks/*.ipynb; do
    name=$(basename "$starter")
    dest="work/$name"
    if [[ -e "$dest" || -L "$dest" ]]; then
        continue
    fi
    cp -n -- "$starter" "$dest"
    echo "Added $dest"
    added=$((added+1))
done
echo "Added $added new notebook(s). Existing work was preserved."
echo "Open the work folder to begin. Download a backup before you finish."
