# Run from the repository root with Rscript tests/check_analysis.R.
# Generated inputs exercise the pipeline, not the published country estimates.
check_analysis <- function() {
  set.seed(24)
  n <- 88L
  x <- rnorm(n)
  y <- rnorm(n)
  sample_data <- data.frame(
    Year = 2025, Rank = seq_len(n), "Country name" = paste("Country", seq_len(n)),
    "Log GDP" = x + rnorm(n, sd = .42),
    "Social support" = x + rnorm(n, sd = .42),
    "Healthy life expectancy" = x + rnorm(n, sd = .42),
    Freedom = y + rnorm(n, sd = .45), Generosity = rnorm(n),
    "Perceptions of corruption" = y + rnorm(n, sd = .45), check.names = FALSE
  )
  sample_data$Generosity[3] <- NA_real_
  sample_data[5, 5] <- NA_real_
  csv <- tempfile(fileext = ".csv")
  on.exit(unlink(csv), add = TRUE)
  put <- function(d) write.csv2(d, csv, row.names = FALSE)
  put(sample_data[, c(8, 4, 3, 1, 9, 5, 6, 2, 7)])
  file.choose <- function() csv
  pdf(NULL)
  on.exit(dev.off(), add = TRUE)
  output <- capture.output(source("analysis/PCA & CLUSTER.R", encoding = "UTF-8", local = TRUE))

  by_cluster <- tapply(df_screen$Generosity, kmeans_hasil$cluster, mean)
  stopifnot(nrow(df_screen) == 86L, sum(profil_tabel$Jumlah_Negara) == 86L,
            length(kmo_awal$MSAi) == 6L, length(kmo_hasil$MSAi) == 5L,
            !"Generosity" %in% colnames(df_scaled),
            isTRUE(all.equal(profil_tabel$Kedermawanan_rata, as.numeric(round(by_cluster, 3)))),
            n_pc == 2L, n_pc_kmeans == 3L, ncol(kmeans_hasil$centers) == 3L,
            var_explained == eigen_tabel[3, "Cumulative (%)"],
            any(grepl(pc_summary, tail(output, 10), fixed = TRUE)))

  put(sample_data)
  stopifnot(identical(read_whr(csv), whr))
  for (bad in list(sample_data[, -8], cbind(sample_data, Generosity = sample_data$Generosity),
                   transform(sample_data, Freedom = "bad"), transform(sample_data, Year = 2024),
                   transform(sample_data, Generosity = 1))) {
    put(bad)
    stopifnot(inherits(try(read_whr(csv), silent = TRUE), "try-error"))
  }
  cat("OK: schema, complete cases, MSA, PC selection, cumulative variance and profiles\n")
}

check_analysis()
