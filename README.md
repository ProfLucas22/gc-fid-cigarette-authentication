# GC-FID cigarette authentication

R code, GC-FID peak-list data, and chromatogram documentation supporting the
chemometric classification of commercial cigarettes marketed in Brazil.

## Associated study

These files support the study:

> *A chemometric method to quickly and efficiently guarantee the authenticity
> of commercialized cigarettes.*

<img width="758" height="525" alt="image" src="https://github.com/user-attachments/assets/53e9cb3a-e232-4716-b9ba-8a21e953f056" />


## Repository contents

- `Script_Final_ULTRASSOM.R` — original R analysis script supplied by the author.
- `ULTRASSOM_FINAL.txt` — original peak-list input in the two-header,
  paired RT/Area format expected by `GCalignR`.
- `Cromatogramas_Lucas.docx` — compiled GC-FID chromatograms.
- `derived/sample_metadata.csv` — machine-readable mapping of sample codes,
  classes, brand codes, and replicates.
- `derived/sample_counts.csv` — summary of chromatograms and coded brands.
- `derived/ULTRASSOM_FINAL_long.csv` — preservation-friendly long-form
  representation derived from the original peak list.
- `code/install_packages.R` — helper script for installing the R packages used.
- `code/validate_repository.R` — basic structural checks for the archived files.
- `docs/CODEBOOK.md` — description of sample prefixes and data structure.
- `docs/REPRODUCIBILITY_NOTES.md` — important limitations of the original script.
- `.zenodo.json` and `CITATION.cff` — metadata for Zenodo and GitHub citation.
- `MANIFEST.sha256` — file checksums for integrity verification.

## Dataset overview

The original peak-list file contains 94 chromatographic records: 93 coded
cigarette samples and one analytical blank. The samples represent 32 coded
brands distributed across five categories. The raw file contains paired
retention-time (`RT`) and peak-area (`Area`) columns for each chromatogram.

| Prefix | Category | Chromatograms | Coded brands |
|---|---|---:|---:|
| BRA | Multinational commercial cigarettes | 32 | 11 |
| PGY | Paraguayan smuggled cigarettes | 21 | 7 |
| NAC | Regional cigarettes with restricted circulation | 22 | 8 |
| ILEG | Cigarettes without valid sanitary registration | 9 | 3 |
| FALS | Counterfeit Paraguayan cigarettes | 9 | 3 |
| BRANCO | Analytical blank | 1 | — |

## R dependencies

The supplied script references the following packages:

- `GCalignR`
- `MASS`
- `lares`
- `corrplot`
- `dplyr`
- `caret`
- `pROC`
- `ggplot2`
- `ggrepel`

Run:

```r
source("code/install_packages.R")
```

The original script expects `ULTRASSOM_FINAL.txt` to be in the working
directory. Both files are therefore retained at repository root.

## Reproducibility status

The R file is preserved as the author's original exploratory analysis script.
It is **not currently a one-click reproducible workflow**: some blocks depend
on objects created interactively, use fixed column positions, or contain
unfinished exploratory commands. Review
`docs/REPRODUCIBILITY_NOTES.md` before public release or reuse.

## Citation

GitHub will display a citation suggestion from `CITATION.cff`. After the first
Zenodo release, add the assigned DOI to this README and update both metadata
files in the next version.

## Licensing

- The R code is available under the MIT License.
- The data, derived tables, and chromatogram documentation are available under
  the Creative Commons Attribution 4.0 International License (CC BY 4.0).

See `LICENSE`, `LICENSE-CODE`, and `LICENSE-DATA`.
