# Nature Submission — LaTeX Template

A minimal, opinionated LaTeX template for preparing a manuscript for
*Nature* (or any sibling journal in the Nature Portfolio with the same
typesetting conventions).

## Files

| File | Purpose |
| --- | --- |
| `main.tex` | Main manuscript: title, authors, summary paragraph, main text, methods, figures, tables. |
| `supplementary.tex` | Supplementary Information document (figures/tables renumbered with an `S` prefix). |
| `cover-letter.tex` | One-page cover letter to the editors. |
| `references.bib` | BibTeX database shared by `main.tex` and `supplementary.tex`. |
| `.gitignore` | Ignores LaTeX build artefacts. |

## Build

With a standard TeX Live / MacTeX distribution and `make` installed:

```bash
make            # build main.pdf, supplementary.pdf, cover-letter.pdf
make main       # just the manuscript
make watch      # rebuild main.pdf on every save (latexmk -pvc)
make wordcount  # texcount on main.tex
make diff OLD=submitted/main.tex   # latexdiff PDF against a previous version
make bundle     # zip sources + PDFs + figures into submission.zip
make clean      # remove LaTeX aux files
make distclean  # also remove PDFs and the bundle
```

Or call `latexmk` directly:

```bash
latexmk -pdf main.tex
```

## Switching to the official `nature.cls`

If you have downloaded Nature's official class file
(`nature.cls`, available from the
[Nature submission guidelines](https://www.nature.com/nature/for-authors/preparing-your-submission)),
drop it next to `main.tex` and replace the first line of `main.tex` with

```latex
\documentclass{nature}
```

You can then remove the geometry, setspace, lineno, and authblk
packages — `nature.cls` handles those itself.

## Bibliography style

The template uses `naturemag.bst` (ships with most TeX Live
distributions as part of the `nature` / `naturemag` bundle). If your
installation lacks it, install it via your package manager
(`tlmgr install naturemag`) or substitute `unsrtnat`.

## Submission checklist

- [ ] Title ≤ 15 words, no jargon
- [ ] Summary paragraph 150–200 words, no citations, no abbreviations
- [ ] Main text within the word limit for your article type
- [ ] ≤ 4 display items (Letter) or ≤ 6 (Article); rest go to Extended Data / SI
- [ ] Methods section present, with Data Availability and Code Availability statements
- [ ] All figures referenced in order; legends self-contained with $n$, statistics, scale bars
- [ ] References in Nature style (numerical superscript, ≤ 30 Letter / ≤ 50 Article)
- [ ] Author contributions and competing interests declared
- [ ] Cover letter explains the advance and why it suits *Nature*
- [ ] Suggested and excluded reviewers listed (optional but recommended)
