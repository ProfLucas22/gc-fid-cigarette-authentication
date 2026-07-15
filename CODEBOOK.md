# Codebook

## Sample identifier structure

Most sample identifiers use:

`PREFIX_BRAND_REPLICATE`

Example: `PGY_3_2`

- `PGY`: analytical category prefix.
- `3`: coded brand identifier within the category.
- `2`: replicate number.

`BRANCO` denotes the analytical blank.

## Prefix dictionary

| Prefix | Label used in the R script | Interpretation |
|---|---|---|
| `PGY` | `Paraguai` | Paraguayan smuggled cigarette brands |
| `BRA` | `Multinacional` | Cigarettes from multinational tobacco companies |
| `FALS` | `Falsificada` | Counterfeits of Paraguayan cigarette brands |
| `ILEG` | `Sem_Registro_Sanitário` | Domestic brands without valid ANVISA sanitary registration |
| `NAC` | `Regional` | Domestic/regional brands with restricted circulation |
| `BRANCO` | blank | Analytical blank |

## Original peak-list file

`ULTRASSOM_FINAL.txt` has two header rows:

1. Sample identifiers are placed every two columns.
2. The first pair is labeled `RT` and `Area`; the same paired structure applies
   to all samples.

Each subsequent row contains a retention time and peak area for every sample.
The structure is the format consumed by `GCalignR::read_peak_list()`.

## Derived long-format file

`derived/ULTRASSOM_FINAL_long.csv` contains:

- `sample_id`
- `peak_row`
- `retention_time_min`
- `area`

It is a direct structural transformation of the original peak list. It does
not perform peak alignment, normalization, filtering, imputation, or class
modeling.
