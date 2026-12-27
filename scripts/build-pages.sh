#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
output_dir="$repo_root/pages-dist"

mkdir -p "$output_dir"
cp -a "$repo_root/website/." "$output_dir/"
printf 'Cloudflare Pages static site prepared at %s\n' "$output_dir"
