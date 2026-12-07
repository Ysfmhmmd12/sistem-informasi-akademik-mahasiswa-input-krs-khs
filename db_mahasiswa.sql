-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 07 Des 2026 pada 04.16
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_mahasiswa`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `dosen`
--

CREATE TABLE `dosen` (
  `nidn` varchar(20) NOT NULL,
  `nama_dosen` varchar(150) NOT NULL,
  `gelar_depan` varchar(30) DEFAULT NULL,
  `gelar_belakang` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `dosen`
--

INSERT INTO `dosen` (`nidn`, `nama_dosen`, `gelar_depan`, `gelar_belakang`) VALUES
('DEMO-DOSEN-01', 'Dosen Demo 01', NULL, 'S. Kom., M.Kom.'),
('DEMO-DOSEN-02', 'Dosen Demo 02', NULL, NULL),
('DEMO-DOSEN-03', 'Dosen Demo 03', 'Dr.', 'M.Si'),
('DEMO-DOSEN-04', 'Dosen Demo 04', NULL, 'S.Kom., M.Kom'),
('DEMO-DOSEN-05', 'Dosen Demo 05', NULL, 'S.Kom., MMSI.'),
('DEMO-DOSEN-06', 'Dosen Demo 06', NULL, 'S.Kom, M.MSI'),
('DEMO-DOSEN-07', 'Dosen Demo 07', NULL, 'S. KOM., M. KOM.'),
('DEMO-DOSEN-08', 'Dosen Demo 08', NULL, 'S. Kom., M. Kom.');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kelas_kuliah`
--

CREATE TABLE `kelas_kuliah` (
  `id_kelas` int(11) NOT NULL,
  `kode_periode` varchar(10) NOT NULL,
  `kode_mk` varchar(15) NOT NULL,
  `nidn_pengampu` varchar(20) NOT NULL,
  `nama_kelas` varchar(10) NOT NULL,
  `hari` enum('Senin','Selasa','Rabu','Kamis','Jumat','Sabtu') NOT NULL,
  `jam_mulai` time NOT NULL,
  `jam_selesai` time NOT NULL,
  `ruangan` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kelas_kuliah`
--

INSERT INTO `kelas_kuliah` (`id_kelas`, `kode_periode`, `kode_mk`, `nidn_pengampu`, `nama_kelas`, `hari`, `jam_mulai`, `jam_selesai`, `ruangan`) VALUES
(1, '2026', 'DK310', 'DEMO-DOSEN-05', 'A', 'Rabu', '14:00:00', '17:00:00', 'B.3.1'),
(2, '2026', 'FK212', 'DEMO-DOSEN-01', 'A', 'Jumat', '09:00:00', '10:30:00', 'B.3.3'),
(3, '2026', 'GC337', 'DEMO-DOSEN-07', 'A', 'Rabu', '10:00:00', '13:00:00', 'R.4.4'),
(4, '2026', 'IS314', 'DEMO-DOSEN-03', 'A', 'Selasa', '10:00:00', '12:30:00', 'B.3.1'),
(5, '2026', 'IS318', 'DEMO-DOSEN-02', 'A', 'Selasa', '14:00:00', '16:30:00', 'B.3.4'),
(6, '2026', 'IS319', 'DEMO-DOSEN-04', 'A', 'Kamis', '14:00:00', '16:30:00', 'SH.Lab.C'),
(7, '2026', 'IS325', 'DEMO-DOSEN-06', 'A', 'Sabtu', '13:00:00', '15:30:00', 'B.3.3');

-- --------------------------------------------------------

--
-- Struktur dari tabel `khs_rekap`
--

CREATE TABLE `khs_rekap` (
  `id_rekap` int(11) NOT NULL,
  `nim` varchar(20) NOT NULL,
  `kode_periode` varchar(10) NOT NULL,
  `total_sks_semester` tinyint(3) UNSIGNED DEFAULT 0,
  `total_bobot_semester` decimal(6,2) DEFAULT 0.00,
  `ips` decimal(3,2) DEFAULT NULL,
  `sks_lulus_kumulatif` smallint(5) UNSIGNED DEFAULT 0,
  `ipk_lulus` decimal(3,2) DEFAULT 0.00,
  `total_sks_kumulatif` smallint(5) UNSIGNED DEFAULT 0,
  `ipk_total` decimal(3,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `khs_rekap`
--

INSERT INTO `khs_rekap` (`id_rekap`, `nim`, `kode_periode`, `total_sks_semester`, `total_bobot_semester`, `ips`, `sks_lulus_kumulatif`, `ipk_lulus`, `total_sks_kumulatif`, `ipk_total`) VALUES
(1, 'MHS-DEMO-004', '2026', 20, 0.00, NULL, 117, 3.78, 117, 3.78);

-- --------------------------------------------------------

--
-- Struktur dari tabel `krs_detail`
--

CREATE TABLE `krs_detail` (
  `id_krs_detail` int(11) NOT NULL,
  `id_krs` int(11) NOT NULL,
  `id_kelas` int(11) NOT NULL,
  `status_kuesioner` tinyint(1) DEFAULT 0,
  `nilai_angka` decimal(5,2) DEFAULT NULL,
  `nilai_huruf` varchar(2) DEFAULT NULL,
  `nilai_mutu` decimal(3,2) DEFAULT NULL,
  `bobot` decimal(5,2) DEFAULT NULL,
  `keterangan` enum('Lulus','Tidak Lulus','Belum Dinilai') DEFAULT 'Belum Dinilai',
  `masuk_transkrip` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `krs_detail`
--

INSERT INTO `krs_detail` (`id_krs_detail`, `id_krs`, `id_kelas`, `status_kuesioner`, `nilai_angka`, `nilai_huruf`, `nilai_mutu`, `bobot`, `keterangan`, `masuk_transkrip`) VALUES
(1, 1, 1, 0, NULL, NULL, NULL, 0.00, 'Belum Dinilai', 0),
(2, 1, 2, 0, NULL, NULL, NULL, 0.00, 'Belum Dinilai', 0),
(3, 1, 3, 0, NULL, NULL, NULL, 0.00, 'Belum Dinilai', 0),
(4, 1, 4, 0, NULL, NULL, NULL, 0.00, 'Belum Dinilai', 0),
(5, 1, 5, 0, NULL, NULL, NULL, 0.00, 'Belum Dinilai', 0),
(6, 1, 6, 0, NULL, NULL, NULL, 0.00, 'Belum Dinilai', 0),
(7, 1, 7, 0, NULL, NULL, NULL, 0.00, 'Belum Dinilai', 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `krs_header`
--

CREATE TABLE `krs_header` (
  `id_krs` int(11) NOT NULL,
  `nim` varchar(20) NOT NULL,
  `kode_periode` varchar(10) NOT NULL,
  `semester_tempuh` tinyint(3) UNSIGNED NOT NULL,
  `batas_sks` tinyint(3) UNSIGNED DEFAULT 24,
  `total_sks_diambil` tinyint(3) UNSIGNED DEFAULT 0,
  `status_validasi` enum('Draft','Diajukan','Divalidasi','Ditolak') DEFAULT 'Draft',
  `tanggal_validasi` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `krs_header`
--

INSERT INTO `krs_header` (`id_krs`, `nim`, `kode_periode`, `semester_tempuh`, `batas_sks`, `total_sks_diambil`, `status_validasi`, `tanggal_validasi`) VALUES
(1, 'MHS-DEMO-004', '2026', 7, 24, 20, 'Divalidasi', '2026-12-07 09:48:14');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kurikulum`
--

CREATE TABLE `kurikulum` (
  `id_kurikulum` int(11) NOT NULL,
  `kode_prodi` varchar(10) NOT NULL,
  `tahun_kurikulum` year(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kurikulum`
--

INSERT INTO `kurikulum` (`id_kurikulum`, `kode_prodi`, `tahun_kurikulum`) VALUES
(1, 'SI', '2020');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `nim` varchar(20) NOT NULL,
  `nama_mahasiswa` varchar(150) NOT NULL,
  `kelas_prodi` varchar(100) NOT NULL,
  `kode_prodi` varchar(10) NOT NULL,
  `id_kurikulum` int(11) NOT NULL,
  `nidn_pa` varchar(20) NOT NULL,
  `angkatan` year(4) NOT NULL,
  `status_mahasiswa` enum('Aktif','Cuti','Non-Aktif','Lulus','Keluar') DEFAULT 'Aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `mahasiswa`
--

INSERT INTO `mahasiswa` (`nim`, `nama_mahasiswa`, `kelas_prodi`, `kode_prodi`, `id_kurikulum`, `nidn_pa`, `angkatan`, `status_mahasiswa`) VALUES
('MHS-DEMO-001', 'Mahasiswa Demo 01', 'Sistem Informasi - A', 'SI', 1, 'DEMO-DOSEN-08', '2023', 'Aktif'),
('MHS-DEMO-002', 'Mahasiswa Demo 02', 'Sistem Informasi - A', 'SI', 1, 'DEMO-DOSEN-08', '2023', 'Aktif'),
('MHS-DEMO-003', 'Mahasiswa Demo 03', 'Sistem Informasi - A', 'SI', 1, 'DEMO-DOSEN-08', '2023', 'Aktif'),
('MHS-DEMO-004', 'Mahasiswa Demo 04', 'Sistem Informasi - A', 'SI', 1, 'DEMO-DOSEN-08', '2023', 'Aktif');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mata_kuliah`
--

CREATE TABLE `mata_kuliah` (
  `kode_mk` varchar(15) NOT NULL,
  `id_kurikulum` int(11) NOT NULL,
  `nama_mk` varchar(150) NOT NULL,
  `sks` tinyint(3) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `mata_kuliah`
--

INSERT INTO `mata_kuliah` (`kode_mk`, `id_kurikulum`, `nama_mk`, `sks`) VALUES
('DK310', 1, 'TI SERVICE MANAGEMENT', 3),
('FK212', 1, 'PROJECT PROPOSAL AND SEMINAR', 2),
('GC337', 1, 'SOCIAL RESPONSIBILITY', 3),
('IS314', 1, 'IS INNOVATION AND NEW TECHNOLOGIES', 3),
('IS318', 1, 'IS/IT AUDIT AND GOVERNANCE', 3),
('IS319', 1, 'COLLABORATIVE COMPUTING', 3),
('IS325', 1, 'INFORMATION SECURITY MANAGEMENT SYSTEM', 3);

-- --------------------------------------------------------

--
-- Struktur dari tabel `periode_akademik`
--

CREATE TABLE `periode_akademik` (
  `kode_periode` varchar(10) NOT NULL,
  `nama_periode` varchar(50) NOT NULL,
  `batas_sks_default` tinyint(3) UNSIGNED DEFAULT 24
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `periode_akademik`
--

INSERT INTO `periode_akademik` (`kode_periode`, `nama_periode`, `batas_sks_default`) VALUES
('2026', 'Periode 2026', 24);

-- --------------------------------------------------------

--
-- Struktur dari tabel `program_studi`
--

CREATE TABLE `program_studi` (
  `kode_prodi` varchar(10) NOT NULL,
  `nama_prodi` varchar(100) NOT NULL,
  `jenjang` enum('D3','S1','S2') DEFAULT 'S1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `program_studi`
--

INSERT INTO `program_studi` (`kode_prodi`, `nama_prodi`, `jenjang`) VALUES
('SI', 'Sistem Informasi', 'S1');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `dosen`
--
ALTER TABLE `dosen`
  ADD PRIMARY KEY (`nidn`);

--
-- Indeks untuk tabel `kelas_kuliah`
--
ALTER TABLE `kelas_kuliah`
  ADD PRIMARY KEY (`id_kelas`),
  ADD KEY `kode_periode` (`kode_periode`),
  ADD KEY `kode_mk` (`kode_mk`),
  ADD KEY `nidn_pengampu` (`nidn_pengampu`);

--
-- Indeks untuk tabel `khs_rekap`
--
ALTER TABLE `khs_rekap`
  ADD PRIMARY KEY (`id_rekap`),
  ADD UNIQUE KEY `uq_rekap_mhs_periode` (`nim`,`kode_periode`),
  ADD KEY `kode_periode` (`kode_periode`);

--
-- Indeks untuk tabel `krs_detail`
--
ALTER TABLE `krs_detail`
  ADD PRIMARY KEY (`id_krs_detail`),
  ADD UNIQUE KEY `uq_krs_kelas` (`id_krs`,`id_kelas`),
  ADD KEY `id_kelas` (`id_kelas`);

--
-- Indeks untuk tabel `krs_header`
--
ALTER TABLE `krs_header`
  ADD PRIMARY KEY (`id_krs`),
  ADD UNIQUE KEY `uq_krs_mhs_periode` (`nim`,`kode_periode`),
  ADD KEY `kode_periode` (`kode_periode`);

--
-- Indeks untuk tabel `kurikulum`
--
ALTER TABLE `kurikulum`
  ADD PRIMARY KEY (`id_kurikulum`),
  ADD KEY `kode_prodi` (`kode_prodi`);

--
-- Indeks untuk tabel `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`nim`),
  ADD UNIQUE KEY `uq_mahasiswa_nama` (`nama_mahasiswa`),
  ADD KEY `idx_mahasiswa_kelas_prodi` (`kelas_prodi`),
  ADD KEY `kode_prodi` (`kode_prodi`),
  ADD KEY `id_kurikulum` (`id_kurikulum`),
  ADD KEY `nidn_pa` (`nidn_pa`);

--
-- Indeks untuk tabel `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  ADD PRIMARY KEY (`kode_mk`),
  ADD KEY `id_kurikulum` (`id_kurikulum`);

--
-- Indeks untuk tabel `periode_akademik`
--
ALTER TABLE `periode_akademik`
  ADD PRIMARY KEY (`kode_periode`);

--
-- Indeks untuk tabel `program_studi`
--
ALTER TABLE `program_studi`
  ADD PRIMARY KEY (`kode_prodi`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `kelas_kuliah`
--
ALTER TABLE `kelas_kuliah`
  MODIFY `id_kelas` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `khs_rekap`
--
ALTER TABLE `khs_rekap`
  MODIFY `id_rekap` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `krs_detail`
--
ALTER TABLE `krs_detail`
  MODIFY `id_krs_detail` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `krs_header`
--
ALTER TABLE `krs_header`
  MODIFY `id_krs` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `kurikulum`
--
ALTER TABLE `kurikulum`
  MODIFY `id_kurikulum` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `kelas_kuliah`
--
ALTER TABLE `kelas_kuliah`
  ADD CONSTRAINT `kelas_kuliah_ibfk_1` FOREIGN KEY (`kode_periode`) REFERENCES `periode_akademik` (`kode_periode`),
  ADD CONSTRAINT `kelas_kuliah_ibfk_2` FOREIGN KEY (`kode_mk`) REFERENCES `mata_kuliah` (`kode_mk`),
  ADD CONSTRAINT `kelas_kuliah_ibfk_3` FOREIGN KEY (`nidn_pengampu`) REFERENCES `dosen` (`nidn`);

--
-- Ketidakleluasaan untuk tabel `khs_rekap`
--
ALTER TABLE `khs_rekap`
  ADD CONSTRAINT `khs_rekap_ibfk_1` FOREIGN KEY (`nim`) REFERENCES `mahasiswa` (`nim`),
  ADD CONSTRAINT `khs_rekap_ibfk_2` FOREIGN KEY (`kode_periode`) REFERENCES `periode_akademik` (`kode_periode`);

--
-- Ketidakleluasaan untuk tabel `krs_detail`
--
ALTER TABLE `krs_detail`
  ADD CONSTRAINT `krs_detail_ibfk_1` FOREIGN KEY (`id_krs`) REFERENCES `krs_header` (`id_krs`) ON DELETE CASCADE,
  ADD CONSTRAINT `krs_detail_ibfk_2` FOREIGN KEY (`id_kelas`) REFERENCES `kelas_kuliah` (`id_kelas`);

--
-- Ketidakleluasaan untuk tabel `krs_header`
--
ALTER TABLE `krs_header`
  ADD CONSTRAINT `krs_header_ibfk_1` FOREIGN KEY (`nim`) REFERENCES `mahasiswa` (`nim`),
  ADD CONSTRAINT `krs_header_ibfk_2` FOREIGN KEY (`kode_periode`) REFERENCES `periode_akademik` (`kode_periode`);

--
-- Ketidakleluasaan untuk tabel `kurikulum`
--
ALTER TABLE `kurikulum`
  ADD CONSTRAINT `kurikulum_ibfk_1` FOREIGN KEY (`kode_prodi`) REFERENCES `program_studi` (`kode_prodi`);

--
-- Ketidakleluasaan untuk tabel `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD CONSTRAINT `mahasiswa_ibfk_1` FOREIGN KEY (`kode_prodi`) REFERENCES `program_studi` (`kode_prodi`),
  ADD CONSTRAINT `mahasiswa_ibfk_2` FOREIGN KEY (`id_kurikulum`) REFERENCES `kurikulum` (`id_kurikulum`),
  ADD CONSTRAINT `mahasiswa_ibfk_3` FOREIGN KEY (`nidn_pa`) REFERENCES `dosen` (`nidn`);

--
-- Ketidakleluasaan untuk tabel `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  ADD CONSTRAINT `mata_kuliah_ibfk_1` FOREIGN KEY (`id_kurikulum`) REFERENCES `kurikulum` (`id_kurikulum`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
