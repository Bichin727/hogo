# hogo

Hugo blog with [FixIt](https://github.com/hugo-fixit/FixIt) theme.

## Local development

```powershell
.\scripts\hugo-server.ps1
```

Open http://localhost:1313/

## GitHub Pages

1. In the repo on GitHub: **Settings → Pages → Build and deployment → Source** → **GitHub Actions**
2. Push to `main`; the workflow `.github/workflows/github-pages.yml` builds and deploys automatically
3. Live site: https://bichin727.github.io/hogo/

First-time setup (Dart Sass):

```powershell
.\scripts\setup-dart-sass.ps1
```
