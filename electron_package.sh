#!/bin/sh
set -eu

project_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
site_dir="$project_dir/site"

for source in main.js package.json; do
    if [ ! -f "$project_dir/$source" ]; then
        printf 'Missing Electron input: %s\n' "$project_dir/$source" >&2
        exit 1
    fi
done

if [ ! -d "$site_dir" ]; then
    printf 'Missing MkDocs output: %s. Run Mkdoc: Build first.\n' "$site_dir" >&2
    exit 1
fi

cp "$project_dir/main.js" "$project_dir/package.json" "$site_dir/"
cd "$site_dir"
npm install
./node_modules/.bin/electron-builder --linux
