# TableHatch website

The site for [TableHatch](https://github.com/whatthehanan/tablehatch), a native database client for the Mac: https://whatthehanan.github.io/tablehatch-site/

It is written in [Blood](https://blood-lang.org) with [blood-web](https://github.com/anomalyco/blood-web), which turns it into plain HTML and CSS plus one small script for the buttons.

## Build

You need Blood 0.0.25. On a Mac you also need the Xcode Command Line Tools.

```bash
scripts/build.sh
```

This writes the site to `dist/tablehatch-site/`. To look at it, serve `dist` and open `/tablehatch-site/`:

```bash
python3 -m http.server 4173 --directory dist
```

A push to `main` builds and publishes the site with GitHub Actions.

## Where things are

| Path | What |
| --- | --- |
| `site/features.blood` | The feature list, limits and questions. The home page and `llms.txt` both use it |
| `site/home.blood`, `site/demo.blood` | The home page and its rehearsal demo |
| `site/pages.blood` | AI, SQLite, MySQL, PostgreSQL and 404 pages |
| `site/seo.blood` | Titles, sharing tags and structured data |
| `site/styles.css` | All styles |
| `public/` | Files copied as they are: icons, screenshots, `og.png` |
| `public/cd7d…f9.txt` | Key for [IndexNow](https://www.indexnow.org), which tells Bing and others about changed pages. Keep it |
| `og/og.html` | Source of `og.png`. Open it at 1200 × 630 and take a screenshot |
| `vendor/blood-web/` | A copy of the framework, see [VENDORED.md](vendor/blood-web/VENDORED.md) |

When TableHatch changes, update `site/features.blood`. Screenshots are WebP files at 1240 and 2480 pixels wide.

To move to another address, change `ORIGIN` and `BASE` in `site/main.blood`, and the folder in `.github/workflows/deploy.yml`.

## License

[MIT](LICENSE)
