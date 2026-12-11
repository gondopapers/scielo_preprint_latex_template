# SciELO Preprints LaTeX template

Single-column `amsart` template (11pt, 1in margins) for SciELO Preprints submissions. Simple single-column with ORCID and all disclaimers that the website automatic system needs.

- `main.tex`: manuscript. Edit the title, the `\author` lines and the `\authorinfo` entries in the author block (affiliation, ORCID iD, optional e-mail line).
- `references.bib`: bibliography, typeset with `oup-abbrvnat.bst` (natbib, numeric).
- `assets/`: raster images and other inputs.
- Closing statements required by SciELO: author contributions, funding, data and code   availability, AI usage and conflict of interest.

Build with `make bib` (pdflatex + bibtex, `--shell-escape`, output in `build/`);`make all` also opens the PDF. TikZ/pgfplots figures are externalized into `build/`.

## License

The template is released under the MIT License (see `LICENSE`). Manuscripts written with it can carry their own license; SciELO Preprints publishes under CC BY 4.0.
