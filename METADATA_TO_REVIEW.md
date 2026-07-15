# Metadata to review before publication

Replace or confirm the following information before creating the GitHub release:

## Creators

Current metadata contains only:

- Lucas Soares Rodrigues

Add every person who should receive citation credit for creating the code,
dataset, or chromatogram collection. Preserve the agreed author order.

## Persistent identifiers

- Add each creator's ORCID.
- Add the DOI of the associated journal article using the relation
  `isSupplementTo`.
- After publication, add the Zenodo DOI to `README.md` and `CITATION.cff`.

## Affiliations

Add the affiliation applicable at the time the research output was created.
Do not automatically copy the present employment affiliation if the work was
performed under another institution.

## Funding

Add grant agency and award identifiers when applicable.

## Software environment

Run in the final analysis environment:

```r
sessionInfo()
```

Save the output as `sessionInfo.txt` and commit it before the release.

## License

This package currently proposes:

- MIT for code;
- CC BY 4.0 for data and documentation;
- CC BY 4.0 as the overall Zenodo record license because the archived object is
  a mixed research package.

Confirm this choice with all creators and any journal or institutional policy.

## Related article

Insert the complete citation and DOI in `README.md`. Also add a
`related_identifiers` block to `.zenodo.json`, for example:

```json
"related_identifiers": [
  {
    "identifier": "https://doi.org/ARTICLE_DOI",
    "relation": "isSupplementTo",
    "resource_type": "publication-article"
  }
]
```
