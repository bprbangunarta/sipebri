# DOKUMEN ANALISA MENDALAM SISTEM SIPEBRI
**Sistem Pemberian Kredit (SIPEBRI) — Baseline & Architecture Review**  
*Tanggal Analisis: 10 November 2026*  
*Versi Dokumen: 2.0 (Comprehensive AS-IS & Database Structure Review)*  
*Referensi Sumber: Repository `sipebri-amaterasu` & DDL MySQL `dev_sipebri_amaterasu_struktur.sql`*

---

## DAFTAR ISI
1. [Ringkasan Eksekutif](#1-ringkasan-eksekutif)
2. [Analisa Arsitektur Sistem (System Architecture)](#2-analisa-arsitektur-sistem)
   - 2.1 Arsitektur Tingkat Tinggi (High-Level Architecture)
   - 2.2 Lapisan Internal (Internal Layers & Tech Stack)
   - 2.3 Manajemen Autentikasi, Identitas & Otorisasi
   - 2.4 Integrasi Layanan Eksternal (Third-Party & Legacy Integration)
3. [Analisa Alur Sistem & Transisi Status (System Workflows & State Lifecycle)](#3-analisa-alur-sistem--transisi-status)
   - 3.1 Siklus Utama 10 Tahap (End-to-End Credit Lifecycle)
   - 3.2 Subsistem Khusus: KTA, KPMI Amaterasu, dan RSC
   - 3.3 Mekanisme Pengembalian Berkas (Revision Loop)
   - 3.4 Matriks Kamus Status dan Kontrol Proses
4. [Analisa Seluruh Perhitungan Matematis & Finansial (Financial & Scoring Calculations)](#4-analisa-seluruh-perhitungan-matematis--finansial)
   - 4.1 Perhitungan Angsuran & Kapasitas Bayar (Repayment Capacity / RC)
   - 4.2 Perhitungan Batas Maksimal Kredit (Max Plafond)
   - 4.3 Perhitungan Agunan & Nilai Taksasi (Collateral Coverage Ratio)
   - 4.4 Perhitungan Biaya Administrasi, Provisi & Skema Pengikatan
   - 4.5 Perhitungan Analisa Sektor Usaha & Arus Kas Rumah Tangga
   - 4.6 Perhitungan Skoring Kualitatif 5C
   - 4.7 Perhitungan Skoring Kuantitatif KPMI (LPK Amaterasu)
   - 4.8 Simulasi Jadwal Angsuran & Amortisasi
5. [Analisa Mendalam Struktur Database (MySQL Schema Analysis)](#5-analisa-mendalam-struktur-database)
   - 5.1 Karakteristik Fisik & Lingkungan Database
   - 5.2 Dekomposisi & Peta Domain 107 Tabel
   - 5.3 Analisa Integritas Relasional & "Constraint-less Architecture"
   - 5.4 Analisa Bottleneck Performa (Unindexed Foreign Keys)
   - 5.5 Analisa Tipe Data & Komputasi Finansial
   - 5.6 Analisa 26 Views & Ketergantungan Legacy CBS
6. [Temuan Kesenjangan (Gaps), Bug Struktural & Kerentanan](#6-temuan-kesenjangan-gaps-bug-struktural--kerentanan)
   - 6.1 GAP-01: Kolom `data_realisasi.status` Tidak Ada di DDL
   - 6.2 GAP-02: Benturan Unique Key NIK Nasabah (`no_identitas`)
   - 6.3 GAP-03: Truncation Risk saat Pembatalan SPK (`VARCHAR(8)`)
   - 6.4 GAP-04: Default Sentinel `users.code_user` Collision
   - 6.5 GAP-05: Typo Variable pada Biaya Provisi (`$request->privisi`)
   - 6.6 GAP-06: Asumsi Tanggal Dinamis `CURDATE()` pada View SPK
   - 6.7 GAP-07: Resiko Konkurensi Google Sheets API
7. [Rekomendasi Roadmap Modernisasi (TO-BE Blueprint)](#7-rekomendasi-roadmap-modernisasi)

---

# 1. RINGKASAN EKSEKUTIF

SIPEBRI (**Sistem Pemberian Kredit**) adalah aplikasi perbankan inti untuk memproses pengajuan pinjaman/kredit, mulai dari pendaftaran nasabah, survei lapangan, analisa kelayakan kredit, persetujuan komite bertingkat, penerbitan akad kredit/SPK, hingga pencatatan bukti pencairan/realisasi.

Aplikasi ini dibangun menggunakan arsitektur **Monolitik Laravel 9 (PHP 8.2+ 64-bit)** dengan antarmuka *Server-Side Rendered Blade* yang dipadukan dengan interaktivitas *client-side* berbasis jQuery/AdminLTE. Database utama menggunakan **MySQL 9.6.0** yang terdiri dari **107 tabel fisik** dan **26 view**, dengan koneksi eksternal sekunder ke **Microsoft SQL Server** untuk pembacaan data Core Banking System (CBS) historis.

Secara umum, sistem ini memiliki fungsionalitas perbankan yang sangat kaya dan spesifik, mencakup berbagai produk kredit mikro, pertanian musiman, pembiayaan tenaga kerja migran (KPMI), dan restrukturisasi kredit bermasalah (RSC). Namun, dari sisi rekayasa perangkat lunak dan arsitektur database, terdapat beberapa karakteristik kritis:
1. **Fat-Controller & Monolithic Helper**: Logika bisnis terkonsentrasi pada controller besar dan kelas helper `Midle.php` (1.795 baris) serta `RSC.php` (800+ baris).
2. **Dual Computation (Server & Client)**: Sebagian aturan bisnis dan formula kredit krusial dijalankan di JavaScript peramban sebelum dikirim ke server.
3. **Constraint-less Database**: Dari 107 tabel, hanya ada 5 Foreign Key fisik (4 pada tabel role/permission Spatie dan 1 pada detail KPMI). Seluruh integritas referensial bisnis dikelola murni di level kode aplikasi.
4. **Banyak Unindexed Foreign Keys**: Kolom-kolom kunci relasional seperti `pengajuan_kode`, `nasabah_kode`, dan `keuangan_kode` pada tabel bervolume puluhan ribu baris tidak memiliki indeks, yang berpotensi menjadi bottleneck performa.
5. **Kesenjangan (Gap) DDL vs Controller**: Ditemukan beberapa operasi controller yang mengeksekusi update pada kolom yang tidak ada di DDL fisik (`data_realisasi.status`) serta manipulasi string yang berpotensi gagal pada MySQL strict mode.

---

# 2. ANALISA ARSITEKTUR SISTEM

### 2.1 Arsitektur Tingkat Tinggi (High-Level Architecture)

Arsitektur sistem berjalan dalam 3 lapisan utama:

```
+-------------------------------------------------------------------------------+
|                       1. LAPISAN PRESENTASI (CLIENT/BROWSER)                  |
|  - Server-Rendered Blade Templates (AdminLTE / Bootstrap 4 / jQuery)         |
|  - Client-Side Business Logic Scripts (assets/js/myscript/*)                  |
|  - Responsive CSS / Vite Assets (Tailwind / Alpine untuk modul tertentu)      |
+---------------------------------------+---------------------------------------+
                                        | (HTTP / AJAX Request)
                                        v
+-------------------------------------------------------------------------------+
|                       2. LAPISAN APLIKASI (LARAVEL MONOLITH)                  |
|  - Router & Middleware (routes/web.php, auth.php, codex.php, api.php)         |
|  - Role & Permission Enforcement (Spatie HasRoleMiddleware, Gates)            |
|  - 106+ Controllers (Orkestrasi Alur Kerja & Mutasi Data)                     |
|  - Monolithic Helper Classes (App\Models\Midle & App\Models\RSC)              |
|  - Eloquent ORM & Query Builder (DB::table)                                   |
+-------------------+-------------------+-------------------+-------------------+
                    |                   |                   |
                    v                   v                   v
+-----------------------+ +-----------------------+ +-----------------------+
|  DATABASE UTAMA MYSQL | | CORE BANKING (SQLSRV) | |  GOOGLE SHEETS API    |
| - 107 Tabel Fisik     | | - Pembacaan CIF       | | - Simulasi Asuransi   |
| - 26 Database Views   | | - Pembacaan Pinjaman  | | - Skrining Pasific &  |
| - InnoDB / utf8mb4    | | - Rekening Tabungan   | |   Bumida via JSON Cred|
+-----------------------+ +-----------------------+ +-----------------------+
```

### 2.2 Lapisan Internal (Internal Layers & Tech Stack)
- **Framework & Backend**: Laravel Framework 9.52.16. Dependensi transitif pada lockfile mensyaratkan PHP `>= 8.2` (64-bit) karena paket `symfony/string` 7.1 dan `ZipStream`.
- **Database Engine**: MySQL 9.6.0 (Konfigurasi Laravel diset `'strict' => false`).
- **Lapisan Presentasi**:
  - Acuan tata letak utama kredit: `resources/views/theme/app.blade.php`.
  - Layout Tabler: `resources/views/templates/app.blade.php`.
  - Layout Breeze/Vite: `resources/views/layouts/app.blade.php`.
- **Lokalisasi**: `AppServiceProvider::boot()` menetapkan locale `id`, Carbon locale `id`, dan zona waktu `Asia/Jakarta`.

### 2.3 Manajemen Autentikasi, Identitas & Otorisasi
- **Autentikasi Dual-Engine**:
  - Rute login aktif diarahkan ke `codex.login` via [AuthController.php](file:///c:/Users/BPR/Herd/sipebri-amaterasu/app/Http/Controllers/AuthController.php).
  - Sistem melakukan otentikasi ke endpoint REST API **Codex** (`/api/web-auth`), memvalidasi bearer token internal, kemudian menyinkronkan data pengguna (`id`, `name`, `username`, `email`, `code_user`, `kode_kolektor`) ke tabel lokal `users`.
  - Rute login standar Laravel tetap disediakan sebagai fallback.
- **Model Otorisasi Spatie Permission**:
  - Menggunakan tabel `roles`, `permissions`, `model_has_roles`, `model_has_permissions`, dan `role_has_permissions`.
  - Hak akses dikontrol pada rute middleware (`role:Staff Analis|Kasi Analis|...`), filter peran di helper/controller, dan direktif Blade `@can`.
  - `AuthServiceProvider` memberikan bypass Gate penuh untuk role `Administrator`.

### 2.4 Integrasi Layanan Eksternal
1. **Codex SSO**: Sinkronisasi kredensial user, master employee, dan pemetaan kode alias 3 huruf (`code_user`).
2. **Microsoft SQL Server (`sqlsrv`)**: Membaca objek data Core Banking historis: `m_cif` (data induk nasabah), `m_loan` (rekening pinjaman), `m_tabunganc`/`m_tabunganb` (rekening simpanan), dan `m_loan_tagihan`.
3. **Google Sheets API**: Terhubung via Google Client Service Account (`credential.json`) pada `PerhitunganController` untuk menulis dan membaca cell simulasi premi asuransi jiwa (AJK Pasific & Bumida) serta simulasi TLO kendaraan.
4. **Filesystem Storage**: Menggunakan disk `public` (symlink ke `storage/app/public`) untuk foto identitas, KK, agunan, dan bukti realisasi; disk `local` untuk dokumen rahasia KPMI.

---

# 3. ANALISA ALUR SISTEM & TRANSISI STATUS

### 3.1 Siklus Utama 10 Tahap (End-to-End Credit Lifecycle)

```
[1. Pendaftaran] ---> [2. Pelengkapan Data] ---> [3. Otorisasi Bagian]
                                                         |
[5. Analisa Kredit] <--- [4b. Bypass KTA] <--- [4a. Penjadwalan & Survei]
        |
[6. Sidang Komite Bertingkat (Staff -> Kasi -> Kabag -> Dirbis -> Direksi)]
        |
        +---> [Revisi Berkas] ---> (Kembali ke Analis)
        |
        +---> [Ditolak / Batal] ---> [Selesai]
        |
        v [Disetujui]
[7. Notifikasi SP2K] ---> [8. Pembuatan & Otorisasi SPK] ---> [9. Pencatatan Realisasi] ---> [10. Selesai]
```

1. **Pendaftaran Nasabah & Pengajuan (`NasabahController::store`)**:
   - Petugas menginput NIK dan tanggal lahir. Jika ditemukan, profil nasabah di-reuse; jika tidak, dibuat nasabah baru.
   - Menginisialisasi `data_pengajuan` dengan `status = 'Lengkapi Data'` dan `tracking = 'Verifikasi Data'`.
2. **Pelengkapan Data & Agunan (`PengajuanController`, `AgunanController`, dll.)**:
   - Mengisi data pendamping/penjamin, spesifikasi agunan, dan surveyor.
   - Setiap update bagian menetapkan `is_entry = '1'` dan `otorisasi = 'N'`.
3. **Konfirmasi & Otorisasi Pengajuan (`KonfirmasiController::konfirmasi`, `validasiotor`)**:
   - Petugas entri mengonfirmasi kelengkapan $\rightarrow$ `status = 'Minta Otorisasi'`.
   - Pejabat otorisasi mengesahkan tiap bagian $\rightarrow$ `otorisasi = 'A'`.
   - Setelah lengkap, `status = 'Sudah Otorisasi'`, dan tracking berpindah ke **`Penjadwalan`**.
4. **Penjadwalan & Survei (`PenjadwalanController`, `AnalisaController`)**:
   - **Non-KTA**: Kasi Analis menjadwalkan tanggal survei dan menugaskan surveyor $\rightarrow$ tracking **`Proses Survei`**.
   - **KTA**: Melewati survei fisik, langsung bertransisi ke tracking **`Proses Analisa`**.
   - *Jadwal Ulang*: Jika survei tertunda, surveyor mengajukan jadwal ulang via `simpanjadul()`, mengembalikan tracking ke `Penjadwalan`.
5. **Analisa Kredit Terpadu (`Analisa*Controller`, `Midle`)**:
   - Analis menyusun: Analisa Usaha (Perdagangan, Pertanian, Jasa, Lainnya), Analisa Keuangan Rumah Tangga, Taksasi Agunan, Analisa Kualitatif 5C, Memorandum (Kebutuhan Dana, Sandi BI, Usulan Plafon/Tenor/Bunga), dan Biaya Administrasi.
   - Konfirmasi analisa (`ubah_analisa`) menetapkan `status = 'Sudah Otorisasi'` dan `tracking = 'Persetujuan Komite'`.
6. **Sidang Komite Kredit Bertingkat (`KomiteController::simpan`)**:
   - Wewenang memutus ditentukan berdasarkan kombinasi **Role**, **Plafon**, **Produk**, **Kategori**, dan **Kondisi Khusus**:
     - `Staff Analis`: Hanya berhak mengusulkan (`Naik Kasi`).
     - `Kasi Analis`: Memutus $\le \text{Rp } 35.000.000$ atau eskalasi `Naik Komite I`.
     - `Kabag Analis`: Memutus $\le \text{Rp } 100.000.000$ atau eskalasi `Naik Komite II`.
     - `Direktur Bisnis`: Memutus $\le \text{Rp } 300.000.000$ atau eskalasi `Naik Komite III`.
     - `Direksi`: Memutus $> \text{Rp } 300.000.000$, atau semua pengajuan `RELOAN`, `KUP`, `KKO`, dan KBT `PERLELEAN`.
7. **Penerbitan Notifikasi Disetujui (`DataCetakController`, `NotifikasiController`)**:
   - Pengajuan yang disetujui diterbitkan Surat Pemberitahuan Persetujuan Kredit (SP2K).
8. **Pembuatan & Otorisasi SPK / Perjanjian Kredit (`DataCetakController::simpan_spk`)**:
   - Sistem mengambil nomor counter otomatis produk dan mengaitkan CIF core banking.
   - Status tracking berubah menjadi **`Realisasi`** dan milestone `akad_kredit` tercatat. Pejabat mengotorisasi SPK (`otorisasi = 'A'`).
9. **Pencatatan Bukti Realisasi (`DataCetakController::simpan_realisasi`)**:
   - Petugas mengunggah foto debitur, foto pendamping, dan foto standing penyerahan dana.
   - Timestamp `pencairan_dana` tercatat di `data_tracking`.
10. **Konfirmasi Selesai**:
    - Petugas menuntaskan berkas, tracking menjadi **`Selesai`**, dan milestone `selesai` dicatat.

### 3.2 Subsistem Khusus
- **KPMI Amaterasu (Kredit Pekerja Migran)**: Dikelola di `AmaterasuController.php`. Tidak memerlukan agunan fisik konvensional, melainkan mengandalkan penilaian 7 Syarat Wajib (*Critical Gates*), rasio DSR keluarga, stress test keuangan, dan kelayakan LPK.
- **RSC (Rescheduling Kredit Bermasalah)**: Subsistem khusus 24 tabel untuk debitur bermasalah (internal maupun eksternal). Mengkaji ulang arus kas baru debitur untuk restrukturisasi tenor dan angsuran.

### 3.3 Mekanisme Pengembalian Berkas (Revision Loop)
Komite kredit dapat mengembalikan berkas pengajuan yang belum lengkap melalui `pengembalian_berkas` (`status_pengembalian = 'YA'`). Analis memperbaiki analisa dan mengonfirmasi penyelesaian (`status_pengembalian = 'DONE'`). Status tracking tetap berada pada posisi komite tanpa harus mengulang siklus dari awal.

### 3.4 Matriks Kamus Status dan Kontrol Proses

| Nilai `data_pengajuan.status` | Makna Bisnis |
|---|---|
| `Lengkapi Data` | Pendaftaran awal, pengisian formulir belum lengkap |
| `Minta Otorisasi` | Entri data selesai, menunggu persetujuan pejabat verifikator |
| `Sudah Otorisasi` | Data administratif telah disahkan pejabat; siap disurvei/dianalisa/dikomitekan |
| `Disetujui` | Keputusan akhir komite kredit menyatakan permohonan diterima |
| `Ditolak` | Keputusan akhir komite kredit menolak permohonan |
| `Dibatalkan` / `Batal` | Permohonan dibatalkan atas permintaan pemohon atau kebijakan operasional |

| Nilai `data_pengajuan.tracking` | Posisi Antrean Kerja |
|---|---|
| `Verifikasi Data` | CS / Petugas Entri / Pejabat Otorisasi Dokumen |
| `Penjadwalan` | Kasi Analis (Penetapan tanggal & surveyor) |
| `Proses Survei` | Surveyor Lapangan |
| `Proses Analisa` | Staff Analis Kredit |
| `Persetujuan Komite` | Meja Komite Tingkat 1 (Staff Analis) |
| `Naik Kasi` | Meja Komite Tingkat 2 (Kasi Analis) |
| `Naik Komite I` | Meja Komite Tingkat 3 (Kabag Analis) |
| `Naik Komite II` | Meja Komite Tingkat 4 (Direktur Bisnis) |
| `Naik Komite III` | Meja Komite Tingkat 5 (Direksi) |
| `Realisasi` | Petugas Realisasi & Pembuatan Perjanjian Kredit (SPK) |
| `Selesai` | Seluruh rangkaian proses kredit tuntas |

---

# 4. ANALISA SELURUH PERHITUNGAN MATEMATIS & FINANSIAL

### 4.1 Perhitungan Angsuran & Kapasitas Bayar (Repayment Capacity / RC)
Formula RC mengukur persentase beban angsuran kredit terhadap sisa pendapatan bersih bulanan debitur (*Keuangan Perbulan*).

#### A. Metode Flat (Biasa)
$$\text{Bunga Bulanan} = \frac{\text{Plafon} \times \left(\frac{\text{Suku Bunga}}{100}\right)}{12}$$
$$\text{Pokok Bulanan} = \frac{\text{Plafon}}{\text{Jangka Waktu}}$$
$$\text{Total Angsuran} = \lceil\text{Bunga Bulanan}\rceil + \text{Pokok Bulanan}$$
$$\text{RC (\%)} = \left(\frac{\text{Total Angsuran}}{\text{Keuangan Perbulan}}\right) \times 100\%$$

#### B. Metode Flat dengan Grace Period (Tenggang Waktu Pokok)
$$\text{Pokok Bulanan} = \frac{\text{Plafon}}{\text{Jangka Waktu} - \text{Grace Period}}$$
$$\text{Total Angsuran} = \text{Bunga Bulanan} + \text{Pokok Bulanan}$$
$$\text{RC (\%)} = \left(\frac{\text{Total Angsuran}}{\text{Keuangan Perbulan}}\right) \times 100\%$$

#### C. Metode Efektif Anuitas
$$r = \frac{\text{Suku Bunga}}{100 \times 12}$$
$$\text{Angsuran Anuitas} = \text{Plafon} \times \frac{r}{1 - (1 + r)^{-\text{Jangka Waktu}}}$$
$$\text{RC (\%)} = \left(\frac{\text{Angsuran Anuitas}}{\text{Keuangan Perbulan}}\right) \times 100\%$$

#### D. Metode Efektif Musiman (Kredit Pertanian)
$$\text{Bunga Harian} = \frac{\text{Plafon} \times \left(\frac{\text{Suku Bunga}}{100}\right) \times 30}{365}$$
$$\text{RC Bulanan (\%)} = \left(\frac{\text{Bunga Harian}}{\text{Keuangan Perbulan}}\right) \times 100\%$$

#### E. Produk Khusus KBT (Kredit Berjangka)
- **Kondisi Khusus `PERLELEAN`**: Diperlakukan sebagai angsuran Flat bulanan normal.
- **Kondisi Khusus `PERPADIAN`**: Angsuran bulanan hanya berupa pembayaran bunga:
  $$\text{Angsuran} = \lceil\text{Bunga Bulanan}\rceil, \quad \text{RC (\%)} = \left(\frac{\text{Bunga Bulanan}}{\text{Keuangan Perbulan}}\right) \times 100\%$$

---

### 4.2 Perhitungan Batas Maksimal Kredit (Max Plafond)

1. **Max Plafon Metode Flat**:
   $$\text{Max Plafond} = \frac{\text{Keuangan Perbulan} \times \text{Jangka Waktu}}{1 + \left(\text{Jangka Waktu} \times \frac{\text{Suku Bunga} / 100}{12}\right)}$$
2. **Max Plafon Efektif Anuitas**:
   $$\text{Max Plafond} = \text{Keuangan Perbulan} \times \frac{1 - (1 + r)^{-\text{Jangka Waktu}}}{r}$$
3. **Max Plafon Efektif Musiman**:
   $$\text{Saving Musiman} = 70\% \times \text{Laba Bersih Pertanian}$$
   $$\text{Max Plafond} = \text{Saving Musiman} \times \left(\frac{\text{Jangka Waktu}}{6}\right)$$
4. **Max Plafon KBT PERPADIAN (Berdasarkan Luas Garapan)**:
   $$\text{Total Luas } (\text{m}^2) = \text{Luas Sendiri} + \text{Luas Sewa} + \text{Luas Gadai}$$
   $$\text{Max Plafond} = \left(\frac{\text{Total Luas}}{10.000}\right) \times \text{Rp } 15.000.000$$
   *(Standar pembiayaan BPR adalah Rp 15 Juta per hektar lahan)*.
5. **Max Plafon KPMI (Amaterasu)**:
   $$\text{Kemampuan Angsuran} = \text{Penghasilan} - \text{Biaya Hidup} - \text{Angsuran Berjalan}$$
   $$\text{Max Plafond} = \text{Kemampuan Angsuran} \times \frac{1 - (1 + r)^{-\text{Tenor}}}{r}$$

---

### 4.3 Perhitungan Agunan & Nilai Taksasi (Collateral Coverage Ratio)
$$\text{Total Nilai Taksasi} = \sum_{i=1}^{k} \text{nilai\_taksasi}_i$$
$$\text{Coverage Taksasi Agunan (\%)} = \left(\frac{\text{Plafon}}{\text{Total Nilai Taksasi}}\right) \times 100\%$$

---

### 4.4 Perhitungan Biaya Administrasi, Provisi & Skema Pengikatan
- $\text{Biaya Provisi} = \frac{\text{Plafon} \times \text{b\_provisi}}{100}$
- $\text{Biaya Administrasi} = \frac{\text{Plafon} \times \text{b\_admin}}{100}$
- **Skema Pengikatan Agunan (`Midle::perhitungan_apht_fiducia`)**:
  - `Pengikatan 1` (Bawah Tangan): Biaya APHT = 0, Fiducia = 0.
  - `Pengikatan 2` (Fiducia Notaris): Nilai acuan $1.5\% \times \text{Plafon}$.
  - `Pengikatan 3` (APHT Notaris): Nilai acuan $1.5\% \times \text{Plafon}$.
  - `Pengikatan 4` (Kombinasi SKMHT / Sub-APHT): Nilai acuan $0.75\% \times \text{Plafon}$.

---

### 4.5 Perhitungan Analisa Sektor Usaha & Arus Kas Rumah Tangga

#### A. Usaha Perdagangan (`keuangan_perdagangan.js`)
- Persentase margin keuntungan rata-rata: $\bar{p}\%$.
- $\text{Pendapatan Harian} = \text{Belanja Harian} \times (1 + \bar{p}/100)$
- $\text{Pokok Penjualan Harian} = \text{Belanja Harian}$
- $\text{Laba Harian} = \text{Pendapatan Harian} - \text{Pokok Penjualan}$
- $\text{Laba Bulanan} = \text{Laba Harian} \times 30$
- $\text{Biaya Operasional Bulanan} = (\text{Transportasi} + \text{Bongkar Muat} + \text{Gaji Pegawai} + \text{Gatel} + \text{Retribusi} + \text{Sewa Tempat}) \times 30$
- $\text{Laba Bersih Perdagangan} = \text{Laba Bulanan} - \text{Biaya Operasional} + \text{Proyeksi Penambahan}$

#### B. Usaha Pertanian (`pertanian.js`)
- $\text{Pendapatan Panen} = \text{Hasil Panen} \times \text{Harga Pasar}$
- $\text{Biaya Tani} = \text{Pengolahan} + \text{Bibit} + \text{Pupuk} + \text{Pestisida} + \text{Tenaga Kerja} + \text{Pengairan} + \text{Sewa Panen} + \text{Bagi Hasil Penggarap} + \text{Pajak} + \text{Iuran Desa}$
- $\text{Total Biaya Musim} = \text{Biaya Tani} + \text{Pinjaman Luar} + \text{Amortisasi}$
- $\text{Laba Bersih Panen} = \text{Pendapatan Panen} + \text{Penambahan} - \text{Total Biaya Musim}$
- $\text{Plafond Permusim} = 70\% \times \text{Laba Bersih Panen}$
- $\text{Cadangan Pokok BPR} = \frac{\text{Plafon}}{\text{Jangka Waktu} / \text{Waktu Panen}}$
- $\text{Laba Bersih Bulanan Disetarakan} = \frac{\text{Plafond Permusim} - \text{Cadangan Pokok BPR}}{\text{Waktu Panen (Bulan)}}$

#### C. Arus Kas Bersih Rumah Tangga (`KeuanganController.php`)
$$\text{Total Pendapatan Usaha} = \text{Laba Perdagangan} + \text{Laba Pertanian} + \text{Laba Jasa} + \text{Laba Lain}$$
$$\text{Total Beban Rumah Tangga} = \sum_{i=1}^{7} \text{Biaya Hidup Keluarga}_i + \sum_{j=1}^{3} \text{Kewajiban Hutang Lain}_j$$
$$\mathbf{\text{Keuangan Perbulan (Disposable Income)}} = \text{Total Pendapatan Usaha} - \text{Total Beban Rumah Tangga}$$

---

### 4.6 Perhitungan Skoring Kualitatif 5C
- **Character** (7 indikator @ 1–3, rentang 7–21):
  - $0 - 7 \rightarrow$ "Kurang Baik", $8 - 14 \rightarrow$ "Cukup Baik", $15 - 21 \rightarrow$ "Baik".
- **Capacity** (8 indikator @ 1–3, rentang 8–27):
  - $0 - 8 \rightarrow$ "Kurang Baik", $9 - 16 \rightarrow$ "Cukup Baik", $17 - 27 \rightarrow$ "Baik".
- **Capital** (1 indikator): $1 \rightarrow$ "Kurang Baik", $2 \rightarrow$ "Cukup Baik", $3 \rightarrow$ "Baik".
- **Collateral** (9 indikator @ 1–3, rentang 9–27):
  - $0 - 9 \rightarrow$ "Kurang Baik", $10 - 18 \rightarrow$ "Cukup Baik", $19 - 27 \rightarrow$ "Baik".
- **Condition of Economy** (3 indikator @ 1–4, rentang 3–12):
  - $0 - 4 \rightarrow$ "Kurang Baik", $5 - 8 \rightarrow$ "Cukup Baik", $9 - 12 \rightarrow$ "Baik".

---

### 4.7 Perhitungan Skoring Kuantitatif KPMI (LPK Amaterasu)

#### 1. Rasio DSR (Debt Service Ratio)
$$\text{DSR} = \frac{\text{Angsuran Berjalan} + \text{Angsuran KPMI Ini}}{\text{Penghasilan Bersih Keluarga}}$$
- $\le 35\% \rightarrow$ Nilai 5
- $> 35\% \text{ s/d } 40\% \rightarrow$ Nilai 4
- $> 40\% \text{ s/d } 45\% \rightarrow$ Nilai 3
- $> 45\% \text{ s/d } 50\% \rightarrow$ Nilai 2
- $> 50\% \rightarrow$ Nilai 1

#### 2. Stress Test Keuangan Keluarga
Simulasi penurunan penghasilan 30% dan kenaikan biaya hidup 10%:
$$\text{Penghasilan Stress} = \text{Penghasilan} \times 70\%$$
$$\text{Sisa Kas Stress} = \text{Penghasilan Stress} - (\text{Biaya Hidup} \times 110\%) - \text{Seluruh Angsuran}$$
- Jika $\text{Sisa Kas Stress} \le 0 \rightarrow$ Nilai 1
- Jika $\text{Rasio} = \frac{\text{Sisa Kas Stress}}{\text{Penghasilan Stress}} \ge 20\% \rightarrow$ Nilai 5
- Jika $10\% \le \text{Rasio} < 20\% \rightarrow$ Nilai 4
- Jika $0\% < \text{Rasio} < 10\% \rightarrow$ Nilai 3

#### 3. 7 Critical Gates (Syarat Wajib Minimal)
Terdapat 7 syarat mutlak yang masing-masing harus bernilai $\ge 3$:
1. Pihak pembayar primer sudah ditetapkan (Ya = 5, Tidak = 0)
2. Bukti penghasilan sudah diverifikasi (Ya = 5, Tidak = 0)
3. Pengeluaran dan seluruh utang sudah diverifikasi (Ya = 5, Tidak = 0)
4. Debitur Bersama bersedia tanggung renteng (Ya = 5, Tidak = 0)
5. Pemahaman program dan dana talang (Ya = 5, Tidak = 0)
6. Nilai DSR minimal 3 ($\text{DSR} \le 45\%$)
7. Nilai Stress Test minimal 3 ($\text{Sisa Kas Stress} > 0$)

#### 4. Total Skor & Matriks Rekomendasi
$$\text{Skor Kriteria}_i = \frac{\text{Bobot}_i \times \text{Nilai}_i}{5}, \quad \text{Total Skor} = \sum \text{Skor Kriteria}_i \quad (\text{Maksimal } 100)$$
- **Jika ada $\ge 1$ Critical Gate gagal ($\text{Nilai} < 3$)**: Hasil otomatis **TUNDA**.
- **Jika seluruh 7 Gate terpenuhi**:
  - $\text{Total Skor} \ge 80.0 \rightarrow$ **LAYAK DIREKOMENDASIKAN**
  - $70.0 \le \text{Total Skor} < 80.0 \rightarrow$ **DIPERTIMBANGKAN KOMITE**
  - $\text{Total Skor} < 70.0 \rightarrow$ **TIDAK DIREKOMENDASIKAN**

---

# 5. ANALISA MENDALAM STRUKTUR DATABASE (MYSQL SCHEMA REVIEW)

### 5.1 Karakteristik Fisik & Lingkungan Database
- **Engine**: MySQL 9.6.0 InnoDB.
- **Tabel Fisik**: 107 Tabel.
- **Database Views**: 26 Views.
- **Karakteristik Unik**: Zero Triggers, Zero Stored Procedures, Zero Events.

### 5.2 Dekomposisi 7 Klaster Tabel Database

```
+----------------------------------------------------------------------------------------------------+
| KLASTER 1: INTI KREDIT (14 Tabel)                                                                   |
| data_pengajuan, data_nasabah, data_pendamping, data_jaminan, data_survei, data_jadwal_survei,      |
| data_tracking, data_berkas, data_usulan, data_notifikasi, data_spk, data_realisasi,                |
| data_penolakan, pengembalian_berkas                                                                |
+----------------------------------------------------------------------------------------------------+
| KLASTER 2: ANALISA TRADISIONAL 5C & USAHA (25 Tabel)                                                |
| a5c_character, a5c_capacity, a5c_collateral, a5c_condition, au_perdagangan, bu_perdagangan,        |
| du_perdagangan, au_pertanian, bu_pertanian, du_pertanian, au_jasa, au_lainnya, bu_lainnya,           |
| du_lainnya, bu_bahan_baku_lainnya, au_keuangan, bu_keuangan, data_kepemilikan, au_kualitatif,     |
| a_swot, a_tambahan, a_kebutuhan_dana, a_memorandum, a_administrasi, a_komite, a_dokumen             |
+----------------------------------------------------------------------------------------------------+
| KLASTER 3: KHUSUS KPMI AMATERASU (3 Tabel Baru)                                                    |
| data_analisas_kpmi_amaterasu, data_analisas_kpmi_detail_amaterasu, data_analisas_kpmi_dokumen       |
+----------------------------------------------------------------------------------------------------+
| KLASTER 4: RESCHEDULING KREDIT / RSC (24 Tabel)                                                    |
| rsc_data_pengajuan, rsc_data_survei, rsc_agunan, rsc_data_jaminan, rsc_biaya,                       |
| rsc_analisa_keuangan, rsc_au_*, rsc_bu_*, rsc_du_*, rsc_data_usulan, rsc_spk, rsc_data_spk,        |
| rsc_notifikasi, rsc_penolakan, rsc_kondisi_usaha, dll                                              |
+----------------------------------------------------------------------------------------------------+
| KLASTER 5: REGULASI SANDI BI / SLIK / OJK (9 Tabel)                                                |
| bi_sifat, bi_penggunaan_debitur, bi_golongan_penjamin, bi_sumber_dana_pelunasan, bi_jenis_usaha,    |
| bi_sektor_ekonomi, bi_sektor_ekonomi_slik, bi_golongan_debitur, bi_golongan_debitur_slik           |
+----------------------------------------------------------------------------------------------------+
| KLASTER 6: MASTER DATA & WILAYAH (15 Tabel)                                                        |
| data_produk, data_kantor, data_resort, data_jenis_agunan, data_jenis_dokumen, data_dati,            |
| data_pekerjaan, data_pendidikan, data_metode_rps, data_alasan_penolakan, data_dokumen_ceklis,      |
| data_penanggungjawab, data_tabungan, data_prosfek, sites                                           |
+----------------------------------------------------------------------------------------------------+
| KLASTER 7: AUTH, LOG & SISTEM LARAVEL (17 Tabel)                                                   |
| users, roles, permissions, model_has_roles, model_has_permissions, role_has_permissions,           |
| sessions, password_resets, password_reset_tokens, failed_jobs, migrations, personal_access_tokens,  |
| log_persetujuan, log_kemampuan_keuangan, log_taksasi_jaminan                                       |
+----------------------------------------------------------------------------------------------------+
```

### 5.3 Analisa Integritas Relasional & "Constraint-less Architecture"
Di seluruh 107 tabel, **hanya ada 5 Foreign Key fisik**:
1. `model_has_permissions.permission_id` $\rightarrow$ `permissions.id`
2. `model_has_roles.role_id` $\rightarrow$ `roles.id`
3. `role_has_permissions.permission_id` $\rightarrow$ `permissions.id`
4. `role_has_permissions.role_id` $\rightarrow$ `roles.id`
5. `data_analisas_kpmi_detail_amaterasu.analisa_id` $\rightarrow$ `data_analisas_kpmi_amaterasu.id`

Pada 102 tabel lainnya, relasi parent-child dijaga murni oleh aplikasi Laravel via string matching (`kode_pengajuan` VARCHAR(8), `nasabah_kode` VARCHAR(10), `code_user` CHAR(3)). Tidak adanya foreign key fisik membuka peluang terjadinya *orphaned records* jika ada proses delete atau rollback yang tidak bersih.

### 5.4 Analisa Bottleneck Performa (Unindexed Foreign Keys)
Terdapat kolom-kolom join relasional krusial yang **tidak memiliki indeks**, memaksa MySQL melakukan *Full Table Scan*:

| Tabel | Kolom Join | Volume Baris (Auto-Increment) | Kondisi Indeks Fisik | Dampak |
|---|---|---|---|---|
| `data_jaminan` | `pengajuan_kode` | $> 12.200$ | **TIDAK ADA INDEKS** | Scan penuh setiap hitung taksasi |
| `data_pengajuan` | `nasabah_kode` | $> 22.300$ | **TIDAK ADA INDEKS** | Scan penuh saat cari riwayat nasabah |
| `bu_keuangan` | `keuangan_kode` | $> 159.200$ | **TIDAK ADA INDEKS** | Scan hampir 160 ribu baris per load form keuangan |
| `au_perdagangan` | `pengajuan_kode` | $> 6.700$ | **TIDAK ADA INDEKS** | Scan penuh saat buka analisa perdagangan |
| `du_perdagangan` | `usaha_kode` | $> 6.700$ | **TIDAK ADA INDEKS** | Scan penuh saat ambil daftar barang |
| `data_notifikasi` | `pengajuan_kode` | $> 14.000$ | **TIDAK ADA INDEKS** | Scan penuh saat periksa status notifikasi |
| `data_usulan` | `pengajuan_kode` | $> 15.000$ | **TIDAK ADA INDEKS** | Scan penuh saat sidang komite |

### 5.5 Analisa Tipe Data & Komputasi Finansial
- **Plafon & Nilai Agunan Memakai `VARCHAR(255)`**: `data_pengajuan.plafon`, `temp_plafon`, `data_jaminan.nilai_taksasi`, `nilai_pasar`, dan `njop` bertipe string, memaksa controller melakukan sanitasi regex berulang-ulang.
- **Batas Nominal Signed `INT` ($2.147.483.647$)**: Tabel `a_administrasi`, `bu_keuangan`, dan `du_perdagangan` menggunakan signed `INT`. Plafon pinjaman atau agunan yang melebihi Rp 2,14 Milyar berisiko mengalami *integer overflow*.
- **Desain Modern pada Tabel KPMI**: Tabel `data_analisas_kpmi_amaterasu` sudah memakai tipe data presisi tinggi: `BIGINT UNSIGNED` untuk nominal uang, `DECIMAL(5,1)` untuk skor Lendana, `DECIMAL(8,4)` untuk DSR, dan `DECIMAL(5,2)` untuk skor total.

### 5.6 Analisa 26 Views & Ketergantungan Legacy CBS
Seluruh 26 view di database memakai `SQL SECURITY DEFINER`:
- **Filter Agunan**: `da_kendaraan`, `da_tanah`, `da_lainnya`, `ja_kendaraan`, `ja_tanah`, `ja_lainnya`.
- **Pipeline Dropping CBS Lama**: `data_droping`, `send_cif`, `send_jaminan`, `send_kredit`, `v_agunan`. Dahulu digunakan oleh Core Banking lama untuk menarik data kredit siap cair. Filter `on_current = 0/1` di view ini adalah filter residual legacy.
- **Perjanjian & Realisasi**: `view_spk`, `view_realisasi`, `view_penggunaan`, `view_jaminan`.
- **Normalisasi Wilayah & User**: `v_dati`, `view_dati`, `v_kabupaten`, `v_kecamatan`, `v_kelurahan`, `v_users`, `v_tabungan`, `view_tabungan`, `v_resort`, `v_validasi_pengajuan`, `total_bahan_baku`.

---

# 6. TEMUAN KESENJANGAN (GAPS), BUG STRUKTURAL & KERENTANAN

### 6.1 GAP-01: Kolom `data_realisasi.status` Tidak Ada di DDL
- Pada [DataCetakController.php](file:///c:/Users/BPR/Herd/sipebri-amaterasu/app/Http/Controllers/DataCetakController.php) baris 218 (`konfirmasi_realisasi`):
  `DB::table('data_realisasi')->where('pengajuan_kode', $kode)->update(['status' => 'A']);`
- **Fakta DDL**: Tabel `data_realisasi` **tidak memiliki kolom `status`**. Query update ini akan langsung crash dengan error `Unknown column 'status'`.

### 6.2 GAP-02: Benturan Unique Key NIK Nasabah (`no_identitas`)
- Di `NasabahController::store`, controller mencari nasabah berdasarkan kombinasi NIK dan Tanggal Lahir (`WHERE no_identitas = ? AND tanggal_lahir = ?`). Jika tanggal lahir beda, sistem mencoba INSERT nasabah baru.
- **Fakta DDL**: Tabel `data_nasabah` memiliki `UNIQUE INDEX data_nasabah_no_identitas_unique (no_identitas)`.
- **Dampak**: Jika seorang nasabah didaftarkan ulang dengan kesalahan ketik tanggal lahir, sistem akan mencoba INSERT dan langsung gagal akibat duplicate entry NIK.

### 6.3 GAP-03: Truncation Risk saat Pembatalan SPK (`VARCHAR(8)`)
- Pada controller pembatalan SPK: `$spk->pengajuan_kode = $spk->pengajuan_kode . 'XX';`
- **Fakta DDL**: Kolom `data_spk.pengajuan_kode` bertipe `VARCHAR(8)`. Menambahkan `'XX'` membuat panjang string menjadi 10 karakter. Pada MySQL mode strict, operasi ini akan ditolak (`Data too long for column`).

### 6.4 GAP-04: Default Sentinel `users.code_user` Collision
- Di tabel `users`: `code_user char(3) NOT NULL DEFAULT '-'` dengan `UNIQUE INDEX unique_code_user (code_user)`.
- **Dampak**: Hanya boleh ada maksimal 1 user dengan nilai default `'-'`. Pembuatan user kedua tanpa kode user akan crash.

### 6.5 GAP-05: Typo Variable pada Biaya Provisi (`$request->privisi`)
- Di `AdministrasiController.php` baris 154:
  `'provisi' => (int)str_replace(["Rp", " ", "."], "", $request->privisi),`
- Terdapat typo `$request->privisi` (seharusnya `$request->provisi`), yang berpotensi menyimpan nilai provisi 0 saat form update disubmit.

### 6.6 GAP-06: Asumsi Tanggal Dinamis `CURDATE()` pada View SPK
- Pada view `send_kredit` dan `view_spk`:
  `date_format((coalesce(spk.updated_at, curdate()) + interval dp.jangka_waktu month), '%Y%m%d') AS tgl_akhir`
- Tanggal jatuh tempo pinjaman dihitung dinamis dari `spk.updated_at` atau `CURDATE()`, sehingga tanggal jatuh tempo pada view ini dapat bergeser jika record SPK ter-update di masa depan.

### 6.7 GAP-07: Resiko Konkurensi Google Sheets API
- Pada `PerhitunganController`, simulasi asuransi Pacific dan Bumida menulis input parameter ke range cell statis di Google Sheets (`Asuransi Jiwa Kematian!E9`, dll) lalu membaca kembali hasilnya. Jika dua petugas melakukan simulasi asuransi secara bersamaan, cell spreadsheet akan saling menimpa (*race condition*).

---

# 7. REKOMENDASI ROADMAP MODERNISASI (TO-BE BLUEPRINT)

```
+-------------------------------------------------------------------------------+
| PHASE 1: IMMEDIATE FIXES & STABILITY (Minggu 1 - 2)                          |
| 1. Tambahkan kolom `status enum('N','A') DEFAULT 'N'` pada `data_realisasi`.  |
| 2. Perlebar `data_spk.pengajuan_kode` menjadi `VARCHAR(12)`.                 |
| 3. Perbaiki typo `$request->privisi` di AdministrasiController.              |
| 4. Buat INDEX darurat pada:                                                  |
|    - data_jaminan(pengajuan_kode)                                             |
|    - data_pengajuan(nasabah_kode)                                             |
|    - bu_keuangan(keuangan_kode)                                               |
|    - au_perdagangan(pengajuan_kode), du_perdagangan(usaha_kode)               |
+---------------------------------------+---------------------------------------+
                                        |
                                        v
+-------------------------------------------------------------------------------+
| PHASE 2: REFACTORING ARSITEKTUR KODE (Minggu 3 - 6)                          |
| 1. Pindahkan logika dari `Midle.php` ke Domain Action & Service Classes:      |
|    - RepaymentCapacityService (Semua kalkulasi RC)                           |
|    - MaxPlafondService (Semua kalkulasi plafon maksimal)                      |
|    - KomiteWorkflowService (Aturan eskalasi komite kredit)                   |
| 2. Konsolidasikan duplikasi kalkulasi antara JavaScript dan Backend PHP.      |
| 3. Standarisasi logging transaksi dan handling exception.                     |
+---------------------------------------+---------------------------------------+
                                        |
                                        v
+-------------------------------------------------------------------------------+
| PHASE 3: MODERNISASI SKEMA DATABASE (Minggu 7 - 10)                           |
| 1. Migrasi bertahap tipe data nominal ke `DECIMAL(18,2)` atau `BIGINT`.       |
| 2. Terapkan Foreign Key fisik secara bertahap dengan relasi cascade teruji.   |
| 3. Bersihkan kolom dan view residual CBS lama (`on_current`).                 |
| 4. Buat tabel audit trail append-only (`credit_application_logs`).           |
+---------------------------------------+---------------------------------------+
                                        |
                                        v
+-------------------------------------------------------------------------------+
| PHASE 4: INTEGRASI CBS BARU & OTOMASI TESTING (Minggu 11+)                   |
| 1. Bangun integrasi REST API modern / Webhook ke Core Banking System (CBS)    |
|    baru untuk dropping kredit otomatis saat status Realisasi disetujui.       |
| 2. Implementasi Unit Test & Feature Test komprehensif untuk seluruh formula   |
|    finansial (Pest / PHPUnit).                                                |
+-------------------------------------------------------------------------------+
```

---
*Dokumen ini disusun sebagai panduan komprehensif arsitektur, proses bisnis, formula matematis, dan struktur database sistem SIPEBRI.*
