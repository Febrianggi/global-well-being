# Analisis Well-Being Global dengan PCA dan K-Means Clustering

[English](../README.md) · **Bahasa Indonesia**

Analisis multivariat dengan R yang mereduksi dimensi dan mengelompokkan 145 negara berdasarkan indikator kesejahteraan dari World Happiness Report 2025 (dari 147 negara awal, 2 negara dengan nilai hilang dibuang). Repositori ini memuat presentasi slide interaktif di browser, laporan PDF lengkap, dan skrip R untuk reproduksi.

- **Slide online:** https://febrianggi.github.io/global-well-being/
- **Unduhan:** [`docs/Slide.pdf`](Slide.pdf) · [`docs/Paper.pdf`](Paper.pdf)

## Temuan utama

- **Penyaringan variabel:** Dari enam indikator awal, `Generosity` dikeluarkan karena nilai MSA individualnya hanya **0,36** (di bawah ambang kelayakan 0,5). Pada lima indikator tersisa, uji Bartlett signifikan sangat kuat (chi-square **271,634**, `p` ≈ `1,5 × 10^-52`), sehingga korelasinya layak untuk PCA.
- **Tiga komponen utama menjelaskan 88,172% keragaman total** (eigenvalue PC1 sebesar **2,821**):
  - **PC1:** Dimensi kesejahteraan umum (`Log GDP per capita`, `Social support`, `Healthy life expectancy`).
  - **PC2:** Didominasi oleh `Perceptions of corruption`.
  - **PC3:** Didominasi oleh `Freedom to make life choices`.
- **Dua klaster kesejahteraan global (`k = 2`):** Metode Elbow menunjuk `k = 4`, sedangkan Silhouette memilih `k = 2` dengan rata-rata **0,386**. Hasil akhir memakai `k = 2`:
  - **Klaster 1 (67 negara):** Rata-rata lima indikator kesejahteraan lebih rendah.
  - **Klaster 2 (78 negara):** Rata-rata lima indikator kesejahteraan lebih tinggi.

## Cara membaca slide online dan laporan

Buka https://febrianggi.github.io/global-well-being/ (berasal dari [`index.html`](../index.html)) untuk menelusuri seluruh **24 slide** (`slides/01.webp` sampai `slides/24.webp`) langsung di browser:

- Gunakan panah di layar (`‹` / `›`) atau tombol panah di keyboard untuk berpindah slide.
- Klik **All slides** untuk membuka tampilan kisi thumbnail dan melompat langsung ke grafik tertentu (uji KMO/Bartlett, scree plot, biplot, pemilihan Elbow/Silhouette, atau profil klaster).
- Klik **Full screen** untuk mode layar penuh, atau gunakan tautan di header untuk mengunduh [`docs/Slide.pdf`](Slide.pdf) dan [`docs/Paper.pdf`](Paper.pdf).

**Catatan bahasa:** Slide presentasi, paper, serta keluaran konsol dan grafik di skrip R ditulis dalam bahasa Indonesia (komentar kode internal ditulis dalam bahasa Inggris), sedangkan nama variabel dan istilah statistik (`well-being`, `clustering`, `eigenvalue`) tetap memakai istilah Inggris.

## Variabel dan alur analisis

Analisis diawali enam variabel World Happiness Report (`Log GDP per capita`, `Social support`, `Healthy life expectancy`, `Freedom to make life choices`, `Generosity`, dan `Perceptions of corruption`) lalu dilanjutkan dengan lima variabel setelah `Generosity` dikeluarkan.

[`analysis/PCA & CLUSTER.R`](../analysis/PCA%20&%20CLUSTER.R) menjalankan lima tahap dari awal hingga profil klaster:

1. **Penyiapan data.** Gunakan baris yang lengkap pada keenam indikator untuk penyaringan dan profil (147 menjadi 145 negara dalam penelitian).
2. **Penyaringan.** Tampilkan KMO keseluruhan dan MSA tiap indikator sebelum dan sesudah mengeluarkan `Generosity`. Standardisasi lima indikator tersisa untuk uji Bartlett, pemeriksaan pencilan, dan PCA.
3. **PCA.** Rekomendasi mengambil nilai terbesar antara banyaknya eigenvalue di atas satu dan jumlah PC pertama yang mencapai 70% variansi kumulatif. K-Means menggunakan minimal tiga PC untuk mempertahankan ketiga sumbu yang dibahas di laporan. Ringkasan menampilkan kedua jumlah dan variansi kumulatif PC yang dipakai.
4. **K-Means pada skor PCA:** Membandingkan `k` dengan metode Elbow dan Silhouette (`set.seed(42)`).
5. **Profil klaster.** Hitung rata-rata keenam indikator asli, termasuk `Generosity`, dan tampilkan daftar negara anggota.

## Cara menjalankan di lokal

### 1. Membuka slide web di lokal

Jalankan server HTTP lokal dari folder utama repositori agar 24 gambar slide WebP dimuat dengan lancar:

```bash
python -m http.server 8000
```

Buka http://localhost:8000 di browser. Hentikan server dengan `Ctrl+C`.

### 2. Mereproduksi analisis R

Pasang R dan paket berikut:

```r
install.packages(c(
  "tidyverse", "factoextra", "FactoMineR",
  "psych", "cluster", "corrplot"
))
```

Unduh data tahun 2025 dari https://data.worldhappiness.report. Data mentah tidak disertakan. Gunakan CSV UTF-8 dengan pemisah titik koma dan desimal koma. Urutan kolom bebas. Gunakan satu baris per negara dan nama kolom yang unik.

| Isian | Nama kolom yang diterima |
|---|---|
| Negara | `Country name` atau `Country` |
| Indikator | `Log GDP`, `Social support`, `Healthy life expectancy`, `Freedom`, `Generosity`, `Perceptions of corruption` |
| Nama panjang yang juga diterima | `Log GDP per capita`, `Healthy life expectancy at birth`, `Freedom to make life choices` |
| Opsional | Jika ada, `Year` harus bernilai 2025. Kolom `Rank` diabaikan. |

Jalankan [PCA & CLUSTER.R](../analysis/PCA%20&%20CLUSTER.R) di sesi RStudio baru. Pilih CSV saat diminta. Periksa pembagian 67/78 yang dilaporkan menggunakan data asli dan seed 42.

Untuk menguji seluruh skrip tanpa data asli, jalankan `Rscript tests/check_analysis.R` dari akar proyek. Contoh sintetis menguji rekomendasi dua PC dengan tiga PC yang dipakai. Pengujian ini tidak memvalidasi angka penelitian.

## Struktur repositori

| Lokasi | Isi |
|---|---|
| [`index.html`](../index.html) | Penampil slide di browser |
| `slides/` | 24 gambar slide presentasi (WebP) |
| [`docs/Slide.pdf`](Slide.pdf) | Berkas presentasi lengkap (PDF, bahasa Indonesia) |
| [`docs/Paper.pdf`](Paper.pdf) | Laporan tertulis (PDF, bahasa Indonesia) |
| [`analysis/PCA & CLUSTER.R`](../analysis/PCA%20&%20CLUSTER.R) | Skrip R analisis lengkap |
| [`tests/check_site.py`](../tests/check_site.py) | Membuka tiap halaman dan tab di Chrome; berjalan sebelum tiap deploy |
| [`docs/CHANGELOG.id.md`](CHANGELOG.id.md) ([English](CHANGELOG.md)) | Riwayat perubahan per commit |
| [`LICENSE`](../LICENSE) | Lisensi MIT untuk kode |

## Sumber data

Helliwell, J., Layard, R., Sachs, J., De Neve, J.-E., Aknin, L., & Wang, S. (2026). *World Happiness Report*. University of Oxford: Wellbeing Research Centre.

Data asli milik penerbitnya; cek ketentuan penggunaan di situs World Happiness Report sebelum membagikan ulang berkas datanya.

## Keterbatasan

- Data berupa cuplikan satu titik waktu (2025), sehingga perubahan antartahun tidak dianalisis.
- Hanya memakai PCA dan K-Means; metode lain seperti hierarchical clustering atau DBSCAN tidak dibandingkan.
- Nilai rata-rata silhouette 0,386 tergolong sedang, sehingga batas antara kedua klaster tidak terlalu tajam.

## Lisensi

Kode di repositori ini dirilis dengan [Lisensi MIT](../LICENSE). Data, gambar, dan pustaka dari sumber lain tetap mengikuti lisensi dan ketentuan masing-masing.
