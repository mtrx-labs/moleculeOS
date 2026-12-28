# Vercel deployment

The static site source is in `website/`. The repository root `vercel.json` configures Vercel to build and serve it without any dashboard build settings:

- Framework preset: Other (`"framework": null`)
- Install command: skipped (`"installCommand": ""`)
- Build command: `bash scripts/build-pages.sh`
- Output directory: `pages-dist`

`scripts/build-pages.sh` copies only `website/` into a fresh `pages-dist/`, so repository files such as `docs/`, `scripts/` and the `.impeccable/` config are never published. `pages-dist/` is generated and ignored by Git.

The same `vercel.json` settings override the project's Build and Deployment settings, so a project created from this repository with no framework, build command or root directory configured deploys the site from the repository root. No `rootDirectory` is needed because the build runs from the root and writes `pages-dist`.

## Security headers

`vercel.json` adds baseline response headers for every route: `X-Content-Type-Options`, `Referrer-Policy`, `Strict-Transport-Security`, `Permissions-Policy`, and a `Content-Security-Policy-Report-Only` starter policy. The site loads only same-origin assets, so the report-only policy logs no expected violations; once verified in the browser console, rename the header to `Content-Security-Policy` to enforce it. Long-lived caching is set for `/assets/*`.

## Deployment protection

Vercel Authentication is a dashboard setting and cannot be changed from the repository. If visitors see the Vercel login wall on `moleculeos.vercel.app`, set:

- Project → Settings → Deployment Protection → Vercel Authentication → **Disabled** (or **Standard Protection** only, which protects preview deployments and leaves production public)

`all_except_custom_domains` protects production's `*.vercel.app` URL until a custom domain is attached, so either disable it or add a custom domain.
