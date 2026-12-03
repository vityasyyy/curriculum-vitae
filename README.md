# Muhammad Argya Vityasy — CV

LaTeX source for Muhammad Argya Vityasy's one-page CV.

## Compiled CV

[**Muhammad_Argya_Vityasy_CV.pdf**](./Muhammad_Argya_Vityasy_CV.pdf)

The PDF at the repository root is the file the portfolio site downloads. CI
rebuilds and commits it on every push to `main` that changes the CV source.

## Source

- `src/main.tex` — content, header, section order, bullets.
- `src/settings.tex` — XeLaTeX/fontspec setup, page geometry, section and list formatting.
- `Makefile` — local and Docker build targets.
- `.github/workflows/build.yml` — build, artifact upload, PDF commit, optional portfolio dispatch.

## Requirements

- **XeLaTeX** with `fontspec` (TeX Live or MacTeX).
- **Arial**, or **Liberation Sans** as a metric-compatible fallback. The build also falls back to Helvetica and, in minimal TeX Live containers, TeX Gyre Heros.
- `make` (optional).
- Docker (optional, for `make docker`).

The CV is A4, one page, and uses real selectable text and links.

## Build

### With Make

```bash
make local
```

This runs XeLaTeX twice and copies `build/Muhammad_Argya_Vityasy_CV.pdf` to
`Muhammad_Argya_Vityasy_CV.pdf` at the repository root.

### Without Make

```bash
mkdir -p build
xelatex -output-directory=build -jobname=Muhammad_Argya_Vityasy_CV src/main.tex
xelatex -output-directory=build -jobname=Muhammad_Argya_Vityasy_CV src/main.tex
cp build/Muhammad_Argya_Vityasy_CV.pdf .
```

Run XeLaTeX twice so hyperlinks and the PDF outline resolve.

### With Docker

```bash
make docker
```

Uses `texlive/texlive:latest` with XeLaTeX. No local TeX installation is
required.

### Clean

```bash
make clean
```

Removes `build/` and the root PDF.

## CI

`.github/workflows/build.yml` runs on:

- pushes to `main` that touch `src/**`, `Makefile`, or the workflow itself;
- pull requests that touch those paths;
- manual `workflow_dispatch`.

The workflow compiles with `xu-cheng/latex-action@v3` (`latexmk_use_xelatex:
true`), installs the Alpine `font-liberation` package so XeLaTeX finds
Liberation Sans, and uploads the PDF as an artifact. On pushes to `main` it also
copies the PDF to the repository root and commits it as
`chore(cv): rebuild PDF`. Generated PDFs are excluded from the path filter, so
the commit does not re-trigger the workflow.

### Optional portfolio dispatch

After committing the rebuilt PDF on `main`, the workflow can send a
`repository_dispatch` event (`cv-updated`) to `vityasyyy/portfolio` so the site
can redeploy. This is opt-in:

1. Create a fine-grained personal access token scoped to `vityasyyy/portfolio`
   with **Contents: Read and write** permission.
2. Add it to this repository as the `CV_DISPATCH_TOKEN` secret
   (**Settings → Secrets and variables → Actions**).

If the secret is absent, the dispatch step is skipped and CI still passes. No
PAT is created by this repository.
