# Cloudflare Pages deployment

The static site source is in `website/`. The repository includes a build script that copies only the site into `pages-dist/`, so the kernel sources, package repository and release ISO are not included in the Pages upload.

Configure the Cloudflare Pages Git integration with:

- Repository: `mtrx-labs/moleculeOS`
- Production branch: `main`
- Root directory: `/`
- Framework preset: `None`
- Build command: `bash scripts/build-pages.sh`
- Build output directory: `pages-dist`

The build has no dependency install step. `pages-dist/` is generated and ignored by Git.

The release ISO is 3,008,643,072 bytes. Cloudflare Pages allows at most 25 MiB per deployed asset, and GitHub release assets are capped below 2 GiB per file. The ISO is therefore split into two GitHub release assets; the release page contains the reassembly command and SHA-256 instructions. Do not copy the ISO into `website/` or `pages-dist/`.

Release page: <https://github.com/mtrx-labs/moleculeOS/releases/tag/v0.1.0>
