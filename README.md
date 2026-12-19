[![Deploy CV](https://github.com/klaeufer/cv/actions/workflows/main.yml/badge.svg)](https://github.com/klaeufer/cv/actions/workflows/main.yml)

# Konstantin Läufer's Curriculum Vitae

This is my CV in LaTeX based on the [moderncv](https://ctan.org/pkg/moderncv) class following [gkthiruvathukal's example](https://github.com/gkthiruvathukal/cv).

You can view/download the latest version [here](https://github.com/klaeufer/cv/releases/latest/download/klaeufer.pdf).

## Updating the CV

To rebuild the CV after updating the publications in the Zotero web library,
- manually rerun the [Deploy CV](https://github.com/klaeufer/cv/actions/workflows/main.yml) workflow,
- then create a [new tagged release](https://github.com/klaeufer/cv/releases/new).

## Building locally

Install [uv](https://docs.astral.sh/uv/getting-started/installation/), `curl`,
and a TeX distribution with `latexmk` and Biber. If refreshing GitHub
contribution data on macOS, also install GNU Coreutils for `gdate`.
Run these commands from the repository root:

```sh
./build-full.sh   # Generate sources, fetch data, and compile the CV
./build-quick.sh  # Recompile using the generated sources already on disk
```

To generate sources without compiling, run `./pre-build.sh`. It invokes the
Python helpers with `uv run`, and you can run them individually the same way
(for example, `uv run tools/instantiate-cv-template.py`). Each helper declares
its own dependencies and uses Python 3.13. uv obtains Python if needed and
uses cached environments; there is no `.venv` to create or activate.

A local Google Scholar refresh uses the authenticated `gh` CLI to update
GitHub repository variables. If the generated metrics file already exists,
the pre-build step reuses it instead of refreshing it.

## Document structure

All personal CV content is in LaTeX sources in the [data](../../tree/main/data) subdirectory, from which the main LaTeX source gets generated automatically:

- Files named `0[0-9]-*.tex` become part of the document *preamble*.
- Files named `[1-9][0-9]-*.tex` constitute the document *body*.
- The files `99-github-contributions.tex` and `99-scholarly-bibliometrics.tex` are generated automatically and can be included in a section of the document body.
- [data/personal-settings.sh](../../tree/main/data/personal-settings.sh) contains these settings:

  - `FULLNAME` for the Google Scholar data
  - `GITHUB_USER` for the activity stats
  - `DOMAIN`, optional local directory, parallel to this repo, containing the user's static website source; the collated bib gets copied to `../${DOMAIN}/_bibliography/papers.bib`


## Bibliography management

We use [Zotero](https://www.zotero.org/) as the single source of truth (SSoT) for our bibliographic data.

In addition, we use the [Better BibTeX](https://retorque.re/zotero-better-bibtex/) (BBT) plugin for Zotero to retain custom BibTeX fields required for additional functionality (within the Zotero `Extra` field), such as

- annotation of authors, e.g., students or self, using `author+an`
- tags used by jekyll-scholar, e.g., `bibtex_show`, `abbr`, and `selected`

If desired, each category of bibliographic references can be a separate Zotero group, e.g.,

- [laufer-inproceedings](https://www.zotero.org/groups/5882358/laufer-incollection)
- [laufer-techreport](https://www.zotero.org/groups/5882364/laufer-techreport)
- ...

This makes it easy to use `\nocite` to pull in all references in the desired category, e.g.,

```LaTeX
\begin{refsection}[bibliography/laufer-inproceedings.bib]
\nocite{*}
\printbibliography[heading=subbibintoc,title={Refereed Conference Papers},sorting=ynt]
\end{refsection}
```

Before the in

- We fetch the bibliography data from the Zotero group URLs in [zotero-bibs.txt](../../tree/main/data/zotero-bibs.txt).
