required_files <- c(
  "Script_Final_ULTRASSOM.R",
  "ULTRASSOM_FINAL.txt",
  "Cromatogramas_Lucas.docx",
  "derived/sample_metadata.csv",
  "derived/ULTRASSOM_FINAL_long.csv"
)

missing_files <- required_files[!file.exists(required_files)]
if (length(missing_files) > 0) {
  stop("Missing repository files: ", paste(missing_files, collapse = ", "))
}

lines <- readLines("ULTRASSOM_FINAL.txt", warn = FALSE, encoding = "UTF-8")
lines <- lines[nzchar(trimws(lines))]

header <- strsplit(lines[[1]], "	", fixed = TRUE)[[1]]
if (length(header) %% 2 != 0) {
  stop("The first header row does not contain an even number of columns.")
}

sample_ids <- header[seq(1, length(header), by = 2)]

message("Peak-list structure:")
message("  chromatographic records: ", length(sample_ids))
message("  data rows: ", length(lines) - 2)
message("  analytical blank present: ", "BRANCO" %in% sample_ids)

stopifnot(length(sample_ids) == 94)
stopifnot("BRANCO" %in% sample_ids)

message("Basic repository validation passed.")
