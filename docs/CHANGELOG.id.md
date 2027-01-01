# Catatan Perubahan

[English](CHANGELOG.md) · **Bahasa Indonesia**

Riwayat perubahan per commit beserta daftar berkas yang berubah di repositori ini (terbaru di atas).

Keterangan status: `A` Ditambahkan · `M` Diubah · `D` Dihapus · `R` Diganti nama

## Daftar Isi

- [2027-01-01: Periksa situs sebelum diterbitkan](#2027-01-01-periksa-situs-sebelum-diterbitkan)
- [`05c4c5d` (2026-12-29): Muat slide pada tautan lebih dulu](#05c4c5d-2026-12-29-muat-slide-pada-tautan-lebih-dulu)
- [`4892e52` (2026-12-18): Sesuaikan pramuat slide dengan kondisi koneksi](#4892e52-2026-12-18-sesuaikan-pramuat-slide-dengan-kondisi-koneksi)
- [`9a71978` (2026-12-18): Perbaiki transkrip dan label navigasi seluler](#9a71978-2026-12-18-perbaiki-transkrip-dan-label-navigasi-seluler)
- [`6d5b29b` (2026-12-16): Merapikan lokasi berkas](#6d5b29b-2026-12-16-merapikan-lokasi-berkas)
- [`dad60e0` (2026-12-14): Menambahkan Lisensi MIT](#dad60e0-2026-12-14-menambahkan-lisensi-mit)
- [`05329b3` (2026-12-12): Memisahkan penyaringan indikator dan melaporkan PC yang digunakan](#05329b3-2026-12-12-memisahkan-penyaringan-indikator-dan-melaporkan-pc-yang-digunakan)
- [`0bcf2d1` · 2026-12-07 — Memperbarui catatan perubahan dengan daftar isi dan penjelasan berkas](#0bcf2d1-2026-12-07-memperbarui-catatan-perubahan-dengan-daftar-isi-dan-penjelasan-berkas)
- [`09cc0a0` · 2026-12-06 — Menambahkan catatan perubahan dwibahasa dan menautkannya dari README](#09cc0a0-2026-12-06-menambahkan-catatan-perubahan-dwibahasa-dan-menautkannya-dari-readme)
- [`ab68251` · 2026-11-30 — Menghapus CSS dan kode R tak terpakai, menerjemahkan komentar R, memperbaiki jumlah slide](#ab68251-2026-11-30-menghapus-css-dan-kode-r-tak-terpakai-menerjemahkan-komentar-r-memperbaiki-jumlah-slide)
- [`da92fb7` · 2026-11-26 — Menempatkan temuan utama di awal dan menambah panduan slide web serta server lokal di README](#da92fb7-2026-11-26-menempatkan-temuan-utama-di-awal-dan-menambah-panduan-slide-web-serta-server-lokal-di-readme)
- [`7a45615` · 2026-11-15 — Menambahkan slide presentasi sebagai halaman web interaktif](#7a45615-2026-11-15-menambahkan-slide-presentasi-sebagai-halaman-web-interaktif)
- [`2419b5f` · 2026-11-06 — Memperbarui nama skrip dan format baris di README.id.md](#2419b5f-2026-11-06-memperbarui-nama-skrip-dan-format-baris-di-readmeidmd)
- [`ce35cd2` · 2026-11-06 — Memperbarui nama skrip R di README.md](#ce35cd2-2026-11-06-memperbarui-nama-skrip-r-di-readmemd)
- [`e4da87d` · 2026-11-06 — Mengunggah pembaruan README.md dan README.id.md dwibahasa](#e4da87d-2026-11-06-mengunggah-pembaruan-readmemd-dan-readmeidmd-dwibahasa)
- [`b3ff32c` · 2026-11-06 — Menghapus berkas sementara README_EN.md](#b3ff32c-2026-11-06-menghapus-berkas-sementara-readme_enmd)
- [`d69865d` · 2026-11-06 — Menghapus README.md awal menjelang pemisahan dwibahasa](#d69865d-2026-11-06-menghapus-readmemd-awal-menjelang-pemisahan-dwibahasa)
- [`d357c48` · 2026-11-06 — Mengunggah draf README_EN.md berbahasa Inggris](#d357c48-2026-11-06-mengunggah-draf-readme_enmd-berbahasa-inggris)
- [`5cc6012` · 2026-11-06 — Unggahan awal skrip R PCA dan K-Means, makalah, slide, dan README](#5cc6012-2026-11-06-unggahan-awal-skrip-r-pca-dan-k-means-makalah-slide-dan-readme)

## 2027-01-01: Periksa situs sebelum diterbitkan

GitHub kini membuka situs sebelum menerbitkannya. Bila ada yang rusak, langkah penerbitan tidak berjalan dan situs yang tayang tetap seperti semula.

### Ringkasan perubahan

- **Pemeriksaan situs (`tests/check_site.py`):** membuka halaman pada lebar desktop dan ponsel lalu mengeklik setiap tab. Pemeriksaan berhenti bila ada galat skrip, berkas hilang, tautan mati di dalam situs, halaman kosong, atau halaman yang bergeser ke samping.
- **Alur kerja (`.github/workflows/pages.yml`):** penerbitan menunggu pemeriksaan. Pull request diperiksa dan tidak diterbitkan.

### Berkas berubah (6)

- `A` `.github/workflows/pages.yml` — menjalankan pemeriksaan, lalu menerbitkan situs
- `M` `README.md` — mencantumkan pemeriksaan situs
- `M` `docs/CHANGELOG.id.md` — entri ini, dan hash entri sebelumnya
- `M` `docs/CHANGELOG.md` — entri ini, dan hash entri sebelumnya
- `M` `docs/README.id.md` — mencantumkan pemeriksaan situs
- `A` `tests/check_site.py` — membuka halaman dan tab di Chrome lalu melaporkan yang rusak

---

## `05c4c5d` (2026-12-29): Muat slide pada tautan lebih dulu

Tautan ke slide tertentu, misalnya `#6`, mengunduh slide 1 sebelum slide yang diminta.

### Ringkasan perubahan

- **Gambar pertama (`index.html`):** halaman membaca nomor slide dari alamat sebelum meminta gambar. Tautan tanpa nomor yang valid tetap membuka slide 1, begitu juga peramban tanpa JavaScript.

### Berkas berubah (3)

- `M` `index.html` — memuat awal slide yang ada di alamat
- `M` `docs/CHANGELOG.id.md` — entri ini, dan hash entri sebelumnya
- `M` `docs/CHANGELOG.md` — entri ini dalam bahasa Inggris, dan hash entri sebelumnya

---

## `4892e52` (2026-12-18): Sesuaikan pramuat slide dengan kondisi koneksi

Gunakan pemeriksaan penghemat data dan koneksi 2G yang sama saat memilih slide dari kisi dan saat mengarahkan fokus ke tombol navigasi.

### Berkas berubah (3)

- `M` `index.html` — Gunakan fungsi pramuat yang sama saat memilih slide dari kisi.
- `M` `docs/CHANGELOG.md` — Catat perubahan ini dan tautkan commit sebelumnya.
- `M` `docs/CHANGELOG.id.md` — Catat perubahan ini dan tautkan commit sebelumnya.

## `9a71978` (2026-12-18): Perbaiki transkrip dan label navigasi seluler

Penampil kini mencantumkan negara yang terlihat pada slide 21. Tombol seluler mempertahankan nama aksesibel saat label disembunyikan.

### Ringkasan perubahan

- **`index.html`** Rapikan hasil ekstraksi teks dan tunggu interaksi navigasi sebelum memuat slide berikutnya.

### Berkas berubah (3)

- `M` `index.html` — Rapikan hasil ekstraksi teks dan tunggu interaksi navigasi sebelum memuat slide berikutnya.
- `M` `docs/CHANGELOG.md` — Catat perubahan dan tautkan commit sebelumnya.
- `M` `docs/CHANGELOG.id.md` — Catat perubahan dan tautkan commit sebelumnya.

## `6d5b29b` (2026-12-16): Merapikan lokasi berkas

Memindahkan dokumentasi dan PDF (`README.id.md`, catatan perubahan, `Paper.pdf`, `Slide.pdf`) ke `docs/` serta `PCA & CLUSTER.R` ke `analysis/`, sambil memperbarui tautan di `index.html`, `tests/check_analysis.R`, dan README.

<details><summary>Berkas berubah (11)</summary>

- `M` `README.md` — Memperbarui tautan relatif dan struktur repositori
- `R` `PCA & CLUSTER.R` -> `analysis/PCA & CLUSTER.R` — Dipindahkan dari `PCA & CLUSTER.R` ke `analysis/PCA & CLUSTER.R`
- `R` `CHANGELOG.id.md` -> `docs/CHANGELOG.id.md` — Dipindahkan dari `CHANGELOG.id.md` ke `docs/CHANGELOG.id.md`
- `M` `docs/CHANGELOG.id.md` — Mengisi hash commit sebelumnya dan mencatat penataan lokasi berkas
- `R` `CHANGELOG.md` -> `docs/CHANGELOG.md` — Dipindahkan dari `CHANGELOG.md` ke `docs/CHANGELOG.md`
- `M` `docs/CHANGELOG.md` — Mengisi hash commit sebelumnya dan mencatat penataan lokasi berkas
- `R` `Paper.pdf` -> `docs/Paper.pdf` — Dipindahkan dari `Paper.pdf` ke `docs/Paper.pdf`
- `R` `README.id.md` -> `docs/README.id.md` — Dipindahkan dari `README.id.md` ke `docs/README.id.md`
- `R` `Slide.pdf` -> `docs/Slide.pdf` — Dipindahkan dari `Slide.pdf` ke `docs/Slide.pdf`
- `M` `index.html` — Memperbarui jalur aset/dokumen agar mengikuti lokasi baru
- `M` `tests/check_analysis.R` — Menyesuaikan jalur pembacaan berkas terhadap lokasi baru

</details>

---

## `dad60e0` (2026-12-14): Menambahkan Lisensi MIT

Menambahkan Lisensi MIT untuk kode, sehingga orang lain boleh memakainya ulang asalkan pemberitahuan hak cipta tetap disertakan. Kedua README kini punya bagian Lisensi, yang juga menyebutkan bahwa data, gambar, dan pustaka dari sumber lain tetap mengikuti ketentuan masing-masing.

### Berkas berubah (5)

- `A` `LICENSE` — Teks Lisensi MIT beserta pemegang hak cipta
- `M` `README.md` — Menambahkan bagian License dan mencantumkan `LICENSE` di struktur repositori
- `M` `README.id.md` — Perubahan yang sama dalam bahasa Indonesia
- `M` `CHANGELOG.md` — Mengisi hash commit sebelumnya dan menambahkan entri ini
- `M` `CHANGELOG.id.md` — Perubahan yang sama dalam bahasa Indonesia

## `05329b3` (2026-12-12): Memisahkan penyaringan indikator dan melaporkan PC yang digunakan

Analisis kini memilih indikator berdasarkan nama dan mempertahankan keenamnya untuk penyaringan serta profil. PCA lima indikator dan ringkasan klaster memakai baris lengkap yang sama.

### Ringkasan perubahan

- **Input (`PCA & CLUSTER.R`)** memeriksa CSV dan menampilkan KMO serta MSA tiap indikator sebelum dan sesudah mengeluarkan Generosity dari PCA.
- **Jumlah komponen (`PCA & CLUSTER.R`)** membedakan rekomendasi dari jumlah yang dipakai K-Means, minimal tiga PC. Variansi kumulatif mengikuti jumlah yang dipakai.
- **Uji regresi (`tests/check_analysis.R`)** menjalankan skrip dengan posisi kolom acak, nilai hilang dan rekomendasi dua PC.

### Berkas berubah (6)

- `M` `CHANGELOG.id.md` — Mencatat perubahan dan hash sebelumnya dalam bahasa Indonesia.
- `M` `CHANGELOG.md` — Mencatat perubahan dan hash sebelumnya dalam bahasa Inggris.
- `M` `PCA & CLUSTER.R` — Memvalidasi nama kolom, menjaga profil dan menyelaraskan jumlah serta label komponen.
- `M` `README.id.md` — Menjelaskan nama kolom CSV, pemilihan komponen dan uji sintetis dalam bahasa Indonesia.
- `M` `README.md` — Menjelaskan nama kolom CSV, pemilihan komponen dan uji sintetis dalam bahasa Inggris.
- `A` `tests/check_analysis.R` — Menguji alur dengan data sintetis dan memeriksa penolakan skema yang keliru.

## `0bcf2d1` (2026-12-07): Memperbarui catatan perubahan dengan daftar isi dan penjelasan berkas

Merombak kedua catatan perubahan dwibahasa untuk mengisi commit `09cc0a0` yang belum tercatat, menambahkan daftar isi yang dapat diklik, memperluas penjelasan setiap commit dengan ringkasan naratif dan poin perubahan, serta memberi keterangan pada tiap berkas.

### Ringkasan perubahan

- **Pengisian riwayat commit (`CHANGELOG.md`, `CHANGELOG.id.md`):** Menambahkan entri `09cc0a0` dari `2026-12-06` di atas seluruh commit sebelumnya secara berurutan dari terbaru.
- **Navigasi dan anotasi terstruktur (`CHANGELOG.md`, `CHANGELOG.id.md`):** Menambahkan bagian `## Daftar Isi` dengan anchor bertanda hubung tunggal yang kompatibel dengan GitHub, ringkasan naratif, poin `### Ringkasan perubahan` untuk commit substantif, dan keterangan status `A`/`M`/`D`/`R` pada setiap berkas.

### Berkas berubah (2)

- `M` `CHANGELOG.id.md` — Menulis ulang catatan perubahan bahasa Indonesia dengan daftar isi, pengisian commit `09cc0a0`, ringkasan naratif, dan penjelasan berkas
- `M` `CHANGELOG.md` — Menulis ulang catatan perubahan bahasa Inggris dengan daftar isi, pengisian commit `09cc0a0`, ringkasan naratif, dan penjelasan berkas

## `09cc0a0` (2026-12-06): Menambahkan catatan perubahan dwibahasa dan menautkannya dari README

Menambahkan catatan perubahan awal per commit dalam bahasa Inggris dan Indonesia serta menautkannya pada tabel struktur repositori di kedua berkas README.

### Ringkasan perubahan

- **Catatan perubahan awal (`CHANGELOG.md`, `CHANGELOG.id.md`):** Membuat catatan perubahan dwibahasa yang mendokumentasikan riwayat commit dari `5cc6012` hingga `ab68251`.
- **Tabel struktur README (`README.md`, `README.id.md`):** Menambahkan baris tautan ke `CHANGELOG.md` dan `CHANGELOG.id.md` pada tabel struktur repositori masing-masing.

### Berkas berubah (4)

- `A` `CHANGELOG.id.md` — Menambahkan catatan perubahan awal per commit dalam bahasa Indonesia
- `A` `CHANGELOG.md` — Menambahkan catatan perubahan awal per commit dalam bahasa Inggris
- `M` `README.id.md` — Menambahkan baris catatan perubahan pada tabel struktur README bahasa Indonesia
- `M` `README.md` — Menambahkan baris catatan perubahan pada tabel struktur README bahasa Inggris

## `ab68251` (2026-11-30): Menghapus CSS dan kode R tak terpakai, menerjemahkan komentar R, memperbaiki jumlah slide

Membersihkan variabel dan selektor CSS yang tidak terpakai pada penampil slide web, menghapus kode mati dan menerjemahkan komentar internal ke bahasa Inggris di `PCA & CLUSTER.R`, serta memperbaiki jumlah slide pada kedua README dari 25 menjadi 24.

### Ringkasan perubahan

- **Pembersihan CSS penampil web (`index.html`):** Menghapus deklarasi CSS `--acc`, `--green`, `.grid[hidden]`, dan `.sr` yang tidak dipakai.
- **Perapian skrip R (`PCA & CLUSTER.R`):** Menerjemahkan tajuk bagian dan komentar internal ke bahasa Inggris sambil mempertahankan keluaran konsol/plot berbahasa Indonesia dan menghapus blok kode mati.
- **Koreksi README (`README.md`, `README.id.md`):** Memperbaiki jumlah slide dari 25 menjadi 24 (`slides/01.webp`–`24.webp`) dan memperbarui catatan bahwa komentar kode R berbahasa Inggris.

### Berkas berubah (4)

- `M` `PCA & CLUSTER.R` — Membersihkan kode R tak terpakai dan menerjemahkan komentar bagian/baris ke bahasa Inggris
- `M` `README.id.md` — Memperbaiki jumlah slide (25 menjadi 24) dan memperbarui catatan bahasa komentar R
- `M` `README.md` — Memperbaiki jumlah slide (25 menjadi 24) dan memperbarui catatan bahasa komentar R
- `M` `index.html` — Menghapus variabel CSS tak terpakai (`--acc`, `--green`) serta aturan mati `.grid[hidden]` dan `.sr`

## `da92fb7` (2026-11-26): Menempatkan temuan utama di awal dan menambah panduan slide web serta server lokal di README

Menata ulang kedua README dwibahasa agar temuan utama PCA dan K-Means langsung muncul di bagian atas serta menambahkan panduan jelas untuk melihat slide web dan menjalankan server HTTP lokal.

### Ringkasan perubahan

- **Susunan temuan di awal (`README.md`, `README.id.md`):** Memindahkan hasil penapisan variabel (penghapusan `Generosity` dengan KMO 0,36 dan uji Bartlett), 88,172% varians dari 3 PC, serta ringkasan klaster `k = 2` (67 dan 78 negara) ke bagian `## Temuan utama`.
- **Panduan slide web dan server lokal (`README.md`, `README.id.md`):** Menambahkan petunjuk navigasi `index.html` (tombol panah, kisi thumbnail, layar penuh), perintah `python -m http.server 8000`, dan tabel struktur repositori.

### Berkas berubah (2)

- `M` `README.id.md` — Menonjolkan temuan utama di awal serta menambahkan panduan navigasi slide web dan server lokal dalam bahasa Indonesia
- `M` `README.md` — Menonjolkan temuan utama di awal serta menambahkan panduan navigasi slide web dan server lokal dalam bahasa Inggris

## `7a45615` (2026-11-15): Menambahkan slide presentasi sebagai halaman web interaktif

Membangun penampil slide interaktif berbasis browser (`index.html`) lengkap dengan 24 slide WebP beresolusi penuh dan 24 gambar thumbnail, lalu menautkan halaman tersebut di bagian atas kedua README.

### Ringkasan perubahan

- **Penampil slide browser (`index.html`):** Menambahkan halaman presentasi bertema gelap responsif dengan navigasi tombol/keyboard, bilah progres, kisi thumbnail semua slide, mode layar penuh, dan tautan unduhan PDF.
- **Aset slide WebP (`slides/01.webp`–`24.webp`, `slides/thumbs/01.webp`–`24.webp`):** Mengekspor seluruh 24 slide presentasi beserta thumbnail-nya untuk pemuatan cepat di browser.
- **Tautan di README (`README.md`, `README.id.md`):** Menambahkan URL slide daring GitHub Pages (`https://febrianggi.github.io/global-well-being/`) di bagian atas kedua README.

<details>
<summary>Berkas berubah (51)</summary>

- `M` `README.id.md` — Menambahkan tautan slide daring pada README bahasa Indonesia
- `M` `README.md` — Menambahkan tautan slide daring pada README bahasa Inggris
- `A` `index.html` — Menambahkan penampil slide presentasi interaktif bertema gelap di browser
- `A` `slides/01.webp` — Menambahkan ekspor gambar WebP untuk slide 01
- `A` `slides/02.webp` — Menambahkan ekspor gambar WebP untuk slide 02
- `A` `slides/03.webp` — Menambahkan ekspor gambar WebP untuk slide 03
- `A` `slides/04.webp` — Menambahkan ekspor gambar WebP untuk slide 04
- `A` `slides/05.webp` — Menambahkan ekspor gambar WebP untuk slide 05
- `A` `slides/06.webp` — Menambahkan ekspor gambar WebP untuk slide 06
- `A` `slides/07.webp` — Menambahkan ekspor gambar WebP untuk slide 07
- `A` `slides/08.webp` — Menambahkan ekspor gambar WebP untuk slide 08
- `A` `slides/09.webp` — Menambahkan ekspor gambar WebP untuk slide 09
- `A` `slides/10.webp` — Menambahkan ekspor gambar WebP untuk slide 10
- `A` `slides/11.webp` — Menambahkan ekspor gambar WebP untuk slide 11
- `A` `slides/12.webp` — Menambahkan ekspor gambar WebP untuk slide 12
- `A` `slides/13.webp` — Menambahkan ekspor gambar WebP untuk slide 13
- `A` `slides/14.webp` — Menambahkan ekspor gambar WebP untuk slide 14
- `A` `slides/15.webp` — Menambahkan ekspor gambar WebP untuk slide 15
- `A` `slides/16.webp` — Menambahkan ekspor gambar WebP untuk slide 16
- `A` `slides/17.webp` — Menambahkan ekspor gambar WebP untuk slide 17
- `A` `slides/18.webp` — Menambahkan ekspor gambar WebP untuk slide 18
- `A` `slides/19.webp` — Menambahkan ekspor gambar WebP untuk slide 19
- `A` `slides/20.webp` — Menambahkan ekspor gambar WebP untuk slide 20
- `A` `slides/21.webp` — Menambahkan ekspor gambar WebP untuk slide 21
- `A` `slides/22.webp` — Menambahkan ekspor gambar WebP untuk slide 22
- `A` `slides/23.webp` — Menambahkan ekspor gambar WebP untuk slide 23
- `A` `slides/24.webp` — Menambahkan ekspor gambar WebP untuk slide 24
- `A` `slides/thumbs/01.webp` — Menambahkan thumbnail WebP untuk slide 01
- `A` `slides/thumbs/02.webp` — Menambahkan thumbnail WebP untuk slide 02
- `A` `slides/thumbs/03.webp` — Menambahkan thumbnail WebP untuk slide 03
- `A` `slides/thumbs/04.webp` — Menambahkan thumbnail WebP untuk slide 04
- `A` `slides/thumbs/05.webp` — Menambahkan thumbnail WebP untuk slide 05
- `A` `slides/thumbs/06.webp` — Menambahkan thumbnail WebP untuk slide 06
- `A` `slides/thumbs/07.webp` — Menambahkan thumbnail WebP untuk slide 07
- `A` `slides/thumbs/08.webp` — Menambahkan thumbnail WebP untuk slide 08
- `A` `slides/thumbs/09.webp` — Menambahkan thumbnail WebP untuk slide 09
- `A` `slides/thumbs/10.webp` — Menambahkan thumbnail WebP untuk slide 10
- `A` `slides/thumbs/11.webp` — Menambahkan thumbnail WebP untuk slide 11
- `A` `slides/thumbs/12.webp` — Menambahkan thumbnail WebP untuk slide 12
- `A` `slides/thumbs/13.webp` — Menambahkan thumbnail WebP untuk slide 13
- `A` `slides/thumbs/14.webp` — Menambahkan thumbnail WebP untuk slide 14
- `A` `slides/thumbs/15.webp` — Menambahkan thumbnail WebP untuk slide 15
- `A` `slides/thumbs/16.webp` — Menambahkan thumbnail WebP untuk slide 16
- `A` `slides/thumbs/17.webp` — Menambahkan thumbnail WebP untuk slide 17
- `A` `slides/thumbs/18.webp` — Menambahkan thumbnail WebP untuk slide 18
- `A` `slides/thumbs/19.webp` — Menambahkan thumbnail WebP untuk slide 19
- `A` `slides/thumbs/20.webp` — Menambahkan thumbnail WebP untuk slide 20
- `A` `slides/thumbs/21.webp` — Menambahkan thumbnail WebP untuk slide 21
- `A` `slides/thumbs/22.webp` — Menambahkan thumbnail WebP untuk slide 22
- `A` `slides/thumbs/23.webp` — Menambahkan thumbnail WebP untuk slide 23
- `A` `slides/thumbs/24.webp` — Menambahkan thumbnail WebP untuk slide 24

</details>

## `2419b5f` (2026-11-06): Memperbarui nama skrip dan format baris di README.id.md

Memperbarui rujukan nama skrip R dari nama draf menjadi `PCA & CLUSTER.R` serta merapikan baris akhir pada `README.id.md`.

### Berkas berubah (1)

- `M` `README.id.md` — Memperbarui rujukan nama skrip R menjadi `PCA & CLUSTER.R` dan baris akhir berkas

## `ce35cd2` (2026-11-06): Memperbarui nama skrip R di README.md

Memperbarui rujukan nama skrip R dari nama draf menjadi `PCA & CLUSTER.R` pada `README.md`.

### Berkas berubah (1)

- `M` `README.md` — Memperbarui rujukan nama skrip R menjadi `PCA & CLUSTER.R`

## `e4da87d` (2026-11-06): Mengunggah pembaruan README.md dan README.id.md dwibahasa

Mengunggah pasangan berkas dokumentasi akhir `README.md` dan `README.id.md` dengan susunan bagian, ringkasan temuan, dan tautan antarbahasa yang seragam.

### Berkas berubah (2)

- `A` `README.id.md` — Menambahkan dokumentasi README bahasa Indonesia versi akhir
- `A` `README.md` — Menambahkan dokumentasi README bahasa Inggris versi akhir

## `b3ff32c` (2026-11-06): Menghapus berkas sementara README_EN.md

Menghapus berkas sementara `README_EN.md` setelah dokumentasi dwibahasa dirapikan ke `README.md` dan `README.id.md`.

### Berkas berubah (1)

- `D` `README_EN.md` — Menghapus berkas draf sementara bahasa Inggris

## `d69865d` (2026-11-06): Menghapus README.md awal menjelang pemisahan dwibahasa

Menghapus `README.md` versi awal sebelum mengunggah pasangan berkas bahasa Inggris (`README.md`) dan bahasa Indonesia (`README.id.md`).

### Berkas berubah (1)

- `D` `README.md` — Menghapus README awal sebelum pemisahan dwibahasa

## `d357c48` (2026-11-06): Mengunggah draf README_EN.md berbahasa Inggris

Mengunggah `README_EN.md` sebagai draf awal dokumentasi proyek Global Well-Being dalam bahasa Inggris.

### Berkas berubah (1)

- `A` `README_EN.md` — Menambahkan draf awal README berbahasa Inggris

## `5cc6012` (2026-11-06): Unggahan awal skrip R PCA dan K-Means, makalah, slide, dan README

Mengunggah skrip R analisis multivariat (`PCA & CLUSTER.R`), makalah laporan (`Paper.pdf`), materi presentasi (`Slide.pdf`), dan `README.md` awal untuk pengelompokan 145 negara dari World Happiness Report 2025.

### Ringkasan perubahan

- **Alur analisis R (`PCA & CLUSTER.R`):** Menyertakan pembersihan data, uji KMO/Bartlett, deteksi outlier jarak Mahalanobis, ekstraksi PCA, klasterisasi K-Means dengan Elbow dan Silhouette, serta profil klaster.
- **Laporan dan dokumentasi (`Paper.pdf`, `Slide.pdf`, `README.md`):** Mengunggah makalah berbahasa Indonesia, PDF slide presentasi, dan dokumentasi awal repositori.

### Berkas berubah (4)

- `A` `PCA & CLUSTER.R` — Menambahkan skrip R lengkap untuk analisis PCA dan klasterisasi K-Means
- `A` `Paper.pdf` — Menambahkan laporan tertulis lengkap berformat PDF dalam bahasa Indonesia
- `A` `README.md` — Menambahkan dokumentasi awal repositori
- `A` `Slide.pdf` — Menambahkan berkas slide presentasi PDF dalam bahasa Indonesia
