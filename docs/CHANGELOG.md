# Changelog

**English** · [Bahasa Indonesia](CHANGELOG.id.md)

Commit-by-commit change history and modified files in this repository (newest first).

Status legend: `A` Added · `M` Modified · `D` Deleted · `R` Renamed

## Contents

- [2027-01-01: Check the site before it is published](#2027-01-01-check-the-site-before-it-is-published)
- [`05c4c5d` (2026-12-29): Load the slide in the link first](#05c4c5d-2026-12-29-load-the-slide-in-the-link-first)
- [`4892e52` (2026-12-18): Respect connection preferences when preloading slides](#4892e52-2026-12-18-respect-connection-preferences-when-preloading-slides)
- [`9a71978` (2026-12-18): Improve slide transcripts and mobile navigation labels](#9a71978-2026-12-18-improve-slide-transcripts-and-mobile-navigation-labels)
- [`6d5b29b` (2026-12-16): Manage files location](#6d5b29b-2026-12-16-manage-files-location)
- [`dad60e0` (2026-12-14): Add MIT License](#dad60e0-2026-12-14-add-mit-license)
- [`05329b3` (2026-12-12): Separate indicator screening from PCA and report the PCs used](#05329b3-2026-12-12-separate-indicator-screening-from-pca-and-report-the-pcs-used)
- [`0bcf2d1` · 2026-12-07 — Overhaul changelogs with Table of Contents and annotated file lists](#0bcf2d1-2026-12-07-overhaul-changelogs-with-table-of-contents-and-annotated-file-lists)
- [`09cc0a0` · 2026-12-06 — Add bilingual changelogs and link from READMEs](#09cc0a0-2026-12-06-add-bilingual-changelogs-and-link-from-readmes)
- [`ab68251` · 2026-11-30 — Remove dead CSS and R code, translate R comments, fix slide count](#ab68251-2026-11-30-remove-dead-css-and-r-code-translate-r-comments-fix-slide-count)
- [`da92fb7` · 2026-11-26 — Prioritize key findings and add web slides and run guide to README](#da92fb7-2026-11-26-prioritize-key-findings-and-add-web-slides-and-run-guide-to-readme)
- [`7a45615` · 2026-11-15 — Add presentation slides as an interactive web page](#7a45615-2026-11-15-add-presentation-slides-as-an-interactive-web-page)
- [`2419b5f` · 2026-11-06 — Update script reference and formatting in README.id.md](#2419b5f-2026-11-06-update-script-reference-and-formatting-in-readmeidmd)
- [`ce35cd2` · 2026-11-06 — Update script reference in README.md](#ce35cd2-2026-11-06-update-script-reference-in-readmemd)
- [`e4da87d` · 2026-11-06 — Upload updated bilingual README.md and README.id.md](#e4da87d-2026-11-06-upload-updated-bilingual-readmemd-and-readmeidmd)
- [`b3ff32c` · 2026-11-06 — Remove temporary README_EN.md](#b3ff32c-2026-11-06-remove-temporary-readme_enmd)
- [`d69865d` · 2026-11-06 — Remove initial README.md prior to bilingual split](#d69865d-2026-11-06-remove-initial-readmemd-prior-to-bilingual-split)
- [`d357c48` · 2026-11-06 — Upload English README_EN.md draft](#d357c48-2026-11-06-upload-english-readme_enmd-draft)
- [`5cc6012` · 2026-11-06 — Initial upload of PCA and K-Means R script, paper, slides, and README](#5cc6012-2026-11-06-initial-upload-of-pca-and-k-means-r-script-paper-slides-and-readme)

## 2027-01-01: Check the site before it is published

GitHub now opens the site before publishing it. When something is broken, the publish step does not run and the live site stays as it was.

### What changed

- **Site check (`tests/check_site.py`):** opens the pages at desktop and phone width and clicks every tab. It stops on script errors, missing files, dead links inside the site, empty pages and sideways scrolling.
- **Workflow (`.github/workflows/pages.yml`):** publishing waits for the checks. Pull requests are checked and not published.

### Changed files (6)

- `A` `.github/workflows/pages.yml` — run the checks, then publish
- `M` `README.md` — list the site check
- `M` `docs/CHANGELOG.id.md` — this entry, and the hash of the previous one
- `M` `docs/CHANGELOG.md` — this entry, and the hash of the previous one
- `M` `docs/README.id.md` — list the site check
- `A` `tests/check_site.py` — open pages and tabs in Chrome and report what is broken

---

## `05c4c5d` (2026-12-29): Load the slide in the link first

A link to a specific slide, such as `#6`, downloaded slide 1 before the requested one.

### What changed

- **First image (`index.html`):** the page reads the slide number from the address before it requests an image. Links without a valid number still open slide 1, and so does a browser without JavaScript.

### Changed files (3)

- `M` `index.html` — preload the slide in the address
- `M` `docs/CHANGELOG.id.md` — this entry in Indonesian, and the hash of the previous one
- `M` `docs/CHANGELOG.md` — this entry, and the hash of the previous one

---

## `4892e52` (2026-12-18): Respect connection preferences when preloading slides

Apply the same data-saving and 2G checks to slide grid navigation and navigation button previews.

### Changed files (3)

- `M` `index.html` — Route the slide grid through the existing preload guard.
- `M` `docs/CHANGELOG.md` — Record this change and link the previous commit.
- `M` `docs/CHANGELOG.id.md` — Record this change and link the previous commit.

## `9a71978` (2026-12-18): Improve slide transcripts and mobile navigation labels

The viewer now includes the countries visible on slide 21. Mobile controls retain accessible names when labels are hidden.

### What changed

- **`index.html`** Clean up extracted text and wait for navigation intent before preloading another slide.

### Changed files (3)

- `M` `index.html` — Clean up extracted text and wait for navigation intent before preloading another slide.
- `M` `docs/CHANGELOG.md` — Record the changes and link the previous commit.
- `M` `docs/CHANGELOG.id.md` — Record the changes and link the previous commit.

## `6d5b29b` (2026-12-16): Manage files location

Moved documentation and PDFs (`README.id.md`, changelogs, `Paper.pdf`, `Slide.pdf`) into `docs/` and `PCA & CLUSTER.R` into `analysis/`, updating links in `index.html`, `tests/check_analysis.R`, and READMEs.

<details><summary>Changed files (11)</summary>

- `M` `README.md` — Updated relative links and repository structure
- `R` `PCA & CLUSTER.R` -> `analysis/PCA & CLUSTER.R` — Moved from `PCA & CLUSTER.R` to `analysis/PCA & CLUSTER.R`
- `R` `CHANGELOG.id.md` -> `docs/CHANGELOG.id.md` — Moved from `CHANGELOG.id.md` to `docs/CHANGELOG.id.md`
- `M` `docs/CHANGELOG.id.md` — Backfilled previous commit hash and recorded file reorganization
- `R` `CHANGELOG.md` -> `docs/CHANGELOG.md` — Moved from `CHANGELOG.md` to `docs/CHANGELOG.md`
- `M` `docs/CHANGELOG.md` — Backfilled previous commit hash and recorded file reorganization
- `R` `Paper.pdf` -> `docs/Paper.pdf` — Moved from `Paper.pdf` to `docs/Paper.pdf`
- `R` `README.id.md` -> `docs/README.id.md` — Moved from `README.id.md` to `docs/README.id.md`
- `R` `Slide.pdf` -> `docs/Slide.pdf` — Moved from `Slide.pdf` to `docs/Slide.pdf`
- `M` `index.html` — Updated asset and document paths to match the new locations
- `M` `tests/check_analysis.R` — Adjusted file path resolution for the new locations

</details>

---

## `dad60e0` (2026-12-14): Add MIT License

Added an MIT License for the code, so others may reuse it as long as the copyright notice stays with it. Both READMEs now have a License section, which also says that data, images, and libraries from other sources keep their own terms.

### Changed files (5)

- `A` `LICENSE` — MIT License text with the copyright holders
- `M` `README.md` — Added the License section and listed `LICENSE` in the repository structure
- `M` `README.id.md` — Same changes in Indonesian
- `M` `CHANGELOG.md` — Backfilled the previous commit hash and added this entry
- `M` `CHANGELOG.id.md` — Same changes in Indonesian

## `05329b3` (2026-12-12): Separate indicator screening from PCA and report the PCs used

The analysis now selects indicators by header and keeps all six for screening and profiles. The five-variable PCA and the cluster summary share the same complete cases and component counts.

### What changed

- **Input (`PCA & CLUSTER.R`)** validates the CSV and reports KMO and individual MSA before and after removing Generosity from PCA.
- **Component counts (`PCA & CLUSTER.R`)** distinguish the recommendation from the minimum of three used by K-Means. Cumulative variance follows the actual count.
- **Regression check (`tests/check_analysis.R`)** exercises the full script with shuffled columns, missing values and a two-PC recommendation.

### Changed files (6)

- `M` `CHANGELOG.id.md` — Record the update and previous hash in Indonesian.
- `M` `CHANGELOG.md` — Record the update and previous hash in English.
- `M` `PCA & CLUSTER.R` — Validate headers, preserve profiles and align component counts and labels.
- `M` `README.id.md` — Explain CSV headers, component selection and the synthetic check in Indonesian.
- `M` `README.md` — Explain CSV headers, component selection and the synthetic check in English.
- `A` `tests/check_analysis.R` — Test the pipeline on synthetic data and reject malformed schemas.

## `0bcf2d1` (2026-12-07): Overhaul changelogs with Table of Contents and annotated file lists

Restructured both bilingual changelogs to back-fill commit `09cc0a0`, add a clickable Table of Contents, expand commit entries with narrative overviews and structured change bullets, and annotate every changed file.

### What changed

- **Commit backfill (`CHANGELOG.md`, `CHANGELOG.id.md`):** Added the `09cc0a0` entry from `2026-12-06` above all existing commits in newest-first order.
- **Structured navigation and annotations (`CHANGELOG.md`, `CHANGELOG.id.md`):** Added a `## Contents` / `## Daftar Isi` section with GitHub-safe single-hyphen anchors, narrative overviews, `### What changed` / `### Ringkasan perubahan` bullets for substantive commits, and per-file `A`/`M`/`D`/`R` explanations.

### Changed files (2)

- `M` `CHANGELOG.id.md` — Rebuilt Indonesian changelog with Table of Contents, backfilled commit `09cc0a0`, narrative overviews, and annotated file lists
- `M` `CHANGELOG.md` — Rebuilt English changelog with Table of Contents, backfilled commit `09cc0a0`, narrative overviews, and annotated file lists

## `09cc0a0` (2026-12-06): Add bilingual changelogs and link from READMEs

Added initial commit-by-commit changelogs in English and Indonesian and linked them in the repository structure tables of both README files.

### What changed

- **Initial changelogs (`CHANGELOG.md`, `CHANGELOG.id.md`):** Created paired English and Indonesian changelogs documenting commits `5cc6012` through `ab68251`.
- **README structure tables (`README.md`, `README.id.md`):** Added a row linking to `CHANGELOG.md` and `CHANGELOG.id.md` in both repository structure tables.

### Changed files (4)

- `A` `CHANGELOG.id.md` — Added initial Indonesian commit-by-commit changelog
- `A` `CHANGELOG.md` — Added initial English commit-by-commit changelog
- `M` `README.id.md` — Added changelog row to Indonesian repository structure table
- `M` `README.md` — Added changelog row to English repository structure table

## `ab68251` (2026-11-30): Remove dead CSS and R code, translate R comments, fix slide count

Cleaned up unused CSS variables and selectors in the web slide viewer, removed dead code and translated internal comments to English in `PCA & CLUSTER.R`, and corrected the slide count in both READMEs from 25 to 24.

### What changed

- **Web viewer CSS cleanup (`index.html`):** Removed unused `--acc`, `--green`, `.grid[hidden]`, and `.sr` CSS declarations.
- **R script cleanup (`PCA & CLUSTER.R`):** Translated section headers and inline comments into English while preserving Indonesian console/plot output and removing dead code blocks.
- **README corrections (`README.md`, `README.id.md`):** Corrected the slide count from 25 to 24 (`slides/01.webp`–`24.webp`) and noted that internal R code comments are in English.

### Changed files (4)

- `M` `PCA & CLUSTER.R` — Cleaned unused R code and translated internal section/line comments to English
- `M` `README.id.md` — Fixed slide count (25 to 24) and updated language note for R comments
- `M` `README.md` — Fixed slide count (25 to 24) and updated language note for R comments
- `M` `index.html` — Removed unused CSS variables (`--acc`, `--green`) and dead `.grid[hidden]` / `.sr` rules

## `da92fb7` (2026-11-26): Prioritize key findings and add web slides and run guide to README

Reorganized both bilingual READMEs to surface key PCA and K-Means findings near the top and added clearer instructions for viewing the browser slide deck and running a local HTTP server.

### What changed

- **Findings-first structure (`README.md`, `README.id.md`):** Moved variable screening (`Generosity` KMO 0.36 removal, Bartlett test), 88.172% variance across 3 PCs, and the 67/78 `k = 2` cluster summary into a top `## Key findings` section.
- **Web slides and local server guide (`README.md`, `README.id.md`):** Added navigation notes for `index.html` (keyboard arrows, thumbnail grid, full-screen button), `python -m http.server 8000` instructions, and a repository structure table.

### Changed files (2)

- `M` `README.id.md` — Prioritized key findings and added web-slide navigation and local server guide in Indonesian
- `M` `README.md` — Prioritized key findings and added web-slide navigation and local server guide in English

## `7a45615` (2026-11-15): Add presentation slides as an interactive web page

Built an interactive browser slide viewer (`index.html`) backed by 24 full-resolution WebP slides and 24 thumbnail images, and linked the online deck at the top of both READMEs.

### What changed

- **Browser slide viewer (`index.html`):** Added a responsive dark-themed slide deck viewer with keyboard/button navigation, progress bar, thumbnail overview grid, full-screen mode, and PDF download links.
- **WebP slide assets (`slides/01.webp`–`24.webp`, `slides/thumbs/01.webp`–`24.webp`):** Exported all 24 presentation slides and matching thumbnails for fast browser loading.
- **README links (`README.md`, `README.id.md`):** Added the GitHub Pages live slide URL (`https://febrianggi.github.io/global-well-being/`) near the top of both READMEs.

<details>
<summary>Changed files (51)</summary>

- `M` `README.id.md` — Added online slides URL to Indonesian README
- `M` `README.md` — Added online slides URL to English README
- `A` `index.html` — Added interactive dark-themed browser slide viewer
- `A` `slides/01.webp` — Added WebP export for slide 01
- `A` `slides/02.webp` — Added WebP export for slide 02
- `A` `slides/03.webp` — Added WebP export for slide 03
- `A` `slides/04.webp` — Added WebP export for slide 04
- `A` `slides/05.webp` — Added WebP export for slide 05
- `A` `slides/06.webp` — Added WebP export for slide 06
- `A` `slides/07.webp` — Added WebP export for slide 07
- `A` `slides/08.webp` — Added WebP export for slide 08
- `A` `slides/09.webp` — Added WebP export for slide 09
- `A` `slides/10.webp` — Added WebP export for slide 10
- `A` `slides/11.webp` — Added WebP export for slide 11
- `A` `slides/12.webp` — Added WebP export for slide 12
- `A` `slides/13.webp` — Added WebP export for slide 13
- `A` `slides/14.webp` — Added WebP export for slide 14
- `A` `slides/15.webp` — Added WebP export for slide 15
- `A` `slides/16.webp` — Added WebP export for slide 16
- `A` `slides/17.webp` — Added WebP export for slide 17
- `A` `slides/18.webp` — Added WebP export for slide 18
- `A` `slides/19.webp` — Added WebP export for slide 19
- `A` `slides/20.webp` — Added WebP export for slide 20
- `A` `slides/21.webp` — Added WebP export for slide 21
- `A` `slides/22.webp` — Added WebP export for slide 22
- `A` `slides/23.webp` — Added WebP export for slide 23
- `A` `slides/24.webp` — Added WebP export for slide 24
- `A` `slides/thumbs/01.webp` — Added WebP thumbnail for slide 01
- `A` `slides/thumbs/02.webp` — Added WebP thumbnail for slide 02
- `A` `slides/thumbs/03.webp` — Added WebP thumbnail for slide 03
- `A` `slides/thumbs/04.webp` — Added WebP thumbnail for slide 04
- `A` `slides/thumbs/05.webp` — Added WebP thumbnail for slide 05
- `A` `slides/thumbs/06.webp` — Added WebP thumbnail for slide 06
- `A` `slides/thumbs/07.webp` — Added WebP thumbnail for slide 07
- `A` `slides/thumbs/08.webp` — Added WebP thumbnail for slide 08
- `A` `slides/thumbs/09.webp` — Added WebP thumbnail for slide 09
- `A` `slides/thumbs/10.webp` — Added WebP thumbnail for slide 10
- `A` `slides/thumbs/11.webp` — Added WebP thumbnail for slide 11
- `A` `slides/thumbs/12.webp` — Added WebP thumbnail for slide 12
- `A` `slides/thumbs/13.webp` — Added WebP thumbnail for slide 13
- `A` `slides/thumbs/14.webp` — Added WebP thumbnail for slide 14
- `A` `slides/thumbs/15.webp` — Added WebP thumbnail for slide 15
- `A` `slides/thumbs/16.webp` — Added WebP thumbnail for slide 16
- `A` `slides/thumbs/17.webp` — Added WebP thumbnail for slide 17
- `A` `slides/thumbs/18.webp` — Added WebP thumbnail for slide 18
- `A` `slides/thumbs/19.webp` — Added WebP thumbnail for slide 19
- `A` `slides/thumbs/20.webp` — Added WebP thumbnail for slide 20
- `A` `slides/thumbs/21.webp` — Added WebP thumbnail for slide 21
- `A` `slides/thumbs/22.webp` — Added WebP thumbnail for slide 22
- `A` `slides/thumbs/23.webp` — Added WebP thumbnail for slide 23
- `A` `slides/thumbs/24.webp` — Added WebP thumbnail for slide 24

</details>

## `2419b5f` (2026-11-06): Update script reference and formatting in README.id.md

Updated the R script filename reference from the draft name to `PCA & CLUSTER.R` and normalized the trailing newline in `README.id.md`.

### Changed files (1)

- `M` `README.id.md` — Fixed R script filename reference to `PCA & CLUSTER.R` and trailing newline

## `ce35cd2` (2026-11-06): Update script reference in README.md

Updated the R script filename reference from the draft name to `PCA & CLUSTER.R` in `README.md`.

### Changed files (1)

- `M` `README.md` — Fixed R script filename reference to `PCA & CLUSTER.R`

## `e4da87d` (2026-11-06): Upload updated bilingual README.md and README.id.md

Uploaded the finalized bilingual `README.md` and `README.id.md` files with matching sections, findings, and cross-language links.

### Changed files (2)

- `A` `README.id.md` — Added finalized Indonesian README documentation
- `A` `README.md` — Added finalized English README documentation

## `b3ff32c` (2026-11-06): Remove temporary README_EN.md

Deleted the temporary `README_EN.md` file after consolidating the bilingual documentation into `README.md` and `README.id.md`.

### Changed files (1)

- `D` `README_EN.md` — Deleted temporary English draft README

## `d69865d` (2026-11-06): Remove initial README.md prior to bilingual split

Deleted the initial `README.md` file before uploading the paired English (`README.md`) and Indonesian (`README.id.md`) versions.

### Changed files (1)

- `D` `README.md` — Deleted initial single-file README

## `d357c48` (2026-11-06): Upload English README_EN.md draft

Uploaded `README_EN.md` as an initial English draft of the Global Well-Being project documentation.

### Changed files (1)

- `A` `README_EN.md` — Added initial English draft README

## `5cc6012` (2026-11-06): Initial upload of PCA and K-Means R script, paper, slides, and README

Uploaded the multivariate analysis R script (`PCA & CLUSTER.R`), written report (`Paper.pdf`), presentation deck (`Slide.pdf`), and initial `README.md` analyzing 145 countries from the 2025 World Happiness Report.

### What changed

- **Multivariate R pipeline (`PCA & CLUSTER.R`):** Added data cleaning, KMO/Bartlett assumption checks, Mahalanobis outlier detection, PCA extraction, Elbow/Silhouette K-Means clustering, and cluster profiling.
- **Reports and documentation (`Paper.pdf`, `Slide.pdf`, `README.md`):** Uploaded the Indonesian report, slide deck PDF, and initial repository README.

### Changed files (4)

- `A` `PCA & CLUSTER.R` — Added end-to-end R script for PCA and K-Means clustering
- `A` `Paper.pdf` — Added full written report PDF in Indonesian
- `A` `README.md` — Added initial repository README
- `A` `Slide.pdf` — Added presentation slide deck PDF in Indonesian
