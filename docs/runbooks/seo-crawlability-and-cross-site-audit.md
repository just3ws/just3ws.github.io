# SEO, Crawlability, and Cross-Site Audit Runbook

Repeatable audit procedure for keeping `just3ws.com`, `phalanxduel.com`, `phalanxduel/game`, and `phalanxduel.wiki` crawlable, cleanly indexed, cross-linked, and free of public-boundary leaks.

## Scope

- `just3ws/just3ws.github.io` (`www.just3ws.com`, branch `master`)
- `phalanxduel/phalanxduel.github.io` (`phalanxduel.com`, local checkout `~/github.com/phalanxduel/site`, branch `main`)
- `phalanxduel/phalanxduel` (local checkout `~/github.com/phalanxduel/game`, branch `main`)
- `phalanxduel/phalanxduel.wiki` (local checkout `~/github.com/phalanxduel/wiki`, branch `master`)

## 1. Audit `robots.txt` vs. Meta `robots` Directives

Check `robots.txt` and `_config.yml` together. Do not combine `Disallow:` in `robots.txt` with `<meta name="robots" content="noindex,follow">` in HTML:

- Blocking a path in `robots.txt` prevents crawlers from reading the `noindex,follow` tag or following outbound links to canonical pages.
- If a route is `localhost_only: true` (stripped in production by `_plugins/localhost_gate.rb`), do not list it in public `robots.txt`.
- Keep `robots.txt` open (`User-agent: *` / `Allow: /`) and control exclusion with page-level `robots: noindex,follow` and `sitemap: false` where policy requires quarantine (such as Tier 3 `/ai/` syntheses and `/archive-status/` on `just3ws.com`, or `/battle-calculator-tests/` on `phalanxduel.com`).

## 2. Diff Built `_site/` Against `sitemap.xml`

Run a quick check comparing every built `.html` file in `_site/` against `sitemap.xml`:

- Flag high-value interactive or reference pages that are missing from `sitemap.xml` (for example, static HTML SPAs without YAML frontmatter such as `phalanxduel.com/library/`).
- Flag test harnesses, redirects, or operational status pages that should set `sitemap: false` and `robots: noindex,follow`.
- Check `_config.yml` `exclude:` so repository internals (`bin/`, `docs/`, `README.md`, `STYLE_GUIDE.md`, `CODE_OF_CONDUCT.md`, `CONTRIBUTING.md`) are never copied into `_site/`.

## 3. Check for Orphan Indexable Pages and Stale Discovery Files

An indexable page in `sitemap.xml` with zero internal links from primary navigation or landing pages carries weak authority:

- Verify key tools and reference surfaces (such as `/tools/devex-funnel-calculator/` and `https://phalanxduel.com/library/`) are linked from `_data/navigation.yml` and cross-linked between `just3ws.com` and `phalanxduel.com`.
- Keep `llms.txt` current on both domains with canonical URLs for flagship tools, series, and machine-readable exports.

## 4. Deep-Audit High-Value Landing Surfaces Before Requesting Indexing

Before submitting a newly unblocked route to Google Search Console, inspect the rendered HTML, CSS, JS, and network calls:

- **Styles and markup:** Confirm stylesheets compile and cover all layout classes used in HTML. Check `.html` templates for stray raw Markdown syntax (such as literal backticks).
- **First-load value:** Interactive calculators and tools should render realistic non-zero defaults on first load rather than all zeros.
- **Public-boundary safety on generated SPAs:** Gate localhost/LAN IP badges, live `/api/status` probes, and local port checks to localhost/RFC1918 hostnames so public HTTPS visitors never see placeholders (`<HOST_LAN_IP>`) or failing fetch calls.
- **Embedded SVG links:** Rewrite relative repo file paths (`client/src/...`, `shared/src/...`) in generated SVGs to `https://github.com/<org>/<repo>/blob/<branch>/...`.
- **Semantics, a11y, and structured data:** Verify one `<h1>`, `.skip-link` to `#main`, labeled `<nav>` / `role="tablist"`, keyboard-focusable tooltips, canonical URL, OpenGraph/Twitter tags, GoatCounter analytics, and JSON-LD (`WebApplication` or `WebPage`).

## 5. Automate Search Engine Notification (IndexNow)

- Maintain a 32-character hex key file at the site root (`<key>.txt`, present in `_site/` and excluded from `sitemap.xml`).
- Run `ruby bin/ping_search_engines.rb` as a non-blocking (`continue-on-error: true`) post-deploy step in GitHub Actions after `actions/deploy-pages` on both `just3ws.github.io` and `phalanxduel.github.io`.
- For Google Search Console (which ignores IndexNow and deprecated HTTP sitemap pings), manually submit `sitemap.xml` or run URL Inspection -> Request Indexing for newly unblocked flagship routes.

## 6. Cross-Check Wiki Links Against Built Sites

Run a link audit across `~/github.com/phalanxduel/wiki/*.md` verifying:

- Every `just3ws.com` and `phalanxduel.com` URL resolves to a built file in the corresponding `_site/` tree.
- GitHub blob URLs target the repository's actual default branch (`master` for `just3ws/just3ws.github.io`, `main` for `phalanxduel/phalanxduel`).

## 7. Validate, Publish Localhost, and Ship

1. `just3ws.github.io`:
   - `bundle exec jekyll build && ./bin/install-localhost`
   - `ruby bin/validate_seo_output.rb && ruby bin/validate_ai_disclosures.rb && ./bin/pipeline validate fast`
   - Verify live routes on `https://just3ws.localhost/` (`robots.txt`, `sitemap.xml`, `llms.txt`, updated tool/nav routes).
   - Check `npm audit` and resolve any open Dependabot alerts before pushing.
2. `phalanxduel/game`:
   - Regenerate library via `npx tsx scripts/docs/generate-library.ts`, format with Prettier, copy `docs/library/index.html` to `~/github.com/phalanxduel/site/library/index.html`, and let `verify:quick` pass on commit.
3. `phalanxduel/site`:
   - Run `./bin/pipeline build && ./bin/pipeline validate` (semantic/a11y + `html-proofer`).
4. `phalanxduel/wiki`:
   - Re-verify `0 broken links` against both `_site/` directories before pushing.
