#!/bin/bash

# Generate the LaTeX source and supporting data before compilation.
source ./build-settings.sh

export OUTPUT_GSCHOLAR=99-scholarly-bibliometrics.tex
export OUTPUT_GITHUB=99-github-contributions.tex

echo "Generating main LaTeX source"
uv run tools/instantiate-cv-template.py

echo "Fetching bibliography from Zotero"
tools/get-zotero-bibtex.sh

echo "Sanitizing downloaded bib files"
for bibfile in bibliography/*.bib
do
    bibfile_raw="${bibfile%.bib}-raw.bib"
    mv "$bibfile" "$bibfile_raw" 
    uv run tools/sanitize-zotero-bib.py "$bibfile_raw" "$bibfile"
done

if [[ -n "${GSCHOLAR_PROFILE}" && ! -f "$OUTPUT_GSCHOLAR" ]]; then
    echo "Obtaining Google Scholar data for $GSCHOLAR_PROFILE"
    uv run tools/scholarly-metrics.py --profile "$GSCHOLAR_PROFILE" --output "$OUTPUT_GSCHOLAR"
else
    echo "WARNING: reusing existing $OUTPUT_GSCHOLAR, run ./distclean.sh to update on next build"
fi

touch $OUTPUT_GSCHOLAR

if [[ -n "${GITHUB_USER}" && ! -f "$OUTPUT_GITHUB" ]]; then
    echo "Obtaining GitHub contribution data for $GITHUB_USER"
    datecmd=$(which gdate)
    [[ -x "$datecmd" ]] || datecmd=$(which date)
    first_year=$($datecmd --date="5 years ago" +%Y)
    last_year=$($datecmd --date="1 year ago" +%Y)
    uv run tools/github-commits.py --first-year "$first_year" --last-year "$last_year" --username "$GITHUB_USER" --modern-cv --output "$OUTPUT_GITHUB"
else
    echo "WARNING: reusing existing $OUTPUT_GITHUB, run ./distclean.sh to update on next build"
fi

touch $OUTPUT_GITHUB
