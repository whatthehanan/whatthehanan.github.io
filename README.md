# TableHatch website

The site for [TableHatch](https://github.com/whatthehanan/tablehatch), a native database client for the Mac: https://tablehatch.pages.dev/

It is written in [Blood](https://blood-lang.org) with [blood-web](https://github.com/anomalyco/blood-web), which turns it into plain HTML and CSS plus one small script for the buttons.

## Build

You need Blood 0.0.25. On a Mac you also need the Xcode Command Line Tools.

```bash
scripts/build.sh
```

This writes the site to `dist/`. To look at it:

```bash
python3 -m http.server 4173 --directory dist
```

## Publish

```bash
scripts/deploy.sh
```

This builds the site and uploads it to Cloudflare Pages with [Wrangler](https://developers.cloudflare.com/workers/wrangler/), which has to be signed in (`wrangler login`). Cloudflare's newer tool, `cf`, can't deploy to Pages. **A push to `main` does not publish the site.**

The old addresses, `whatthehanan.github.io/tablehatch/` and `/tablehatch-site/`, forward to the new one through small pages in `dist-github/`, which GitHub Actions publishes on every push to `main`. Keep this repo's name, because those addresses depend on it. Don't turn on Pages for the app's repo, `tablehatch`: it would take over the first path.

## Where things are

| Path | What |
| --- | --- |
| `site/features.blood` | The feature list, limits and questions. The home page and `llms.txt` both use it |
| `site/home.blood`, `site/demo.blood` | The home page and its rehearsal demo |
| `site/pages.blood` | AI, SQLite, MySQL, PostgreSQL and 404 pages |
| `public/img/*-phone.webp` | Parts of the same screenshots, for screens up to 600px. When you replace a screenshot, crop it again and update `phone_size` in `site/parts.blood` |
| `site/guides.blood` | Guides and comparisons. `guide_pages` lists them; new ones also need a line in `site/main.blood`. Check the facts about other apps now and then, and change `CHECKED` |
| `site/seo.blood` | Titles, sharing tags and structured data |
| `site/styles.css` | All styles |
| `public/` | Files copied as they are: icons, screenshots, `og.png` |
| `public/cd7d…f9.txt` | Key for [IndexNow](https://www.indexnow.org), which tells Bing and others about changed pages. Keep it |
| `og/og.html` | Source of `og.png`. Open it at 1200 × 630 and take a screenshot |
| `vendor/blood-web/` | A copy of the framework, see [VENDORED.md](vendor/blood-web/VENDORED.md) |

When TableHatch changes, update `site/features.blood`. Screenshots are WebP files at 1240 and 2480 pixels wide.

To move to another address, change `ORIGIN` in `site/main.blood`.

## License

[MIT](LICENSE)
