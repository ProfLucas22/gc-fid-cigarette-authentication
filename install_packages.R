packages <- c(
  "GCalignR",
  "lares",
  "corrplot",
  "dplyr",
  "caret",
  "pROC",
  "ggplot2",
  "ggrepel"
)

missing_packages <- packages[
  !vapply(packages, requireNamespace, logical(1), quietly = TRUE)
]

if (length(missing_packages) > 0) {
  install.packages(missing_packages)
}

message("Package check complete.")
message("MASS is distributed with standard R installations.")
