# Reproducibility notes

The archived R script is preserved as supplied and reflects an interactive,
exploratory analysis history. It should not yet be described as a completely
automated or independently validated reproduction package.

## Execution blockers and fragile sections

1. `scentnovo` is referenced in a confusion table before it is created.
2. `ggplot2` and `ggrepel` functions are called before their libraries are
   attached in the script.
3. The line `TESTE roc` is plain text rather than an R comment and produces a
   parse error.
4. Several analyses use fixed column ranges such as `1:189`, `1:186`, `1:86`,
   and `1:85`; these depend on the exact intermediate object structure.
5. The expression
   `train(scent$grupos~data=scent, method="lda", ...)` is not a valid model
   formula call.
6. An `lda` model object does not ordinarily contain the predicted class as
   `df2$class`; prediction should be obtained from `predict(df2)`.
7. The 60/40 split has no `set.seed()`, so it is not reproducible.
8. Group labels are manually assigned to a randomly generated test subset.
   The label vector can become misaligned or have the wrong length.
9. `testing <- testing[-c(77)]` removes a column by position without explaining
   which variable is intended.
10. Some ROC calls use invalid posterior dimensions or an undefined object
    (`lda_predictionnovo`).
11. The original R and package versions were not supplied.

## Recommended actions before the DOI release

- Preserve this file as provenance, but add a separate finalized analysis script.
- Set and report the random seed.
- Derive group labels programmatically from sample identifiers.
- Select predictor columns by names/type rather than fixed positions.
- Save model outputs and figures to named folders.
- Record `sessionInfo()` or use `renv`.
- Run the full workflow in a clean R session.
- Compare regenerated figures and metrics with the published manuscript.
- Add a short methods-to-code crosswalk identifying which script section
  produced each reported result.

These notes do not invalidate the original scientific analysis; they describe
what is needed for independent computational reproducibility.
