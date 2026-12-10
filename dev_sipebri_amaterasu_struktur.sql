/*
 Navicat Premium Dump SQL

 Source Server         : Local
 Source Server Type    : MySQL
 Source Server Version : 90600 (9.6.0)
 Source Host           : localhost:3306
 Source Schema         : dev_sipebri_amaterasu

 Target Server Type    : MySQL
 Target Server Version : 90600 (9.6.0)
 File Encoding         : 65001

 Date: 10/11/2026 07:58:23
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for a5c_capacity
-- ----------------------------
DROP TABLE IF EXISTS `a5c_capacity`;
CREATE TABLE `a5c_capacity`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_analisa` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kontinuitas` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengalaman_usaha` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pertumbuhan_usaha` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `laporan_keuangan` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `catatan_kredit` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kondisi_slik` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `aset_diluar_usaha` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `aset_terkait_usaha` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `capital_sumber_modal` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `capital_evaluasi_capital` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `rc` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `evaluasi_capacity` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `a5c_capacity_kode_analisa_unique`(`kode_analisa` ASC) USING BTREE,
  UNIQUE INDEX `a5c_capacity_pengajuan_kode_unique`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16034 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for a5c_character
-- ----------------------------
DROP TABLE IF EXISTS `a5c_character`;
CREATE TABLE `a5c_character`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_analisa` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `gaya_hidup` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengendalian_emosi` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `perbuatan_tercela` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `harmonis` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `konsisten` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kepatuhan` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `hubungan_sosial` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nilai_karakter` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `a5c_character_kode_analisa_unique`(`kode_analisa` ASC) USING BTREE,
  UNIQUE INDEX `a5c_character_pengajuan_kode_unique`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15907 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for a5c_collateral
-- ----------------------------
DROP TABLE IF EXISTS `a5c_collateral`;
CREATE TABLE `a5c_collateral`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_analisa` char(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengajuan_kode` char(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `agunan_utama` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `agunan_tambahan` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `legalitas_agunan` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `legalitas_agunan_tambahan` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `mudah_diuangkan` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `stabilitas_harga` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `lokasi_shm` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kondisi_kendaraan` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `aspek_hukum` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `taksasi_agunan` char(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `evaluasi_collateral` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `input_user` char(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `a5c_collateral_kode_analisa_unique`(`kode_analisa` ASC) USING BTREE,
  UNIQUE INDEX `a5c_collateral_pengajuan_kode_unique`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15955 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for a5c_condition
-- ----------------------------
DROP TABLE IF EXISTS `a5c_condition`;
CREATE TABLE `a5c_condition`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_analisa` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `persaingan_usaha` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kondisi_alam` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `regulasi_pemerintah` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `evaluasi_condition` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `a5c_condition_kode_analisa_unique`(`kode_analisa` ASC) USING BTREE,
  UNIQUE INDEX `a5c_condition_pengajuan_kode_unique`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15910 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for a_administrasi
-- ----------------------------
DROP TABLE IF EXISTS `a_administrasi`;
CREATE TABLE `a_administrasi`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_analisa` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `provisi` int NULL DEFAULT NULL,
  `administrasi` int NULL DEFAULT NULL,
  `materai` int NULL DEFAULT NULL,
  `asuransi_jiwa_menurun1` int NULL DEFAULT NULL,
  `asuransi_jiwa_menurun2` int NULL DEFAULT NULL,
  `asuransi_jiwa_menurun3` int NULL DEFAULT NULL,
  `asuransi_jiwa_tetap1` int NULL DEFAULT NULL,
  `asuransi_jiwa_tetap2` int NULL DEFAULT NULL,
  `asuransi_jiwa` int NULL DEFAULT NULL,
  `asuransi_kendaraan_motor` int NULL DEFAULT NULL,
  `transaksi_kredit` int NULL DEFAULT NULL,
  `proses_shm` int NULL DEFAULT NULL,
  `polis_materai` int NULL DEFAULT NULL,
  `pajak_stnk` int NULL DEFAULT NULL,
  `rate_apht` int NULL DEFAULT NULL,
  `proses_apht` int NULL DEFAULT NULL,
  `lainnya` int NULL DEFAULT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `a_administrasi_kode_analisa_unique`(`kode_analisa` ASC) USING BTREE,
  UNIQUE INDEX `a_administrasi_pengajuan_kode_unique`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15865 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for a_dokumen
-- ----------------------------
DROP TABLE IF EXISTS `a_dokumen`;
CREATE TABLE `a_dokumen`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `dokumen_id` int NOT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `a_dokumen_pengajuan_kode_unique`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for a_kebutuhan_dana
-- ----------------------------
DROP TABLE IF EXISTS `a_kebutuhan_dana`;
CREATE TABLE `a_kebutuhan_dana`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_analisa` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `modal_kerja` bigint NULL DEFAULT NULL,
  `investasi` bigint NULL DEFAULT NULL,
  `konsumtif` bigint NULL DEFAULT NULL,
  `pelunasan_kredit` bigint NULL DEFAULT NULL,
  `take_over` bigint NULL DEFAULT NULL,
  `ket_modal_kerja` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ket_investasi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ket_konsumtif` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ket_pelunasan_kredit` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ket_take_over` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kebutuhan_dana` bigint NULL DEFAULT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `a_kebutuhan_dana_kode_analisa_unique`(`kode_analisa` ASC) USING BTREE,
  UNIQUE INDEX `a_kebutuhan_dana_pengajuan_kode_unique`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16011 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for a_komite
-- ----------------------------
DROP TABLE IF EXISTS `a_komite`;
CREATE TABLE `a_komite`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_analisa` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `komite1` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `komite2` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `komite3` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `komite4` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `komite5` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `catatan1` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `catatan2` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `catatan3` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `catatan4` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `catatan5` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `waktu1` timestamp NULL DEFAULT NULL,
  `waktu2` timestamp NULL DEFAULT NULL,
  `waktu3` timestamp NULL DEFAULT NULL,
  `waktu4` timestamp NULL DEFAULT NULL,
  `waktu5` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `a_komite_kode_analisa_unique`(`kode_analisa` ASC) USING BTREE,
  UNIQUE INDEX `a_komite_pengajuan_kode_unique`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21392 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for a_memorandum
-- ----------------------------
DROP TABLE IF EXISTS `a_memorandum`;
CREATE TABLE `a_memorandum`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_analisa` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `max_plafond` bigint NULL DEFAULT NULL,
  `usulan_plafond` bigint NULL DEFAULT NULL,
  `jangka_waktu` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `bi_sifat_kode` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `bi_penggunaan_kode` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `bi_gol_penjamin_kode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `rate_fiducia` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `by_fiducia` int NULL DEFAULT NULL,
  `pengikatan` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `bi_sumber_pelunasan_kode` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `bi_jenis_usaha_kode` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `bi_sek_ekonomi_kode` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `bi_sek_ekonomi_slik` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `bi_gol_debitur_kode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `bi_gol_debitur_slik` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `bagian_dijaminkan` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `sebelum_realisasi` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `syarat_tambahan` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `syarat_lainnya` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `a_memorandum_kode_analisa_unique`(`kode_analisa` ASC) USING BTREE,
  UNIQUE INDEX `a_memorandum_pengajuan_kode_unique`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15883 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for a_swot
-- ----------------------------
DROP TABLE IF EXISTS `a_swot`;
CREATE TABLE `a_swot`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kekuatan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kelemahan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `peluang` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ancaman` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `a_swot_pengajuan_kode_unique`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7223 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for a_tambahan
-- ----------------------------
DROP TABLE IF EXISTS `a_tambahan`;
CREATE TABLE `a_tambahan`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `checking_usaha` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `catatan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `pengajuan_kode`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4548 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for au_jasa
-- ----------------------------
DROP TABLE IF EXISTS `au_jasa`;
CREATE TABLE `au_jasa`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_usaha` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `lama_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `lokasi_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `pendapatan` int NULL DEFAULT NULL,
  `b_pajak` int NULL DEFAULT NULL,
  `b_lainnya` int NULL DEFAULT NULL,
  `pengeluaran` int NULL DEFAULT NULL,
  `laba_bersih` int NULL DEFAULT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `au_jasa_kode_usaha_unique`(`kode_usaha` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20416 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for au_keuangan
-- ----------------------------
DROP TABLE IF EXISTS `au_keuangan`;
CREATE TABLE `au_keuangan`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_keuangan` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `p_usaha` int NOT NULL,
  `b_rumah_tangga` int NOT NULL,
  `b_kewajiban_lainya` int NOT NULL,
  `keuangan_perbulan` int NOT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `au_keuangan_kode_keuangan_unique`(`kode_keuangan` ASC) USING BTREE,
  UNIQUE INDEX `au_keuangan_pengajuan_kode_unique`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16067 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for au_kualitatif
-- ----------------------------
DROP TABLE IF EXISTS `au_kualitatif`;
CREATE TABLE `au_kualitatif`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `bi_checking` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kewajiban1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ket_kewajiban1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `status1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kewajiban2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ket_kewajiban2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `status2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kewajiban3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ket_kewajiban3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `status3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `pihak_berwajib` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `hubungan_tetangga` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `pengalaman_tki` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ket_pengalaman` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `pemohon_ada` time NULL DEFAULT NULL,
  `pendamping_ada` time NULL DEFAULT NULL,
  `info_masyarakat` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `bahan_baku` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `proses_olah` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `target_market` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `pembayaran` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `pendukung_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `pengurang_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `trade_checking` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `au_kualitatif_pengajuan_kode_unique`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7317 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for au_lainnya
-- ----------------------------
DROP TABLE IF EXISTS `au_lainnya`;
CREATE TABLE `au_lainnya`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_usaha` char(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengajuan_kode` char(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_usaha` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `lama_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `lokasi_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `pendapatan` bigint NULL DEFAULT NULL,
  `pengeluaran` int NULL DEFAULT NULL,
  `proyeksi` int NULL DEFAULT NULL,
  `laba_bersih` int NULL DEFAULT NULL,
  `input_user` char(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `au_lainnya_kode_usaha_unique`(`kode_usaha` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 778 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for au_perdagangan
-- ----------------------------
DROP TABLE IF EXISTS `au_perdagangan`;
CREATE TABLE `au_perdagangan`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_usaha` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `lokasi_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `lama_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `total_beli` int NULL DEFAULT NULL,
  `total_jual` int NULL DEFAULT NULL,
  `total_laba` int NULL DEFAULT NULL,
  `total_stok` int NULL DEFAULT NULL,
  `total_pl` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `belanja_harian` int NULL DEFAULT NULL,
  `omset_harian` int NULL DEFAULT NULL,
  `pokok_penjualan` int NULL DEFAULT NULL,
  `laba_harian` int NULL DEFAULT NULL,
  `pendapatan` int NULL DEFAULT NULL,
  `pengeluaran` int NULL DEFAULT NULL,
  `penambahan` int NULL DEFAULT NULL,
  `laba_bersih` int NULL DEFAULT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `au_perdagangan_kode_usaha_unique`(`kode_usaha` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 837 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for au_pertanian
-- ----------------------------
DROP TABLE IF EXISTS `au_pertanian`;
CREATE TABLE `au_pertanian`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_usaha` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_usaha` enum('Pertanian','Perkebunan') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nama_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jangka_waktu_panen` int NULL DEFAULT NULL,
  `lokasi_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `pendapatan` bigint NULL DEFAULT NULL,
  `pengeluaran` bigint NULL DEFAULT NULL,
  `penambahan` bigint NULL DEFAULT NULL,
  `laba_bersih` bigint NULL DEFAULT NULL,
  `laba_perbulan` bigint NULL DEFAULT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `au_pertanian_kode_usaha_unique`(`kode_usaha` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 668 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for bi_golongan_debitur
-- ----------------------------
DROP TABLE IF EXISTS `bi_golongan_debitur`;
CREATE TABLE `bi_golongan_debitur`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `sandi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `bi_golongan_debitur_sandi_unique`(`sandi` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for bi_golongan_debitur_slik
-- ----------------------------
DROP TABLE IF EXISTS `bi_golongan_debitur_slik`;
CREATE TABLE `bi_golongan_debitur_slik`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `sandi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `bi_golongan_debitur_slik_sandi_unique`(`sandi` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 160 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for bi_golongan_penjamin
-- ----------------------------
DROP TABLE IF EXISTS `bi_golongan_penjamin`;
CREATE TABLE `bi_golongan_penjamin`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `sandi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `bi_golongan_penjamin_sandi_unique`(`sandi` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 116 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for bi_jenis_usaha
-- ----------------------------
DROP TABLE IF EXISTS `bi_jenis_usaha`;
CREATE TABLE `bi_jenis_usaha`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `sandi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `bi_jenis_usaha_sandi_unique`(`sandi` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for bi_penggunaan_debitur
-- ----------------------------
DROP TABLE IF EXISTS `bi_penggunaan_debitur`;
CREATE TABLE `bi_penggunaan_debitur`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `sandi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `bi_penggunaan_debitur_sandi_unique`(`sandi` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for bi_sektor_ekonomi
-- ----------------------------
DROP TABLE IF EXISTS `bi_sektor_ekonomi`;
CREATE TABLE `bi_sektor_ekonomi`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `sandi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `bi_sektor_ekonomi_sandi_unique`(`sandi` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for bi_sektor_ekonomi_slik
-- ----------------------------
DROP TABLE IF EXISTS `bi_sektor_ekonomi_slik`;
CREATE TABLE `bi_sektor_ekonomi_slik`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `sandi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `bi_sektor_ekonomi_slik_sandi_unique`(`sandi` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 477 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for bi_sifat
-- ----------------------------
DROP TABLE IF EXISTS `bi_sifat`;
CREATE TABLE `bi_sifat`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `sandi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `bi_sifat_sandi_unique`(`sandi` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for bi_sumber_dana_pelunasan
-- ----------------------------
DROP TABLE IF EXISTS `bi_sumber_dana_pelunasan`;
CREATE TABLE `bi_sumber_dana_pelunasan`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `sandi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `bi_sumber_dana_pelunasan_sandi_unique`(`sandi` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for bu_bahan_baku_lainnya
-- ----------------------------
DROP TABLE IF EXISTS `bu_bahan_baku_lainnya`;
CREATE TABLE `bu_bahan_baku_lainnya`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `usaha_kode` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_barang` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `bahan_baku` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `jumlah` int NULL DEFAULT NULL,
  `harga` int NULL DEFAULT NULL,
  `total` bigint NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `bu_bahan_baku_lainnya_kode_barang_unique`(`kode_barang` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7321 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for bu_keuangan
-- ----------------------------
DROP TABLE IF EXISTS `bu_keuangan`;
CREATE TABLE `bu_keuangan`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `keuangan_kode` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_biaya` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengeluaran` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nominal` int NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `bu_keuangan_kode_biaya_unique`(`kode_biaya` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 159266 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for bu_lainnya
-- ----------------------------
DROP TABLE IF EXISTS `bu_lainnya`;
CREATE TABLE `bu_lainnya`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `usaha_kode` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_lain` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengeluaran` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nominal` int NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `bu_lainnya_kode_lain_unique`(`kode_lain` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3606 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for bu_perdagangan
-- ----------------------------
DROP TABLE IF EXISTS `bu_perdagangan`;
CREATE TABLE `bu_perdagangan`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `usaha_kode` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `transportasi` int NULL DEFAULT NULL,
  `bongkar_muat` int NULL DEFAULT NULL,
  `pegawai` int NULL DEFAULT NULL,
  `gatel` int NULL DEFAULT NULL,
  `retribusi` int NULL DEFAULT NULL,
  `sewa_tempat` int NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `bu_perdagangan_usaha_kode_unique`(`usaha_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 671 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for bu_pertanian
-- ----------------------------
DROP TABLE IF EXISTS `bu_pertanian`;
CREATE TABLE `bu_pertanian`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `usaha_kode` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `pengolahan_tanah` int NULL DEFAULT NULL,
  `bibit` int NULL DEFAULT NULL,
  `pupuk` int NULL DEFAULT NULL,
  `pestisida` int NULL DEFAULT NULL,
  `pengairan` int NULL DEFAULT NULL,
  `tenaga_kerja` int NULL DEFAULT NULL,
  `panen` int NULL DEFAULT NULL,
  `penggarap` int NULL DEFAULT NULL,
  `pajak` int NULL DEFAULT NULL,
  `iuran_desa` int NULL DEFAULT NULL,
  `amortisasi` int NULL DEFAULT NULL,
  `pinjaman_bank` int NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `bu_pertanian_usaha_kode_unique`(`usaha_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 633 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_alasan_penolakan
-- ----------------------------
DROP TABLE IF EXISTS `data_alasan_penolakan`;
CREATE TABLE `data_alasan_penolakan`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `alasan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_analisas_kpmi_amaterasu
-- ----------------------------
DROP TABLE IF EXISTS `data_analisas_kpmi_amaterasu`;
CREATE TABLE `data_analisas_kpmi_amaterasu`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `pengajuan_kode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `skor_lendana` decimal(5, 1) NULL DEFAULT NULL,
  `penghasilan` bigint UNSIGNED NULL DEFAULT NULL,
  `biaya_hidup` bigint UNSIGNED NULL DEFAULT NULL,
  `angsuran_berjalan` bigint UNSIGNED NULL DEFAULT NULL,
  `angsuran_kredit` bigint UNSIGNED NOT NULL,
  `dsr` decimal(8, 4) NULL DEFAULT NULL,
  `sisa_penghasilan` bigint NULL DEFAULT NULL,
  `sisa_penghasilan_stress` bigint NULL DEFAULT NULL,
  `nilai_dsr` tinyint UNSIGNED NOT NULL,
  `nilai_stress` tinyint UNSIGNED NOT NULL,
  `skor_total` decimal(5, 2) NOT NULL,
  `syarat_terpenuhi` tinyint UNSIGNED NOT NULL,
  `syarat_total` tinyint UNSIGNED NOT NULL,
  `rekomendasi` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `catatan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `input_user` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `update_user` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_analisas_kpmi_amaterasu_pengajuan_kode_unique`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 57 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_analisas_kpmi_detail_amaterasu
-- ----------------------------
DROP TABLE IF EXISTS `data_analisas_kpmi_detail_amaterasu`;
CREATE TABLE `data_analisas_kpmi_detail_amaterasu`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `analisa_id` bigint UNSIGNED NOT NULL,
  `kriteria` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jawaban` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nilai` tinyint UNSIGNED NOT NULL,
  `bobot` tinyint UNSIGNED NOT NULL,
  `skor` decimal(5, 2) NOT NULL,
  `wajib` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_analisas_kpmi_detail_amaterasu_analisa_id_kriteria_unique`(`analisa_id` ASC, `kriteria` ASC) USING BTREE,
  CONSTRAINT `data_analisas_kpmi_detail_amaterasu_analisa_id_foreign` FOREIGN KEY (`analisa_id`) REFERENCES `data_analisas_kpmi_amaterasu` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1841 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_analisas_kpmi_dokumen
-- ----------------------------
DROP TABLE IF EXISTS `data_analisas_kpmi_dokumen`;
CREATE TABLE `data_analisas_kpmi_dokumen`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `pengajuan_kode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_asli` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipe` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ukuran` int UNSIGNED NOT NULL,
  `input_user` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_analisas_kpmi_dokumen_pengajuan_kode_jenis_unique`(`pengajuan_kode` ASC, `jenis` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 324 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_berkas
-- ----------------------------
DROP TABLE IF EXISTS `data_berkas`;
CREATE TABLE `data_berkas`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `dari_kantor` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ke_kantor` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `user_pengirim` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `user_penerima` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `user_tujuan` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tgl_kirim` timestamp NULL DEFAULT NULL,
  `tgl_terima` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `pengajuan_kode`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 949 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_dati
-- ----------------------------
DROP TABLE IF EXISTS `data_dati`;
CREATE TABLE `data_dati`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_dati` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_dati` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kecamatan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kelurahan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_pos` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 82450 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_dokumen
-- ----------------------------
DROP TABLE IF EXISTS `data_dokumen`;
CREATE TABLE `data_dokumen`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `deskripsi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 42 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_dokumen_ceklis
-- ----------------------------
DROP TABLE IF EXISTS `data_dokumen_ceklis`;
CREATE TABLE `data_dokumen_ceklis`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `nama_dokumen` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `produk_kode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_agunan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 498 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_jadwal_survei
-- ----------------------------
DROP TABLE IF EXISTS `data_jadwal_survei`;
CREATE TABLE `data_jadwal_survei`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `surveyor_kode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tgl_jadwal` date NULL DEFAULT NULL,
  `tgl_survei` date NULL DEFAULT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `pengajuan_kode`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7241 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_jaminan
-- ----------------------------
DROP TABLE IF EXISTS `data_jaminan`;
CREATE TABLE `data_jaminan`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `no_registrasi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nasabah_kode` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_jaminan` enum('Kendaraan','Tanah','Lainnya') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_agunan_kode` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_dokumen_kode` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_dokumen` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `atas_nama` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `masa_agunan` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `luas` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `lokasi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `catatan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_dati` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nilai_taksasi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nilai_pasar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nilai_likuidasi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `njop` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `surveyor` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tgl_taksasi` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tgl_pengikatan` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `otorisasi` enum('N','A') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'N',
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `auth_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `is_entry` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `no_mesin` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `no_polisi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `no_rangka` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tipe_kendaraan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `merek` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tahun` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `warna` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `foto1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `foto2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `foto3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `foto4` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `foto5` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `foto6` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `status_bl_nama` enum('YES','NO') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'NO',
  `jenis_bl_nama` enum('Balik Nama','Pensertipikatan','Permohonan Peningkatan Sertipikat Hak Milik') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `an_bl_nama` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `on_current` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_jaminan_no_registrasi_unique`(`no_registrasi` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12204 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_jenis_agunan
-- ----------------------------
DROP TABLE IF EXISTS `data_jenis_agunan`;
CREATE TABLE `data_jenis_agunan`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_agunan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `agunan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_jenis_agunan_kode_unique`(`kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_jenis_dokumen
-- ----------------------------
DROP TABLE IF EXISTS `data_jenis_dokumen`;
CREATE TABLE `data_jenis_dokumen`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode` char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_dokumen` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `agunan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_jenis_dokumen_kode_unique`(`kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_kantor
-- ----------------------------
DROP TABLE IF EXISTS `data_kantor`;
CREATE TABLE `data_kantor`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_kantor` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_kantor` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nbp_kode` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nbp_marketing` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_kantor_kode_kantor_unique`(`kode_kantor` ASC) USING BTREE,
  UNIQUE INDEX `data_kantor_nbp_kode_unique`(`nbp_kode` ASC) USING BTREE,
  UNIQUE INDEX `data_kantor_nbp_marketing_unique`(`nbp_marketing` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_kepemilikan
-- ----------------------------
DROP TABLE IF EXISTS `data_kepemilikan`;
CREATE TABLE `data_kepemilikan`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_kepemilikan` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `rumah` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `mobil` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `motor` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `televisi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `komputer` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `mesin_cuci` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kursi_tamu` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `lemari_panjang` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nama_lain1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nama_lain2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nama_lain3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nama_lain4` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_kepemilikan_kode_kepemilikan_unique`(`kode_kepemilikan` ASC) USING BTREE,
  UNIQUE INDEX `data_kepemilikan_pengajuan_kode_unique`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8312 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_metode_rps
-- ----------------------------
DROP TABLE IF EXISTS `data_metode_rps`;
CREATE TABLE `data_metode_rps`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `nama_metode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_jk` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jangka_waktu` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_nasabah
-- ----------------------------
DROP TABLE IF EXISTS `data_nasabah`;
CREATE TABLE `data_nasabah`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `no_cif` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kode_nasabah` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `identitas` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `no_identitas` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `masa_identitas` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '99999999',
  `nama_nasabah` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_panggilan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tempat_lahir` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tanggal_lahir` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_dati` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kecamatan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kelurahan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kota` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_pos` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `alamat_ktp` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat_sekarang` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `agama` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_kelamin` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kewarganegaraan` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'WNI',
  `pendidikan_kode` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status_pernikahan` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pekerjaan_kode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_ibu_kandung` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_rekening` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `no_npwp` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `no_telp` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_telp_darurat` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `sumber_dana` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `penghasilan_utama` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `penghasilan_lainnya` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `photo_selfie` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `photo_ktp` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `photo_kk` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tempat_kerja` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `no_telp_kantor` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `no_karyawan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `sandi_bank` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `otorisasi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'N',
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `update_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `auth_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `is_entry` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_nasabah_kode_nasabah_unique`(`kode_nasabah` ASC) USING BTREE,
  UNIQUE INDEX `data_nasabah_no_identitas_unique`(`no_identitas` ASC) USING BTREE,
  UNIQUE INDEX `data_nasabah_no_cif_unique`(`no_cif` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13236 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_notifikasi
-- ----------------------------
DROP TABLE IF EXISTS `data_notifikasi`;
CREATE TABLE `data_notifikasi`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `nomor` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_notifikasi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `keterangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `rencana_realisasi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_notifikasi_nomor_unique`(`nomor` ASC) USING BTREE,
  UNIQUE INDEX `data_notifikasi_no_notifikasi_unique`(`no_notifikasi` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14645 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_pekerjaan
-- ----------------------------
DROP TABLE IF EXISTS `data_pekerjaan`;
CREATE TABLE `data_pekerjaan`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_pekerjaan` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_pekerjaan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_pekerjaan_kode_pekerjaan_unique`(`kode_pekerjaan` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 40 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_penanggungjawab
-- ----------------------------
DROP TABLE IF EXISTS `data_penanggungjawab`;
CREATE TABLE `data_penanggungjawab`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `direksi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `notaris` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_pendamping
-- ----------------------------
DROP TABLE IF EXISTS `data_pendamping`;
CREATE TABLE `data_pendamping`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `identitas` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `no_identitas` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `masa_identitas` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '99999999',
  `nama_pendamping` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tempat_lahir` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tanggal_lahir` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tanggungan` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pisah_harta` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `photo_ktp` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `no_hp` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `otorisasi` enum('N','A') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'N',
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `auth_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `is_entry` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_pendamping_pengajuan_kode_unique`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 22238 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_pendidikan
-- ----------------------------
DROP TABLE IF EXISTS `data_pendidikan`;
CREATE TABLE `data_pendidikan`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_pendidikan` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_pendidikan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_pendidikan_kode_pendidikan_unique`(`kode_pendidikan` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_pengajuan
-- ----------------------------
DROP TABLE IF EXISTS `data_pengajuan`;
CREATE TABLE `data_pengajuan`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_pengajuan` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_loan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nasabah_kode` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kategori` enum('BARU','TOPUP','RELOAN','RSC','KARYAWAN') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'BARU',
  `plafon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `temp_plafon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `produk_kode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `suku_bunga` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `metode_rps` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jangka_waktu` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jangka_pokok` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jangka_bunga` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `grace_period` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `b_provisi` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0.00',
  `b_admin` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0.00',
  `b_penalti` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0.00',
  `b_denda` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '00.10',
  `resort_kode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `penggunaan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tabungan_cgc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `otorisasi` enum('N','A') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'N',
  `tracking` enum('Verifikasi Data','Penjadwalan','Proses Survei','Proses Analisa','Persetujuan Komite','Naik Kasi','Naik Komite I','Naik Komite II','Naik Komite III','Realisasi','Selesai') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Verifikasi Data',
  `kondisi_khusus` enum('PERLELEAN','PERPADIAN') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `status` enum('Lengkapi Data','Minta Otorisasi','Sudah Otorisasi','Batal','Disetujui','Ditolak','Dibatalkan') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Lengkapi Data',
  `status_pengembalian` enum('YA','TIDAK','DONE') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'TIDAK',
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `auth_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `is_entry` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `on_current` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_pengajuan_kode_pengajuan_unique`(`kode_pengajuan` ASC) USING BTREE,
  UNIQUE INDEX `data_pengajuan_no_loan_unique`(`no_loan` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 22306 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_penolakan
-- ----------------------------
DROP TABLE IF EXISTS `data_penolakan`;
CREATE TABLE `data_penolakan`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `nomor` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_penolakan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `alasan_id` int NOT NULL,
  `keterangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_penolakan_nomor_unique`(`nomor` ASC) USING BTREE,
  UNIQUE INDEX `data_penolakan_no_penolakan_unique`(`no_penolakan` ASC) USING BTREE,
  UNIQUE INDEX `data_penolakan_pengajuan_kode_unique`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4179 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_produk
-- ----------------------------
DROP TABLE IF EXISTS `data_produk`;
CREATE TABLE `data_produk`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `no_produk` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_produk` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_produk` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `rate` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `admin` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0.00',
  `user` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `no_spk` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0000',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_produk_no_produk_unique`(`no_produk` ASC) USING BTREE,
  UNIQUE INDEX `data_produk_kode_produk_unique`(`kode_produk` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_prosfek
-- ----------------------------
DROP TABLE IF EXISTS `data_prosfek`;
CREATE TABLE `data_prosfek`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `code_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `calon_nasabah` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `alamat` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kelurahan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kecamatan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kabupaten` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `no_hp` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `prosfek1_via` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `prosfek2_via` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `prosfek3_via` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ket1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ket2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ket3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `fhoto_prosfek1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `fhoto_prosfek2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `fhoto_prosfek3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `fhoto_closing` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tgl_prosfek1` timestamp NULL DEFAULT NULL,
  `tgl_prosfek2` timestamp NULL DEFAULT NULL,
  `tgl_prosfek3` timestamp NULL DEFAULT NULL,
  `tgl_closing` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9891 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_realisasi
-- ----------------------------
DROP TABLE IF EXISTS `data_realisasi`;
CREATE TABLE `data_realisasi`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `foto_pemohon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `foto_pendamping` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `foto_standing_interaction` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `catatan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at_si` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_realisasi_pengajuan_kode_unique`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3249 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_resort
-- ----------------------------
DROP TABLE IF EXISTS `data_resort`;
CREATE TABLE `data_resort`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_resort` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_resort` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_resort_kode_resort_unique`(`kode_resort` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 143 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_spk
-- ----------------------------
DROP TABLE IF EXISTS `data_spk`;
CREATE TABLE `data_spk`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `pj_id` bigint UNSIGNED NOT NULL DEFAULT 1,
  `nomor` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_spk` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `otorisasi` enum('N','A') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'N',
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `auth_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_spk_no_spk_unique`(`no_spk` ASC) USING BTREE,
  UNIQUE INDEX `data_spk_pengajuan_kode_unique`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14002 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_survei
-- ----------------------------
DROP TABLE IF EXISTS `data_survei`;
CREATE TABLE `data_survei`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kantor_kode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `direksi_kode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'MMN',
  `kabag_kode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'AKE',
  `kasi_kode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `surveyor_kode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kolektor_kode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tgl_survei` date NULL DEFAULT NULL,
  `catatan_survei` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tgl_jadul_1` date NULL DEFAULT NULL,
  `catatan_jadul_1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tgl_jadul_2` date NULL DEFAULT NULL,
  `catatan_jadul_2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tgl_resurvei` date NULL DEFAULT NULL,
  `catatan_resurvei` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tgl_resurvei_1` date NULL DEFAULT NULL,
  `catatan_resurvei_1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tgl_resurvei_2` date NULL DEFAULT NULL,
  `catatan_resurvei_2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `lokasi` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `latitude` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `longitude` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `foto` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `otorisasi` enum('N','A') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'N',
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `auth_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `is_entry` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_survei_pengajuan_kode_unique`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 22217 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_tabungan
-- ----------------------------
DROP TABLE IF EXISTS `data_tabungan`;
CREATE TABLE `data_tabungan`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `noacc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nocif` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `fnama` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_tabungan_noacc_unique`(`noacc` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20460 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_tracking
-- ----------------------------
DROP TABLE IF EXISTS `data_tracking`;
CREATE TABLE `data_tracking`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_tracking` char(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengajuan_kode` char(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pemeriksaan_dokumen` timestamp NULL DEFAULT NULL,
  `proses_survey` timestamp NULL DEFAULT NULL,
  `analisa_kredit` timestamp NULL DEFAULT NULL,
  `keputusan_komite` timestamp NULL DEFAULT NULL,
  `akad_kredit` timestamp NULL DEFAULT NULL,
  `pencairan_dana` timestamp NULL DEFAULT NULL,
  `selesai` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_tracking_kode_tracking_unique`(`kode_tracking` ASC) USING BTREE,
  UNIQUE INDEX `data_tracking_pengajuan_kode_unique`(`pengajuan_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 23122 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for data_usulan
-- ----------------------------
DROP TABLE IF EXISTS `data_usulan`;
CREATE TABLE `data_usulan`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `role_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `metode_rps` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `suku_bunga` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `b_provisi` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `b_admin` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `rc` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `usulan_plafon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `catatan` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 41784 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for du_lainnya
-- ----------------------------
DROP TABLE IF EXISTS `du_lainnya`;
CREATE TABLE `du_lainnya`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `usaha_kode` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_lain` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `penjualan` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nominal` bigint NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `du_lainnya_kode_lain_unique`(`kode_lain` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3606 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for du_perdagangan
-- ----------------------------
DROP TABLE IF EXISTS `du_perdagangan`;
CREATE TABLE `du_perdagangan`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `usaha_kode` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_barang` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_barang` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `stok` int NOT NULL,
  `harga_beli` int NOT NULL,
  `harga_jual` int NOT NULL,
  `laba` int NOT NULL,
  `presentase_laba` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `du_perdagangan_kode_barang_unique`(`kode_barang` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6788 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for du_pertanian
-- ----------------------------
DROP TABLE IF EXISTS `du_pertanian`;
CREATE TABLE `du_pertanian`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `usaha_kode` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_tanaman` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `luas_sendiri` int NOT NULL,
  `luas_sewa` int NOT NULL,
  `luas_gadai` int NOT NULL,
  `hasil_panen` int NOT NULL,
  `harga` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 642 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for failed_jobs
-- ----------------------------
DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE `failed_jobs`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `failed_jobs_uuid_unique`(`uuid` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for log_kemampuan_keuangan
-- ----------------------------
DROP TABLE IF EXISTS `log_kemampuan_keuangan`;
CREATE TABLE `log_kemampuan_keuangan`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_pengajuan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_nasabah` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pendapatan_usaha` int NOT NULL,
  `by_rumahtangga` int NOT NULL,
  `by_kewajiban` int NOT NULL,
  `keuangan_perbulan` int NOT NULL,
  `input_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for log_persetujuan
-- ----------------------------
DROP TABLE IF EXISTS `log_persetujuan`;
CREATE TABLE `log_persetujuan`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 83710 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for log_taksasi_jaminan
-- ----------------------------
DROP TABLE IF EXISTS `log_taksasi_jaminan`;
CREATE TABLE `log_taksasi_jaminan`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_pengajuan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_nasabah` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jaminan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nilai_pasar` int NOT NULL,
  `nilai_taksasi` int NOT NULL,
  `input_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for migrations
-- ----------------------------
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for model_has_permissions
-- ----------------------------
DROP TABLE IF EXISTS `model_has_permissions`;
CREATE TABLE `model_has_permissions`  (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL,
  PRIMARY KEY (`permission_id`, `model_id`, `model_type`) USING BTREE,
  INDEX `model_has_permissions_model_id_model_type_index`(`model_id` ASC, `model_type` ASC) USING BTREE,
  CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for model_has_roles
-- ----------------------------
DROP TABLE IF EXISTS `model_has_roles`;
CREATE TABLE `model_has_roles`  (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL,
  PRIMARY KEY (`role_id`, `model_id`, `model_type`) USING BTREE,
  INDEX `model_has_roles_model_id_model_type_index`(`model_id` ASC, `model_type` ASC) USING BTREE,
  CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for password_reset_tokens
-- ----------------------------
DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE `password_reset_tokens`  (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for password_resets
-- ----------------------------
DROP TABLE IF EXISTS `password_resets`;
CREATE TABLE `password_resets`  (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for pengembalian_berkas
-- ----------------------------
DROP TABLE IF EXISTS `pengembalian_berkas`;
CREATE TABLE `pengembalian_berkas`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `pengajuan_kode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `role_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `catatan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for permissions
-- ----------------------------
DROP TABLE IF EXISTS `permissions`;
CREATE TABLE `permissions`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `permissions_name_guard_name_unique`(`name` ASC, `guard_name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 60 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for personal_access_tokens
-- ----------------------------
DROP TABLE IF EXISTS `personal_access_tokens`;
CREATE TABLE `personal_access_tokens`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `personal_access_tokens_token_unique`(`token` ASC) USING BTREE,
  INDEX `personal_access_tokens_tokenable_type_tokenable_id_index`(`tokenable_type` ASC, `tokenable_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for role_has_permissions
-- ----------------------------
DROP TABLE IF EXISTS `role_has_permissions`;
CREATE TABLE `role_has_permissions`  (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL,
  PRIMARY KEY (`permission_id`, `role_id`) USING BTREE,
  INDEX `role_has_permissions_role_id_foreign`(`role_id` ASC) USING BTREE,
  CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for roles
-- ----------------------------
DROP TABLE IF EXISTS `roles`;
CREATE TABLE `roles`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `roles_name_guard_name_unique`(`name` ASC, `guard_name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 22 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_agunan
-- ----------------------------
DROP TABLE IF EXISTS `rsc_agunan`;
CREATE TABLE `rsc_agunan`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `kode_rsc` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `posisi_agunan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kondisi_agunan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nilai_taksasi` int NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `kode_rsc`(`kode_rsc` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 48 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_analisa_keuangan
-- ----------------------------
DROP TABLE IF EXISTS `rsc_analisa_keuangan`;
CREATE TABLE `rsc_analisa_keuangan`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `kode_rsc` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_keuangan` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `konsumsi` int NULL DEFAULT NULL,
  `kesehatan` int NULL DEFAULT NULL,
  `pendidikan` int NULL DEFAULT NULL,
  `gatel` int NULL DEFAULT NULL,
  `jajan_anak` int NULL DEFAULT NULL,
  `sumbangan` int NULL DEFAULT NULL,
  `roko` int NULL DEFAULT NULL,
  `kewajiban1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kewajiban2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kewajiban3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nominal_kewajiban1` int NULL DEFAULT NULL,
  `nominal_kewajiban2` int NULL DEFAULT NULL,
  `nominal_kewajiban3` int NULL DEFAULT NULL,
  `p_usaha` int NULL DEFAULT NULL,
  `b_rumah_tangga` int NULL DEFAULT NULL,
  `b_kewajiban_lainnya` int NULL DEFAULT NULL,
  `keuangan_perbulan` int NULL DEFAULT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `kode_rsc`(`kode_rsc` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 361 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_au_jasa
-- ----------------------------
DROP TABLE IF EXISTS `rsc_au_jasa`;
CREATE TABLE `rsc_au_jasa`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `kode_rsc` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_usaha` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `lama_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `lokasi_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `pendapatan` int NULL DEFAULT NULL,
  `b_pajak` int NULL DEFAULT NULL,
  `b_lainnya` int NULL DEFAULT NULL,
  `pengeluaran` int NULL DEFAULT NULL,
  `laba_bersih` int NULL DEFAULT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `kode_usaha`(`kode_usaha` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 284 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_au_lain
-- ----------------------------
DROP TABLE IF EXISTS `rsc_au_lain`;
CREATE TABLE `rsc_au_lain`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `kode_rsc` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_usaha` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `lama_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `jenis_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `lokasi_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `pendapatan` bigint NULL DEFAULT NULL,
  `pengeluaran` int NULL DEFAULT NULL,
  `proyeksi` int NULL DEFAULT NULL,
  `laba_bersih` int NULL DEFAULT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `kode_usaha`(`kode_usaha` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 89 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_au_perdagangan
-- ----------------------------
DROP TABLE IF EXISTS `rsc_au_perdagangan`;
CREATE TABLE `rsc_au_perdagangan`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `kode_rsc` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_usaha` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `lokasi_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `lama_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `total_beli` int NULL DEFAULT NULL,
  `total_jual` int NULL DEFAULT NULL,
  `total_laba` int NULL DEFAULT NULL,
  `total_stok` int NULL DEFAULT NULL,
  `total_pl` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `belanja_harian` int NULL DEFAULT NULL,
  `omset_harian` int NULL DEFAULT NULL,
  `pokok_penjualan` int NULL DEFAULT NULL,
  `laba_harian` int NULL DEFAULT NULL,
  `pendapatan` int NULL DEFAULT NULL,
  `pengeluaran` int NULL DEFAULT NULL,
  `penambahan` int NULL DEFAULT NULL,
  `laba_bersih` int NULL DEFAULT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `kode_usaha`(`kode_usaha` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 95 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_au_pertanian
-- ----------------------------
DROP TABLE IF EXISTS `rsc_au_pertanian`;
CREATE TABLE `rsc_au_pertanian`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `kode_rsc` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_usaha` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_usaha` enum('PERTANIAN','PERKEBUNAN') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nama_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jangka_waktu_panen` int NULL DEFAULT NULL,
  `lokasi_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `pendapatan` int NULL DEFAULT NULL,
  `pengeluaran` int NULL DEFAULT NULL,
  `penambahan` int NULL DEFAULT NULL,
  `laba_bersih` int NULL DEFAULT NULL,
  `laba_perbulan` int NULL DEFAULT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `kode_usaha`(`kode_usaha` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 33 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_bahan_baku_lain
-- ----------------------------
DROP TABLE IF EXISTS `rsc_bahan_baku_lain`;
CREATE TABLE `rsc_bahan_baku_lain`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `usaha_kode` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `bahan_baku` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `jumlah` int NULL DEFAULT NULL,
  `harga` int NULL DEFAULT NULL,
  `total` bigint NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 861 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_biaya
-- ----------------------------
DROP TABLE IF EXISTS `rsc_biaya`;
CREATE TABLE `rsc_biaya`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `kode_rsc` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `administrasi` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `administrasi_nominal` int NULL DEFAULT NULL,
  `asuransi_jiwa` int NULL DEFAULT NULL,
  `asuransi_tlo` int NULL DEFAULT NULL,
  `poko_dibayar` int NULL DEFAULT NULL,
  `bunga_dibayar` int NULL DEFAULT NULL,
  `denda_dibayar` int NULL DEFAULT NULL,
  `total` bigint NULL DEFAULT NULL,
  `ujroh` int NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `kode_rsc`(`kode_rsc` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 363 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_bu_perdagangan
-- ----------------------------
DROP TABLE IF EXISTS `rsc_bu_perdagangan`;
CREATE TABLE `rsc_bu_perdagangan`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `usaha_kode` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `transportasi` int NULL DEFAULT NULL,
  `bongkar_muat` int NULL DEFAULT NULL,
  `pegawai` int NULL DEFAULT NULL,
  `gatel` int NULL DEFAULT NULL,
  `retribusi` int NULL DEFAULT NULL,
  `sewa_tempat` int NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 92 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_bu_pertanian
-- ----------------------------
DROP TABLE IF EXISTS `rsc_bu_pertanian`;
CREATE TABLE `rsc_bu_pertanian`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `usaha_kode` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `jenis_tanaman` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `luas_sendiri` int NULL DEFAULT NULL,
  `luas_sewa` int NULL DEFAULT NULL,
  `luas_gadai` int NULL DEFAULT NULL,
  `hasil_panen` int NULL DEFAULT NULL,
  `harga` int NULL DEFAULT NULL,
  `pengolahan_tanah` int NULL DEFAULT NULL,
  `bibit` int NULL DEFAULT NULL,
  `pupuk` int NULL DEFAULT NULL,
  `pestisida` int NULL DEFAULT NULL,
  `pengairan` int NULL DEFAULT NULL,
  `tenaga_kerja` int NULL DEFAULT NULL,
  `panen` int NULL DEFAULT NULL,
  `penggarap` int NULL DEFAULT NULL,
  `pajak` int NULL DEFAULT NULL,
  `iuran_desa` int NULL DEFAULT NULL,
  `amortisasi` int NULL DEFAULT NULL,
  `pinjaman_bank` int NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `usaha_kode`(`usaha_kode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 33 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_data_asuransi
-- ----------------------------
DROP TABLE IF EXISTS `rsc_data_asuransi`;
CREATE TABLE `rsc_data_asuransi`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_rsc` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nilai_pertanggungan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tgl_mulai` date NULL DEFAULT NULL,
  `tgl_akhir` date NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `kode_rsc`(`kode_rsc` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_data_jaminan
-- ----------------------------
DROP TABLE IF EXISTS `rsc_data_jaminan`;
CREATE TABLE `rsc_data_jaminan`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `pengajuan_kode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_rsc` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_jaminan` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `jenis_dokumen` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `taksasi_lama` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nilai_taksasi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `posisi_agunan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kondisi_agunan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `catatan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 359 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_data_pengajuan
-- ----------------------------
DROP TABLE IF EXISTS `rsc_data_pengajuan`;
CREATE TABLE `rsc_data_pengajuan`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `pengajuan_kode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nasabah_kode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_rsc` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kasi_kode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `surveyor_kode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jangka_waktu` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `jangka_pokok` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `jangka_bunga` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `suku_bunga` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `metode_rps` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `angsuran_pokok` int NULL DEFAULT NULL,
  `angsuran_bunga` int NULL DEFAULT NULL,
  `total_angsuran` bigint NULL DEFAULT NULL,
  `rc` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `jenis_persetujuan` enum('RESCHEDULLING','RECONDITIONING','RESTRUCTURING') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `plafon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tgl_jth_tempo` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `baki_debet` bigint NULL DEFAULT NULL,
  `klasifikasi_kredit` enum('LANCAR','KURANG LANCAR','DIRAGUKAN','MACET') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tunggakan_poko` bigint NULL DEFAULT NULL,
  `tunggakan_bunga` int NULL DEFAULT NULL,
  `tunggakan_denda` int NULL DEFAULT NULL,
  `total_tunggakan` bigint NULL DEFAULT NULL,
  `jml_tgk_pokok` int NULL DEFAULT NULL,
  `jml_tgk_bunga` int NULL DEFAULT NULL,
  `pokok_dibayar` int NULL DEFAULT NULL,
  `bunga_dibayar` int NULL DEFAULT NULL,
  `penentuan_plafon_temp` bigint NULL DEFAULT NULL,
  `penentuan_plafon` bigint NULL DEFAULT NULL,
  `nama_pendamping` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kondisi_khusus` enum('PERPADIAN','PERLELEAN') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `status` enum('Penjadwalan','Proses Survei','Proses Analisa','Proses Persetujuan','Selesai','Batal RSC','Naik Kasi','Komite I','Komite II','Komite III','Notifikasi','Perjanjian Kredit','Tolak','Dibatalkan') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `status_rsc` enum('IN','EKS') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'IN',
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `kode_rsc`(`kode_rsc` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 404 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_data_spk
-- ----------------------------
DROP TABLE IF EXISTS `rsc_data_spk`;
CREATE TABLE `rsc_data_spk`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `pengajuan_kode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kode_rsc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `plafon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `no_spk` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tgL_realisasi` date NULL DEFAULT NULL,
  `tgl_jth_tempo` date NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `kode_rsc`(`kode_rsc` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_data_survei
-- ----------------------------
DROP TABLE IF EXISTS `rsc_data_survei`;
CREATE TABLE `rsc_data_survei`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `kode_rsc` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `direksi_kode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'MMN',
  `kabag_kode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'AKE',
  `kasi_kode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `surveyor_kode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kantor_kode` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tgl_survei` date NULL DEFAULT NULL,
  `catatan_survei` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tgl_jadul_1` date NULL DEFAULT NULL,
  `catatan_jadul_1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tgl_jadul_2` date NULL DEFAULT NULL,
  `catatan_jadul_2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `latitude` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `longitude` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `foto` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `kode_rsc`(`kode_rsc` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 382 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_data_usulan
-- ----------------------------
DROP TABLE IF EXISTS `rsc_data_usulan`;
CREATE TABLE `rsc_data_usulan`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `kode_rsc` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `role_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `administrasi` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `administrasi_nominal` int NULL DEFAULT NULL,
  `ujroh` int NULL DEFAULT NULL,
  `metode_rps` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `suku_bunga` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `jangka_waktu` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `jangka_bunga` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `jangka_pokok` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `rc` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `usulan_plafon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `catatan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `angsuran_pokok` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `angsuran_bunga` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `total_angsuran` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1720 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_du_perdagangan
-- ----------------------------
DROP TABLE IF EXISTS `rsc_du_perdagangan`;
CREATE TABLE `rsc_du_perdagangan`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `usaha_kode` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_barang` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `stok` int NULL DEFAULT NULL,
  `harga_jual` int NULL DEFAULT NULL,
  `harga_beli` int NULL DEFAULT NULL,
  `laba` int NULL DEFAULT NULL,
  `presentase_laba` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 911 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_kondisi_usaha
-- ----------------------------
DROP TABLE IF EXISTS `rsc_kondisi_usaha`;
CREATE TABLE `rsc_kondisi_usaha`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `kode_rsc` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `faktor_teknis1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `faktor_teknis2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `catatan_faktor_teknis` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `faktor_ekonomi1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `faktor_ekonomi2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nominal_fe1` int NULL DEFAULT NULL,
  `nominal_fe2` int NULL DEFAULT NULL,
  `catatan_faktor_ekonomi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `faktor_marketing1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `faktor_marketing2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `faktor_marketing3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `catatan_faktor_marketing2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `catatan_faktor_marketing3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `catatan_faktor_marketing_lain` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `faktor_rumah_tangga` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `biaya_faktor_rumah_tangga` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `catatan_frt` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `faktor_lainnya` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `kode_rsc`(`kode_rsc` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 361 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_notifikasi
-- ----------------------------
DROP TABLE IF EXISTS `rsc_notifikasi`;
CREATE TABLE `rsc_notifikasi`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `kode_rsc` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nomor` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_notifikasi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `kode_rsc`(`kode_rsc` ASC) USING BTREE,
  UNIQUE INDEX `nomor`(`nomor` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 327 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_pendapatan_lain
-- ----------------------------
DROP TABLE IF EXISTS `rsc_pendapatan_lain`;
CREATE TABLE `rsc_pendapatan_lain`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `usaha_kode` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `penjualan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nominal` bigint NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 431 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_pengeluaran_lain
-- ----------------------------
DROP TABLE IF EXISTS `rsc_pengeluaran_lain`;
CREATE TABLE `rsc_pengeluaran_lain`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `usaha_kode` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengeluaran` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nominal` int NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 431 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_penolakan
-- ----------------------------
DROP TABLE IF EXISTS `rsc_penolakan`;
CREATE TABLE `rsc_penolakan`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_rsc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nomor` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `no_penolakan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `alasan_id` int NULL DEFAULT NULL,
  `keterangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `kode_rsc`(`kode_rsc` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_spk
-- ----------------------------
DROP TABLE IF EXISTS `rsc_spk`;
CREATE TABLE `rsc_spk`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `pengajuan_kode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kode_rsc` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nomor` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_spk` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `input_user` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `kode_rsc`(`kode_rsc` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 74 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rsc_syarat_tambahan
-- ----------------------------
DROP TABLE IF EXISTS `rsc_syarat_tambahan`;
CREATE TABLE `rsc_syarat_tambahan`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `kode_rsc` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sebelum_realisasi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `syarat_tambahan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `syarat_lain` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `kode_rsc`(`kode_rsc` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 361 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for sessions
-- ----------------------------
DROP TABLE IF EXISTS `sessions`;
CREATE TABLE `sessions`  (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NULL DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `sessions_user_id_index`(`user_id` ASC) USING BTREE,
  INDEX `sessions_last_activity_index`(`last_activity` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for sites
-- ----------------------------
DROP TABLE IF EXISTS `sites`;
CREATE TABLE `sites`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `app_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_keyword` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `favicon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `footer_left` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `footer_right` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `code_user` char(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '-',
  `kode_surveyor` char(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kode_kolektor` char(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kantor_kode` char(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `is_active` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '1',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ttd` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `users_email_unique`(`email` ASC) USING BTREE,
  UNIQUE INDEX `unique_code_user`(`code_user` ASC) USING BTREE,
  UNIQUE INDEX `users_username_unique`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1094 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- View structure for da_kendaraan
-- ----------------------------
DROP VIEW IF EXISTS `da_kendaraan`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `da_kendaraan` AS select `data_jenis_dokumen`.`id` AS `id`,`data_jenis_dokumen`.`kode` AS `kode`,`data_jenis_dokumen`.`jenis_dokumen` AS `jenis_dokumen`,`data_jenis_dokumen`.`agunan` AS `agunan`,`data_jenis_dokumen`.`created_at` AS `created_at`,`data_jenis_dokumen`.`updated_at` AS `updated_at` from `data_jenis_dokumen` where (`data_jenis_dokumen`.`agunan` = 'kendaraan') order by `data_jenis_dokumen`.`jenis_dokumen`;

-- ----------------------------
-- View structure for da_lainnya
-- ----------------------------
DROP VIEW IF EXISTS `da_lainnya`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `da_lainnya` AS select `data_jenis_dokumen`.`id` AS `id`,`data_jenis_dokumen`.`kode` AS `kode`,`data_jenis_dokumen`.`jenis_dokumen` AS `jenis_dokumen`,`data_jenis_dokumen`.`agunan` AS `agunan`,`data_jenis_dokumen`.`created_at` AS `created_at`,`data_jenis_dokumen`.`updated_at` AS `updated_at` from `data_jenis_dokumen` where (`data_jenis_dokumen`.`agunan` = 'lainnya') order by `data_jenis_dokumen`.`jenis_dokumen`;

-- ----------------------------
-- View structure for da_tanah
-- ----------------------------
DROP VIEW IF EXISTS `da_tanah`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `da_tanah` AS select `data_jenis_dokumen`.`id` AS `id`,`data_jenis_dokumen`.`kode` AS `kode`,`data_jenis_dokumen`.`jenis_dokumen` AS `jenis_dokumen`,`data_jenis_dokumen`.`agunan` AS `agunan`,`data_jenis_dokumen`.`created_at` AS `created_at`,`data_jenis_dokumen`.`updated_at` AS `updated_at` from `data_jenis_dokumen` where (`data_jenis_dokumen`.`agunan` = 'tanah') order by `data_jenis_dokumen`.`jenis_dokumen`;

-- ----------------------------
-- View structure for data_droping
-- ----------------------------
DROP VIEW IF EXISTS `data_droping`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `data_droping` AS select `data_pengajuan`.`id` AS `id_pengajuan`,`data_survei`.`id` AS `id_survei`,cast(`data_pengajuan`.`created_at` as date) AS `tgl_pengajuan`,cast(`data_tracking`.`keputusan_komite` as date) AS `tgl_persetujuan`,cast(`data_tracking`.`akad_kredit` as date) AS `tgl_perjanjian`,cast(`data_tracking`.`pencairan_dana` as date) AS `tgl_pencairan`,`data_pengajuan`.`kode_pengajuan` AS `kode_pengajuan`,`data_pengajuan`.`no_loan` AS `no_loan`,`data_spk`.`no_spk` AS `no_spk`,`data_nasabah`.`nama_nasabah` AS `nama_nasabah`,`data_nasabah`.`alamat_ktp` AS `alamat`,`data_pengajuan`.`plafon` AS `plafon`,`data_survei`.`kantor_kode` AS `wilayah`,`data_kantor`.`nama_kantor` AS `nama_kantor`,`users`.`name` AS `surveyor`,`data_pengajuan`.`on_current` AS `droping` from (((((((`data_pengajuan` join `data_nasabah` on((`data_nasabah`.`kode_nasabah` = `data_pengajuan`.`nasabah_kode`))) join `data_survei` on((`data_survei`.`pengajuan_kode` = `data_pengajuan`.`kode_pengajuan`))) join `users` on((`users`.`code_user` = `data_survei`.`surveyor_kode`))) join `data_kantor` on((`data_kantor`.`kode_kantor` = `data_survei`.`kantor_kode`))) join `data_notifikasi` on((`data_notifikasi`.`pengajuan_kode` = `data_pengajuan`.`kode_pengajuan`))) join `data_spk` on((`data_spk`.`pengajuan_kode` = `data_pengajuan`.`kode_pengajuan`))) join `data_tracking` on((`data_tracking`.`pengajuan_kode` = `data_pengajuan`.`kode_pengajuan`)));

-- ----------------------------
-- View structure for ja_kendaraan
-- ----------------------------
DROP VIEW IF EXISTS `ja_kendaraan`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `ja_kendaraan` AS select `data_jenis_agunan`.`id` AS `id`,`data_jenis_agunan`.`kode` AS `kode`,`data_jenis_agunan`.`jenis_agunan` AS `jenis_agunan`,`data_jenis_agunan`.`agunan` AS `agunan`,`data_jenis_agunan`.`created_at` AS `created_at`,`data_jenis_agunan`.`updated_at` AS `updated_at` from `data_jenis_agunan` where (`data_jenis_agunan`.`agunan` = 'kendaraan') order by `data_jenis_agunan`.`jenis_agunan`;

-- ----------------------------
-- View structure for ja_lainnya
-- ----------------------------
DROP VIEW IF EXISTS `ja_lainnya`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `ja_lainnya` AS select `data_jenis_agunan`.`id` AS `id`,`data_jenis_agunan`.`kode` AS `kode`,`data_jenis_agunan`.`jenis_agunan` AS `jenis_agunan`,`data_jenis_agunan`.`agunan` AS `agunan`,`data_jenis_agunan`.`created_at` AS `created_at`,`data_jenis_agunan`.`updated_at` AS `updated_at` from `data_jenis_agunan` where (`data_jenis_agunan`.`agunan` = 'lainnya') order by `data_jenis_agunan`.`jenis_agunan`;

-- ----------------------------
-- View structure for ja_tanah
-- ----------------------------
DROP VIEW IF EXISTS `ja_tanah`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `ja_tanah` AS select `data_jenis_agunan`.`id` AS `id`,`data_jenis_agunan`.`kode` AS `kode`,`data_jenis_agunan`.`jenis_agunan` AS `jenis_agunan`,`data_jenis_agunan`.`agunan` AS `agunan`,`data_jenis_agunan`.`created_at` AS `created_at`,`data_jenis_agunan`.`updated_at` AS `updated_at` from `data_jenis_agunan` where (`data_jenis_agunan`.`agunan` = 'tanah') order by `data_jenis_agunan`.`jenis_agunan`;

-- ----------------------------
-- View structure for send_cif
-- ----------------------------
DROP VIEW IF EXISTS `send_cif`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `send_cif` AS select `dp`.`id` AS `id_pengajuan`,date_format(`dp`.`created_at`,'%Y%m%d') AS `tgl_daftar`,`dnt`.`no_notifikasi` AS `no_notifikasi`,`dp`.`kode_pengajuan` AS `kode_pengajuan`,`dn`.`id` AS `id_nasabah`,`dn`.`kode_nasabah` AS `kode_nasabah`,`dn`.`no_cif` AS `no_cif`,`dn`.`nama_panggilan` AS `nama_pendek`,`dn`.`nama_nasabah` AS `nama_panjang`,`dn`.`tempat_lahir` AS `tempat_lahir`,`dn`.`tanggal_lahir` AS `tanggal_lahir`,`dn`.`identitas` AS `jenis_id`,`dn`.`no_identitas` AS `no_id`,`dn`.`masa_identitas` AS `jt_tempo_id`,`dn`.`no_npwp` AS `npwp`,`dn`.`alamat_ktp` AS `alamat_ktp`,`dn`.`alamat_sekarang` AS `alamat_sekarang`,`dn`.`kode_dati` AS `dati2`,`dn`.`kecamatan` AS `kecamatan`,`dn`.`kelurahan` AS `kelurahan`,`dn`.`kota` AS `kota`,`dn`.`no_telp` AS `no_hp`,`dn`.`no_telp_darurat` AS `kontak_darurat`,`dn`.`email` AS `email`,`dn`.`tempat_kerja` AS `tempat_kerja`,`dn`.`no_telp_kantor` AS `np_telp_kantor`,`dn`.`status_pernikahan` AS `status_perkawinan`,`dn`.`jenis_kelamin` AS `sex`,`dn`.`agama` AS `agama_id`,`dn`.`pekerjaan_kode` AS `pekerjaan_id`,`dn`.`pendidikan_kode` AS `gelar_id`,`dn`.`nama_ibu_kandung` AS `nama_ibu_kandung`,`dn`.`sumber_dana` AS `sumber_dana`,`dn`.`penghasilan_utama` AS `penghasilan_utama`,`dn`.`penghasilan_lainnya` AS `penghasilan_lainnya`,`dn`.`kewarganegaraan` AS `kewarganegaraan`,`dpp`.`nama_pendamping` AS `nama_pendamping`,`dpp`.`tanggungan` AS `tanggungan`,`dpp`.`pisah_harta` AS `pisah_harta`,`dpp`.`tempat_lahir` AS `tempat_lahir_p`,`dpp`.`tanggal_lahir` AS `tanggal_lahir_p`,`dpp`.`identitas` AS `jenis_id_p`,`dpp`.`no_identitas` AS `no_id_p`,`dpp`.`masa_identitas` AS `jt_tempo_id_p` from (((`data_pengajuan` `dp` join `data_nasabah` `dn` on((`dn`.`kode_nasabah` = `dp`.`nasabah_kode`))) join `data_pendamping` `dpp` on((`dpp`.`pengajuan_kode` = `dp`.`kode_pengajuan`))) join `data_notifikasi` `dnt` on((`dnt`.`pengajuan_kode` = `dp`.`kode_pengajuan`))) where ((`dn`.`no_cif` is null) and (`dp`.`status` = 'Disetujui'));

-- ----------------------------
-- View structure for send_jaminan
-- ----------------------------
DROP VIEW IF EXISTS `send_jaminan`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `send_jaminan` AS select `dj`.`id` AS `id_jaminan`,date_format(`dp`.`created_at`,'%Y%m%d') AS `tgl_daftar`,`dp`.`kode_pengajuan` AS `kode_pengajuan`,`spk`.`no_spk` AS `no_spk`,`dn`.`no_cif` AS `no_cif`,`dn`.`nama_nasabah` AS `nama_nasabah`,`dn`.`alamat_ktp` AS `alamat`,`dj`.`jenis_agunan_kode` AS `jenis_jaminan_id`,`dja`.`jenis_agunan` AS `jenis_agunan`,`dj`.`jenis_dokumen_kode` AS `jenis_dokumen_id`,`djd`.`jenis_dokumen` AS `jenis_dokumen`,`dj`.`no_dokumen` AS `no_dokumen`,`dj`.`atas_nama` AS `atas_nama`,`dj`.`lokasi` AS `lokasi`,`dj`.`status` AS `status`,`dj`.`catatan` AS `catatan`,`dj`.`kode_dati` AS `dati2`,`dj`.`nilai_taksasi` AS `nilai_taksasi`,`dj`.`nilai_pasar` AS `nilai_pasar`,`dj`.`nilai_likuidasi` AS `nilai_likuidasi`,`dj`.`njop` AS `njop`,`u`.`name` AS `surveyor`,date_format(`dj`.`created_at`,'%Y%m%d') AS `tgl_taksasi`,date_format((curdate() + interval `dp`.`jangka_waktu` month),'%Y%m%d') AS `jatuh_tempo` from (((((((`data_jaminan` `dj` join `data_pengajuan` `dp` on((`dp`.`kode_pengajuan` = `dj`.`pengajuan_kode`))) join `data_nasabah` `dn` on((`dn`.`kode_nasabah` = `dp`.`nasabah_kode`))) join `data_survei` `ds` on((`ds`.`pengajuan_kode` = `dp`.`kode_pengajuan`))) join `data_jenis_agunan` `dja` on((`dja`.`kode` = `dj`.`jenis_agunan_kode`))) join `data_jenis_dokumen` `djd` on((`djd`.`kode` = `dj`.`jenis_dokumen_kode`))) join `data_spk` `spk` on((`spk`.`pengajuan_kode` = `dp`.`kode_pengajuan`))) join `users` `u` on((`u`.`code_user` = `ds`.`surveyor_kode`))) where ((`dn`.`no_cif` is not null) and (`dp`.`status` = 'Disetujui') and (`dj`.`on_current` = '0'));

-- ----------------------------
-- View structure for send_kredit
-- ----------------------------
DROP VIEW IF EXISTS `send_kredit`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `send_kredit` AS select `data_pengajuan`.`id` AS `id_pengajuan`,date_format(`data_pengajuan`.`created_at`,'%Y%m%d') AS `tgl_daftar`,`data_pengajuan`.`kode_pengajuan` AS `kode_pengajuan`,`data_spk`.`no_spk` AS `no_spk`,`data_nasabah`.`no_cif` AS `no_cif`,`data_nasabah`.`nama_nasabah` AS `nama_nasabah`,`data_nasabah`.`alamat_ktp` AS `alamat`,`data_produk`.`no_produk` AS `id_produk`,`data_produk`.`kode_produk` AS `kode_produk`,`data_produk`.`nama_produk` AS `nama_produk`,NULL AS `terkait`,NULL AS `terkait_kesejahteraan`,`data_kantor`.`nbp_marketing` AS `kode_kolektor`,`users`.`kode_surveyor` AS `kode_surveyor`,`data_kantor`.`nbp_kode` AS `kode_wilayah`,`data_kantor`.`kode_kantor` AS `wilayah`,`data_nasabah`.`no_rekening` AS `rekening_payrol`,`data_nasabah`.`no_karyawan` AS `nik`,`data_resort`.`kode_resort` AS `kode_resort`,`data_resort`.`nama_resort` AS `nama_resort`,`data_pengajuan`.`plafon` AS `plafon`,concat(`data_pengajuan`.`suku_bunga`,'.00') AS `rate_bunga`,`rps`.`id` AS `kode_metode`,`rps`.`nama_metode` AS `nama_metode`,`data_pengajuan`.`jangka_waktu` AS `jangka_waktu`,`data_pengajuan`.`b_penalti` AS `rate_penalti`,`data_pengajuan`.`b_denda` AS `rate_denda`,`a_administrasi`.`provisi` AS `biaya_provisi`,`a_administrasi`.`administrasi` AS `biaya_administrasi`,`data_nasabah`.`sandi_bank` AS `sandi_bank`,`a_memorandum`.`bi_sifat_kode` AS `id_sifat`,`a_memorandum`.`bi_penggunaan_kode` AS `id_penggunaan`,`a_memorandum`.`bi_gol_penjamin_kode` AS `id_penjamin`,`a_memorandum`.`by_fiducia` AS `by_fiducia`,`a_memorandum`.`bi_sumber_pelunasan_kode` AS `id_pelunasan`,`a_memorandum`.`bi_jenis_usaha_kode` AS `id_jenis_usaha`,`a_memorandum`.`bi_sek_ekonomi_kode` AS `id_ekonomi`,`a_memorandum`.`bi_sek_ekonomi_slik` AS `id_ekonomi_slik`,`a_memorandum`.`bi_gol_debitur_kode` AS `id_golongan`,`a_memorandum`.`bi_gol_debitur_slik` AS `id_golongan_slik`,`data_pengajuan`.`jangka_bunga` AS `jangka_bunga`,date_format(curdate(),'%Y%m%d') AS `tgl_mulai`,date_format((curdate() + interval `data_pengajuan`.`jangka_bunga` month),'%Y%m%d') AS `tgl_bayar`,date_format((curdate() + interval `data_pengajuan`.`jangka_waktu` month),'%Y%m%d') AS `tgl_akhir`,lpad(dayofmonth(curdate()),2,'0') AS `bayar_setiap` from (((((((((((`data_pengajuan` join `data_nasabah` on((`data_nasabah`.`kode_nasabah` = `data_pengajuan`.`nasabah_kode`))) join `data_produk` on((`data_produk`.`kode_produk` = `data_pengajuan`.`produk_kode`))) join `data_spk` on((`data_spk`.`pengajuan_kode` = `data_pengajuan`.`kode_pengajuan`))) join `data_survei` on((`data_survei`.`pengajuan_kode` = `data_pengajuan`.`kode_pengajuan`))) join `data_kantor` on((`data_kantor`.`kode_kantor` = `data_survei`.`kantor_kode`))) join `users` on((`users`.`code_user` = `data_survei`.`surveyor_kode`))) join `data_metode_rps` on((`data_metode_rps`.`nama_metode` = `data_pengajuan`.`metode_rps`))) left join `a_administrasi` on((`a_administrasi`.`pengajuan_kode` = `data_pengajuan`.`kode_pengajuan`))) left join `a_memorandum` on((`a_memorandum`.`pengajuan_kode` = `data_pengajuan`.`kode_pengajuan`))) left join `data_resort` on((`data_resort`.`kode_resort` = `data_pengajuan`.`resort_kode`))) join `data_metode_rps` `rps` on((`rps`.`nama_metode` = `data_pengajuan`.`metode_rps`))) where ((`data_pengajuan`.`status` = 'Disetujui') and (`data_pengajuan`.`on_current` = '0'));

-- ----------------------------
-- View structure for total_bahan_baku
-- ----------------------------
DROP VIEW IF EXISTS `total_bahan_baku`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `total_bahan_baku` AS select `dn`.`nama_nasabah` AS `nama_nasabah`,`dp`.`kode_pengajuan` AS `kode_pengajuan`,`au`.`kode_usaha` AS `kode_usaha`,sum(`bb`.`total`) AS `total_bahan_baku` from (((`au_lainnya` `au` left join `bu_bahan_baku_lainnya` `bb` on((`bb`.`usaha_kode` = `au`.`kode_usaha`))) join `data_pengajuan` `dp` on((`dp`.`kode_pengajuan` = `au`.`pengajuan_kode`))) join `data_nasabah` `dn` on((`dn`.`kode_nasabah` = `dp`.`nasabah_kode`))) group by `au`.`kode_usaha`;

-- ----------------------------
-- View structure for v_agunan
-- ----------------------------
DROP VIEW IF EXISTS `v_agunan`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_agunan` AS select `dj`.`id` AS `ID`,`dj`.`created_at` AS `TANGGAL`,`dn`.`no_cif` AS `NO_CIF`,`dn`.`kode_nasabah` AS `KODE_NASABAH`,`dn`.`nama_nasabah` AS `NAMA_NASABAH`,`dn`.`alamat_ktp` AS `ALAMAT`,`dj`.`jenis_agunan_kode` AS `KODE_AGUNAN`,`dja`.`jenis_agunan` AS `JENIS_AGUNAN`,`dj`.`jenis_dokumen_kode` AS `KODE_DOKUMEN`,`djd`.`jenis_dokumen` AS `JENIS_DOKUMEN`,`dj`.`no_dokumen` AS `NO_DOKUMEN`,`dj`.`masa_agunan` AS `JTH_TEMPO`,`dj`.`atas_nama` AS `ATAS_NAMA`,`dj`.`lokasi` AS `LOKASI`,`dj`.`status` AS `STATUS`,`dj`.`catatan` AS `CATATAN`,`dj`.`kode_dati` AS `DATI2`,`dj`.`nilai_taksasi` AS `NILAI_TAKSASI`,`dj`.`nilai_pasar` AS `NILAI_PASAR`,`dj`.`nilai_likuidasi` AS `NILAI_LIKUIDASI`,`dj`.`njop` AS `NJOP`,`us`.`name` AS `SURVEYOR`,`dj`.`tgl_taksasi` AS `TGL_TAKSASI`,`dj`.`tgl_pengikatan` AS `TGL_PENGIKATAN` from ((((((`data_jaminan` `dj` join `data_pengajuan` `dp` on((`dp`.`kode_pengajuan` = `dj`.`pengajuan_kode`))) join `data_nasabah` `dn` on((`dn`.`kode_nasabah` = `dp`.`nasabah_kode`))) join `data_jenis_agunan` `dja` on((`dja`.`kode` = `dj`.`jenis_agunan_kode`))) join `data_jenis_dokumen` `djd` on((`djd`.`kode` = `dj`.`jenis_dokumen_kode`))) join `data_survei` `ds` on((`ds`.`pengajuan_kode` = `dp`.`kode_pengajuan`))) join `users` `us` on((`us`.`code_user` = `ds`.`surveyor_kode`)));

-- ----------------------------
-- View structure for v_dati
-- ----------------------------
DROP VIEW IF EXISTS `v_dati`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_dati` AS select `data_dati`.`id` AS `id`,`data_dati`.`kode_dati` AS `kode_dati`,`data_dati`.`nama_dati` AS `nama_dati`,`data_dati`.`kecamatan` AS `kecamatan`,`data_dati`.`kelurahan` AS `kelurahan`,`data_dati`.`kode_pos` AS `kode_pos` from `data_dati`;

-- ----------------------------
-- View structure for v_kabupaten
-- ----------------------------
DROP VIEW IF EXISTS `v_kabupaten`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_kabupaten` AS select `v_dati`.`kode_dati` AS `kode_dati`,`v_dati`.`nama_dati` AS `kabupaten` from (`v_dati` join `data_nasabah`) where (`data_nasabah`.`kode_dati` = `v_dati`.`kode_dati`) group by `v_dati`.`nama_dati` order by `v_dati`.`nama_dati`;

-- ----------------------------
-- View structure for v_kecamatan
-- ----------------------------
DROP VIEW IF EXISTS `v_kecamatan`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_kecamatan` AS select `data_nasabah`.`kecamatan` AS `kecamatan` from `data_nasabah` where (`data_nasabah`.`kecamatan` is not null) group by `data_nasabah`.`kecamatan` order by `data_nasabah`.`kecamatan`;

-- ----------------------------
-- View structure for v_kelurahan
-- ----------------------------
DROP VIEW IF EXISTS `v_kelurahan`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_kelurahan` AS select `data_nasabah`.`kelurahan` AS `kelurahan` from `data_nasabah` where (`data_nasabah`.`kelurahan` is not null) group by `data_nasabah`.`kelurahan` order by `data_nasabah`.`kelurahan`;

-- ----------------------------
-- View structure for v_resort
-- ----------------------------
DROP VIEW IF EXISTS `v_resort`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_resort` AS select `data_resort`.`id` AS `id`,`data_resort`.`kode_resort` AS `kode_resort`,`data_resort`.`nama_resort` AS `nama_resort` from `data_resort`;

-- ----------------------------
-- View structure for v_tabungan
-- ----------------------------
DROP VIEW IF EXISTS `v_tabungan`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_tabungan` AS select `data_tabungan`.`id` AS `id`,`data_tabungan`.`noacc` AS `noacc`,`data_tabungan`.`nocif` AS `nocif`,`data_tabungan`.`fnama` AS `fnama` from `data_tabungan`;

-- ----------------------------
-- View structure for v_users
-- ----------------------------
DROP VIEW IF EXISTS `v_users`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_users` AS select `u`.`id` AS `user_id`,`mr`.`role_id` AS `role_id`,`mr`.`model_id` AS `model_id`,`u`.`name` AS `nama_user`,`r`.`name` AS `role_name`,`u`.`email` AS `email`,`u`.`username` AS `username`,`u`.`code_user` AS `code_user`,`u`.`kantor_kode` AS `kantor_kode`,`u`.`kode_surveyor` AS `kode_surveyor`,`u`.`is_active` AS `is_active` from ((`users` `u` left join `model_has_roles` `mr` on((`u`.`id` = `mr`.`model_id`))) join `roles` `r` on((`mr`.`role_id` = `r`.`id`))) order by `u`.`name`;

-- ----------------------------
-- View structure for v_validasi_pengajuan
-- ----------------------------
DROP VIEW IF EXISTS `v_validasi_pengajuan`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_validasi_pengajuan` AS select `dn`.`nama_nasabah` AS `nama_nasabah`,`dn`.`kode_nasabah` AS `kode_nasabah`,`dp`.`kode_pengajuan` AS `kode_pengajuan`,`dn`.`is_entry` AS `nasabah`,`dp`.`is_entry` AS `pengajuan`,`dpp`.`is_entry` AS `pendamping`,`ds`.`is_entry` AS `survei`,(case when ((`dn`.`is_entry` = 1) and (`dp`.`is_entry` = 1) and (`dpp`.`is_entry` = 1) and (`ds`.`is_entry` = 1)) then 'valid' else 'invalid' end) AS `is_valid` from (((`data_pengajuan` `dp` join `data_nasabah` `dn` on((`dn`.`kode_nasabah` = `dp`.`nasabah_kode`))) join `data_pendamping` `dpp` on((`dpp`.`pengajuan_kode` = `dp`.`kode_pengajuan`))) join `data_survei` `ds` on((`ds`.`pengajuan_kode` = `dp`.`kode_pengajuan`)));

-- ----------------------------
-- View structure for view_dati
-- ----------------------------
DROP VIEW IF EXISTS `view_dati`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `view_dati` AS select `data_dati`.`id` AS `id`,`data_dati`.`kode_dati` AS `kode_dati`,`data_dati`.`nama_dati` AS `nama_dati`,`data_dati`.`kecamatan` AS `kecamatan`,`data_dati`.`kelurahan` AS `kelurahan`,`data_dati`.`kode_pos` AS `kode_pos`,`data_dati`.`created_at` AS `created_at`,`data_dati`.`updated_at` AS `updated_at` from `data_dati`;

-- ----------------------------
-- View structure for view_jaminan
-- ----------------------------
DROP VIEW IF EXISTS `view_jaminan`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `view_jaminan` AS select `data_spk`.`no_spk` AS `no_spk`,`data_jaminan`.`catatan` AS `catatan`,`data_jaminan`.`lokasi` AS `lokasi` from ((`data_spk` join `data_pengajuan` on((`data_pengajuan`.`kode_pengajuan` = `data_spk`.`pengajuan_kode`))) join `data_jaminan` on((`data_jaminan`.`pengajuan_kode` = `data_pengajuan`.`kode_pengajuan`)));

-- ----------------------------
-- View structure for view_penggunaan
-- ----------------------------
DROP VIEW IF EXISTS `view_penggunaan`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `view_penggunaan` AS select `data_nasabah`.`nama_nasabah` AS `nama_nasabah`,`data_nasabah`.`no_telp` AS `nomor_debitur`,`data_nasabah`.`no_telp_darurat` AS `nomor_darurat`,`data_pendamping`.`no_hp` AS `nomor_pendamping`,`data_spk`.`no_spk` AS `no_spk`,`data_pengajuan`.`produk_kode` AS `produk_kode`,`data_pengajuan`.`penggunaan` AS `penggunaan`,`data_pengajuan`.`keterangan` AS `keterangan`,`data_nasabah`.`alamat_ktp` AS `alamat_ktp`,`data_nasabah`.`alamat_sekarang` AS `alamat_sekarang` from (((`data_spk` join `data_pengajuan` on((`data_pengajuan`.`kode_pengajuan` = `data_spk`.`pengajuan_kode`))) join `data_nasabah` on((`data_nasabah`.`kode_nasabah` = `data_pengajuan`.`nasabah_kode`))) join `data_pendamping` on((`data_pendamping`.`pengajuan_kode` = `data_pengajuan`.`kode_pengajuan`)));

-- ----------------------------
-- View structure for view_realisasi
-- ----------------------------
DROP VIEW IF EXISTS `view_realisasi`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `view_realisasi` AS select cast(`spk`.`updated_at` as date) AS `tanggal`,`pengajuan`.`kode_pengajuan` AS `kode_pengajuan`,`pengajuan`.`plafon` AS `plafon`,`spk`.`no_spk` AS `no_spk`,`nasabah`.`tempat_kerja` AS `tempat_kerja`,`nasabah`.`no_karyawan` AS `no_karyawan`,`nasabah`.`no_rekening` AS `no_payrol` from ((`data_pengajuan` `pengajuan` join `data_spk` `spk` on((`spk`.`pengajuan_kode` = `pengajuan`.`kode_pengajuan`))) join `data_nasabah` `nasabah` on((`nasabah`.`kode_nasabah` = `pengajuan`.`nasabah_kode`))) where ((`pengajuan`.`status` = 'Disetujui') and (`spk`.`otorisasi` = 'A')) order by `spk`.`updated_at`;

-- ----------------------------
-- View structure for view_spk
-- ----------------------------
DROP VIEW IF EXISTS `view_spk`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `view_spk` AS select `dp`.`id` AS `id_pengajuan`,date_format(`dp`.`created_at`,'%Y%m%d') AS `tgl_daftar`,`dp`.`kode_pengajuan` AS `kode_pengajuan`,`spk`.`no_spk` AS `no_spk`,`dn`.`no_cif` AS `no_cif`,`dn`.`nama_nasabah` AS `nama_nasabah`,`dn`.`alamat_ktp` AS `alamat`,`dpd`.`no_produk` AS `id_produk`,`dpd`.`kode_produk` AS `kode_produk`,`dpd`.`nama_produk` AS `nama_produk`,`dk`.`nbp_marketing` AS `kode_marketing`,`u`.`kode_surveyor` AS `kode_surveyor`,`dk`.`nbp_kode` AS `kode_wilayah`,`dk`.`kode_kantor` AS `wilayah`,`dn`.`no_rekening` AS `rekening_payrol`,`dn`.`no_karyawan` AS `nik`,`dp`.`resort_kode` AS `kode_resort`,`dp`.`plafon` AS `plafon`,concat(`dp`.`suku_bunga`,'.00') AS `rate_bunga`,`dmr`.`nama_metode` AS `metode`,`dp`.`jangka_waktu` AS `jangka_waktu`,`dp`.`b_penalti` AS `rate_penalti`,`dp`.`b_denda` AS `rate_denda`,`aa`.`provisi` AS `biaya_provisi`,`aa`.`administrasi` AS `biaya_administrasi`,`am`.`bi_sifat_kode` AS `id_sifat`,`am`.`bi_penggunaan_kode` AS `id_penggunaan`,`am`.`bi_gol_penjamin_kode` AS `id_penjamin`,`am`.`by_fiducia` AS `by_fiducia`,`am`.`bi_sumber_pelunasan_kode` AS `id_pelunasan`,`am`.`bi_jenis_usaha_kode` AS `id_jenis_usaha`,`am`.`bi_sek_ekonomi_kode` AS `id_ekonomi`,`am`.`bi_sek_ekonomi_slik` AS `id_ekonomi_slik`,`am`.`bi_gol_debitur_kode` AS `id_golongan`,`am`.`bi_gol_debitur_slik` AS `id_golongan_slik`,`dp`.`jangka_bunga` AS `jangka_bunga`,date_format(coalesce(`spk`.`updated_at`,curdate()),'%Y%m%d') AS `tgl_mulai`,date_format((coalesce(`spk`.`updated_at`,curdate()) + interval `dp`.`jangka_bunga` month),'%Y%m%d') AS `tgl_bayar`,date_format((coalesce(`spk`.`updated_at`,curdate()) + interval `dp`.`jangka_waktu` month),'%Y%m%d') AS `tgl_akhir` from (((((((((`data_pengajuan` `dp` join `data_nasabah` `dn` on((`dn`.`kode_nasabah` = `dp`.`nasabah_kode`))) join `data_produk` `dpd` on((`dpd`.`kode_produk` = `dp`.`produk_kode`))) join `data_spk` `spk` on((`spk`.`pengajuan_kode` = `dp`.`kode_pengajuan`))) join `data_survei` `ds` on((`ds`.`pengajuan_kode` = `dp`.`kode_pengajuan`))) join `data_kantor` `dk` on((`dk`.`kode_kantor` = `ds`.`kantor_kode`))) join `users` `u` on((`u`.`code_user` = `ds`.`surveyor_kode`))) join `data_metode_rps` `dmr` on((`dmr`.`nama_metode` = `dp`.`metode_rps`))) left join `a_administrasi` `aa` on((`aa`.`pengajuan_kode` = `dp`.`kode_pengajuan`))) left join `a_memorandum` `am` on((`am`.`pengajuan_kode` = `dp`.`kode_pengajuan`))) where (`dp`.`status` = 'Disetujui');

-- ----------------------------
-- View structure for view_tabungan
-- ----------------------------
DROP VIEW IF EXISTS `view_tabungan`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `view_tabungan` AS select `data_tabungan`.`id` AS `id`,`data_tabungan`.`noacc` AS `noacc`,`data_tabungan`.`nocif` AS `nocif`,`data_tabungan`.`fnama` AS `fnama`,`data_tabungan`.`created_at` AS `created_at`,`data_tabungan`.`updated_at` AS `updated_at` from `data_tabungan`;

SET FOREIGN_KEY_CHECKS = 1;
