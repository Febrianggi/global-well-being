# Global Well-Being Analysis with PCA and K-Means Clustering

**English** · [Bahasa Indonesia](docs/README.id.md)

A multivariate analysis in R that reduces and clusters 145 countries on well-being indicators from the 2025 World Happiness Report (147 initial countries, 2 dropped for missing values). The repository includes an interactive browser slide deck, the full report PDF, and the reproducible R script.

- **Online slides:** https://febrianggi.github.io/global-well-being/
- **Downloads:** [`docs/Slide.pdf`](docs/Slide.pdf) · [`docs/Paper.pdf`](docs/Paper.pdf)

## Key findings

- **Variable screening:** Out of six initial indicators, `Generosity` was removed because its individual measure of sampling adequacy (MSA) was **0.36** (below the 0.5 threshold). On the remaining five indicators, Bartlett's test of sphericity is strongly significant (chi-square **271.634**, `p` ≈ `1.5 × 10^-52`), confirming adequate correlation for PCA.
- **Three principal components explain 88.172% of total variance** (PC1 eigenvalue **2.821**):
  - **PC1:** General well-being (`Log GDP per capita`, `Social support`, `Healthy life expectancy`).
  - **PC2:** Dominated by `Perceptions of corruption`.
  - **PC3:** Dominated by `Freedom to make life choices`.
- **Two global well-being clusters (`k = 2`):** The Elbow method suggests `k = 4`, while the Silhouette method favours `k = 2` (average width **0.386**). Using `k = 2`:
  - **Cluster 1 (67 countries):** Lower average scores across the five well-being indicators.
  - **Cluster 2 (78 countries):** Higher average scores across the five well-being indicators.

## How to read the online slides and paper

Open https://febrianggi.github.io/global-well-being/ (served from [`index.html`](index.html)) to step through all **24 slides** (`slides/01.webp` to `slides/24.webp`) directly in the browser:

- Use the on-screen arrows (`‹` / `›`) or keyboard arrow keys to move slide by slide.
- Click **All slides** to open the thumbnail grid and jump directly to a specific chart (KMO/Bartlett checks, scree plot, biplot, Elbow/Silhouette selection, or cluster map/profiles).
- Click **Full screen** for presentation view, or use the header links to download [`docs/Slide.pdf`](docs/Slide.pdf) and [`docs/Paper.pdf`](docs/Paper.pdf).

**Language note:** The slide deck, full paper, and R script console/plot output are written in Indonesian (internal code comments are in English), while variable names and statistical terms (`well-being`, `clustering`, `eigenvalue`) stay in English.

## Variables and workflow

The analysis starts with six variables from the World Happiness Report (`Log GDP per capita`, `Social support`, `Healthy life expectancy`, `Freedom to make life choices`, `Generosity`, and `Perceptions of corruption`) and runs on the five retained variables after dropping `Generosity`.

[`analysis/PCA & CLUSTER.R`](analysis/PCA%20&%20CLUSTER.R) executes five steps end to end:

1. **Data preparation.** Keep the same complete rows across all six indicators for screening and profiling (147 to 145 countries in the study).
2. **Screening.** Report overall KMO and each MSA before and after removing `Generosity`. Standardize the remaining five indicators for Bartlett’s test, outlier checks and PCA.
3. **PCA.** The recommended count is the larger of the number of eigenvalues above one and the first component count reaching 70% cumulative variance. K-Means uses at least three PCs to retain the three axes interpreted in the report. The summary gives both counts and the cumulative variance actually used.
4. **K-Means on PCA scores:** Compare `k` with Elbow and Silhouette (`set.seed(42)`).
5. **Cluster profiles.** Report means of all six original indicators, including `Generosity`, and list member countries.

## How to run locally

### 1. View the web slides locally

Serve the repository root over HTTP so the browser loads the 24 WebP slides cleanly:

```bash
python -m http.server 8000
```

Open http://localhost:8000 in your browser. Stop the server with `Ctrl+C`.

### 2. Reproduce the R analysis

Install R and the required packages:

```r
install.packages(c(
  "tidyverse", "factoextra", "FactoMineR",
  "psych", "cluster", "corrplot"
))
```

Download the 2025 data from https://data.worldhappiness.report. The raw data are not included. Save a UTF-8 CSV with a semicolon delimiter and decimal comma. Column order is arbitrary. Supply one row per country and unique column names.

| Field | Accepted headers |
|---|---|
| Country | `Country name` or `Country` |
| Indicators | `Log GDP`, `Social support`, `Healthy life expectancy`, `Freedom`, `Generosity`, `Perceptions of corruption` |
| Long names also accepted | `Log GDP per capita`, `Healthy life expectancy at birth`, `Freedom to make life choices` |
| Optional | `Year` must be 2025 when supplied. `Rank` is ignored. |

Run [PCA & CLUSTER.R](analysis/PCA%20&%20CLUSTER.R) in a clean RStudio session. Choose the CSV when prompted. Check the reported 67/78 split against the original data using seed 42.

To test the full script without the original data, run `Rscript tests/check_analysis.R` from the project root. The synthetic example checks a two-PC recommendation against three PCs used. It does not validate the published estimates.

## Repository structure

| Path | Contents |
|---|---|
| [`index.html`](index.html) | Browser slide viewer |
| `slides/` | 24 WebP presentation slides |
| [`docs/Slide.pdf`](docs/Slide.pdf) | Full presentation deck (PDF, Indonesian) |
| [`docs/Paper.pdf`](docs/Paper.pdf) | Written report (PDF, Indonesian) |
| [`analysis/PCA & CLUSTER.R`](analysis/PCA%20&%20CLUSTER.R) | End-to-end R script |
| [`tests/check_site.py`](tests/check_site.py) | Opens every page and tab in Chrome; runs before each deploy |
| [`docs/CHANGELOG.md`](docs/CHANGELOG.md) ([Bahasa Indonesia](docs/CHANGELOG.id.md)) | Commit-by-commit change history |
| [`LICENSE`](LICENSE) | MIT License for the code |

## Data source

Helliwell, J., Layard, R., Sachs, J., De Neve, J.-E., Aknin, L., & Wang, S. (2026). *World Happiness Report*. University of Oxford: Wellbeing Research Centre.

The raw data belong to the publisher; check the World Happiness Report terms of use before redistributing the data file.

## Limitations

- Cross-sectional 2025 snapshot only, so year-to-year changes are not analysed.
- Compares PCA + K-Means only; alternative clustering methods such as hierarchical clustering or DBSCAN are not tested.
- An average silhouette width of 0.386 indicates moderate separation, so boundaries between the two clusters are not sharp.

## License

The code in this repository is released under the [MIT License](LICENSE). Data, images, and libraries from other sources keep their own licenses and terms.
