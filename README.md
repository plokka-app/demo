# demo

Builds and deploys the plokka website to https://plokka.netlify.app/. The source lives in two submodules; this repository holds only the build.

| Path | Contents |
|---|---|
| `plokka/` | Submodule: [plokka-app/plokka](https://github.com/plokka-app/plokka), the editor |
| `plokka-web/` | Submodule: [plokka-app/plokka-web](https://github.com/plokka-app/plokka-web), the landing page as a plokka deck |
| `scripts/build-site.sh` | Builds the site into `dist/` |
| `netlify.toml` | Netlify build settings |

## Site

| URL | Content | Built by |
|---|---|---|
| `/` | Landing page | `plokka-web/scripts/build.sh`, using the `plokka/` submodule for the export |
| `/demo/` | Editor demo with the example decks | plokka's demo build, with base `/demo/` |
| `/sw.js` | Demo service worker; answers `/api/` and `/__plokka/` | plokka's `vite.demo.config.ts` |

The demo's file API runs in the service worker over each visitor's browser storage, so edits stay in that browser. **Reset demo** restores the example decks.

## Build

Requires Node.js 22 and read access to both submodule repositories.

```sh
git submodule update --init
bash scripts/build-site.sh
python3 -m http.server 8000 --directory dist   # http://localhost:8000
```

The script does not change the submodules.

## Update the site

Each submodule is pinned to a commit. A change in plokka or plokka-web reaches the site only after this repository records the new commit:

```sh
git submodule update --remote plokka plokka-web
git add plokka plokka-web
git commit -m "Update plokka and plokka-web"
```

## Netlify access to the submodules

Both submodule repositories are private. Netlify clones them over SSH with the site's deploy key (`.gitmodules` uses `git@github.com:` URLs for that reason). The public key is under Site configuration → Build & deploy → Continuous deployment → Repository → Deploy key. GitHub accepts a deploy key on one repository only, so for two private submodules the key goes on a GitHub account (for example a machine user) with read access to both repositories.

To clone locally over HTTPS instead of SSH:

```sh
git config url."https://github.com/".insteadOf git@github.com:
```
