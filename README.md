# demo

Serves the plokka website at https://plokka.netlify.app/. The repository holds the built site; the source lives in [plokka-app/plokka](https://github.com/plokka-app/plokka) and [plokka-app/plokka-web](https://github.com/plokka-app/plokka-web).

| Path | Contents |
|---|---|
| `site/` | Built site, published by Netlify as is. Generated; do not edit by hand. |
| `SOURCE_COMMITS` | The plokka and plokka-web commits that `site/` was built from |
| `scripts/build-site.sh` | Rebuilds `site/` and `SOURCE_COMMITS` |
| `netlify.toml` | Netlify settings: no build step, publishes `site/` |

## Site

| URL | Content | Built by |
|---|---|---|
| `/` | Landing page | plokka-web's `scripts/build.sh`, using plokka's web export |
| `/demo/` | Editor demo with the example decks | plokka's demo build, with base `/demo/` |
| `/sw.js` | Demo service worker; answers `/api/` and `/__plokka/` | plokka's `vite.demo.config.ts` |

The demo's file API runs in the service worker over each visitor's browser storage, so edits stay in that browser. **Reset demo** restores the example decks.

## Update the site

A change in plokka or plokka-web reaches the site only after `site/` is rebuilt and committed here. The build requires Node.js 22 and read access to both source repositories.

```sh
bash scripts/build-site.sh            # builds main of both repositories
git add site SOURCE_COMMITS
git commit -m "Rebuild site from plokka <commit> and plokka-web <commit>"
```

`PLOKKA_REF` and `PLOKKA_WEB_REF` select another branch, tag or commit. The script clones both repositories into `.build/` (ignored by git) and reuses that clone on later runs.

To preview locally:

```sh
python3 -m http.server 8000 --directory site   # http://localhost:8000
```
