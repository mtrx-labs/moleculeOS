#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
output_dir="$repo_root/pages-dist"

rm -rf "$output_dir"
mkdir -p "$output_dir"
cp -a "$repo_root/website/." "$output_dir/"
printf 'Static site prepared at %s\n' "$output_dir"
