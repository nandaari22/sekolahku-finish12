-- ==========================================================================
-- Sistem Kelas Sekolah Digital (RuangKelas) - Complete Live SQL Dump
-- Synchronized on 2026-12-21T04:53:00Z
-- Updates: Absensi Hari Ini form, Raport-Semester Peringkat Global
--          (menu: raport-semester-peringkat-global), Analisis TKA Peringkat Global
-- Target: MySQL / MariaDB / phpMyAdmin (PHP 8.0+)
-- Target Database Name: sekolahku
-- ==========================================================================

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` varchar(64) NOT NULL,
  `username` varchar(64) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(128) NOT NULL,
  `role` varchar(32) NOT NULL,
  `student_id` varchar(64) DEFAULT NULL,
  `class_id` varchar(64) DEFAULT NULL,
  `lock_login_selection` tinyint(1) NOT NULL DEFAULT 0,
  `allowed_menus` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `users` (`id`, `username`, `password`, `name`, `role`, `student_id`, `class_id`, `lock_login_selection`, `allowed_menus`) VALUES ('usr-1', 'admin', 'admin', 'Administrator Sistem', 'admin', NULL, NULL, 0, NULL);
INSERT INTO `users` (`id`, `username`, `password`, `name`, `role`, `student_id`, `class_id`, `lock_login_selection`, `allowed_menus`) VALUES ('usr-2', 'guru', 'guru123', 'Ahmad Fauzi, M.Si.', 'guru', NULL, NULL, 0, '["dashboard","penilaian","curhat","kedisiplinan-point","raport-sts-nilai"]');
INSERT INTO `users` (`id`, `username`, `password`, `name`, `role`, `student_id`, `class_id`, `lock_login_selection`, `allowed_menus`) VALUES ('usr-4', 'sekretaris', 'sekretaris123', 'Sekretaris Kelas', 'sekretaris', NULL, NULL, 0, '["dashboard","siswa","absensi-ketidakhadiran","kedisiplinan-point","materi"]');

DROP TABLE IF EXISTS `classes`;
CREATE TABLE `classes` (
  `id` varchar(64) NOT NULL,
  `name` varchar(64) NOT NULL,
  `grade_level` varchar(32) NOT NULL,
  `homeroom_teacher` varchar(128) DEFAULT NULL,
  `academic_year` varchar(32) NOT NULL,
  `capacity` int(11) NOT NULL DEFAULT 32,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `classes` (`id`, `name`, `grade_level`, `homeroom_teacher`, `academic_year`, `capacity`) VALUES ('cls-xa', 'X-A Merdeka', 'Kelas X', 'Dra. Ratna Sari Dewi, M.Pd.', '2026/2027', 32);
INSERT INTO `classes` (`id`, `name`, `grade_level`, `homeroom_teacher`, `academic_year`, `capacity`) VALUES ('cls-xb', 'X-B Merdeka', 'Kelas X', 'Budi Santoso, S.Pd.', '2026/2027', 32);
INSERT INTO `classes` (`id`, `name`, `grade_level`, `homeroom_teacher`, `academic_year`, `capacity`) VALUES ('cls-xi1', 'XI-IPA 1', 'Kelas XI', 'Ahmad Fauzi, M.Si.', '2026/2027', 30);

DROP TABLE IF EXISTS `homeroom_teachers`;
CREATE TABLE `homeroom_teachers` (
  `id` varchar(64) NOT NULL,
  `nip` varchar(64) DEFAULT NULL,
  `name` varchar(128) NOT NULL,
  `subject_specialty` varchar(128) DEFAULT NULL,
  `phone` varchar(32) DEFAULT NULL,
  `email` varchar(128) DEFAULT NULL,
  `class_id` varchar(64) NOT NULL,
  `status` varchar(32) NOT NULL DEFAULT 'Aktif',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `homeroom_teachers` (`id`, `nip`, `name`, `subject_specialty`, `phone`, `email`, `class_id`, `status`) VALUES ('wk-01', '198204152008012011', 'Dra. Ratna Sari Dewi, M.Pd.', 'Matematika', '0812-2201-4401', 'ratna.dewi@ruangkelas.sch.id', 'cls-xa', 'Aktif');
INSERT INTO `homeroom_teachers` (`id`, `nip`, `name`, `subject_specialty`, `phone`, `email`, `class_id`, `status`) VALUES ('wk-02', '198609212010011008', 'Budi Santoso, S.Pd.', 'Bahasa Indonesia', '0813-3302-5502', 'budi.santoso@ruangkelas.sch.id', 'cls-xb', 'Aktif');
INSERT INTO `homeroom_teachers` (`id`, `nip`, `name`, `subject_specialty`, `phone`, `email`, `class_id`, `status`) VALUES ('wk-03', '198401102009021004', 'Ahmad Fauzi, M.Si.', 'IPA Terpadu', '0856-4403-6603', 'ahmad.fauzi@ruangkelas.sch.id', 'cls-xi1', 'Aktif');

DROP TABLE IF EXISTS `students`;
CREATE TABLE `students` (
  `id` varchar(64) NOT NULL,
  `nis` varchar(32) NOT NULL,
  `nisn` varchar(32) DEFAULT NULL,
  `name` varchar(128) NOT NULL,
  `class_id` varchar(64) NOT NULL,
  `gender` enum('L','P') NOT NULL,
  `parent_phone` varchar(64) DEFAULT '-',
  `status` varchar(32) NOT NULL DEFAULT 'Aktif',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `students` (`id`, `nis`, `nisn`, `name`, `class_id`, `gender`, `parent_phone`, `status`) VALUES ('stu-01', '20261001', '', 'Aisyah Putri Maharani', 'cls-xa', 'P', '0812-3456-7801', 'Aktif');
INSERT INTO `students` (`id`, `nis`, `nisn`, `name`, `class_id`, `gender`, `parent_phone`, `status`) VALUES ('stu-02', '20261002', '', 'Bagas Pratama Wijaya', 'cls-xa', 'L', '0812-3456-7802', 'Aktif');
INSERT INTO `students` (`id`, `nis`, `nisn`, `name`, `class_id`, `gender`, `parent_phone`, `status`) VALUES ('stu-03', '20261003', '', 'Citra Lestari Handayani', 'cls-xa', 'P', '0812-3456-7803', 'Aktif');
INSERT INTO `students` (`id`, `nis`, `nisn`, `name`, `class_id`, `gender`, `parent_phone`, `status`) VALUES ('stu-04', '20261004', '', 'Dimas Aditya Nugroho', 'cls-xa', 'L', '0812-3456-7804', 'Aktif');
INSERT INTO `students` (`id`, `nis`, `nisn`, `name`, `class_id`, `gender`, `parent_phone`, `status`) VALUES ('stu-05', '20261005', '', 'Eka Rahmawati', 'cls-xa', 'P', '0812-3456-7805', 'Aktif');
INSERT INTO `students` (`id`, `nis`, `nisn`, `name`, `class_id`, `gender`, `parent_phone`, `status`) VALUES ('stu-06', '20261006', '', 'Fajar Ramadhan', 'cls-xa', 'L', '0812-3456-7806', 'Aktif');
INSERT INTO `students` (`id`, `nis`, `nisn`, `name`, `class_id`, `gender`, `parent_phone`, `status`) VALUES ('stu-07', '20261007', '', 'Gita Puspita Sari', 'cls-xa', 'P', '0812-3456-7807', 'Aktif');
INSERT INTO `students` (`id`, `nis`, `nisn`, `name`, `class_id`, `gender`, `parent_phone`, `status`) VALUES ('stu-08', '20261008', '', 'Hendra Kusuma', 'cls-xa', 'L', '0812-3456-7808', 'Aktif');
INSERT INTO `students` (`id`, `nis`, `nisn`, `name`, `class_id`, `gender`, `parent_phone`, `status`) VALUES ('stu-09', '20261009', '', 'Intan Permata', 'cls-xb', 'P', '0813-4455-8801', 'Aktif');
INSERT INTO `students` (`id`, `nis`, `nisn`, `name`, `class_id`, `gender`, `parent_phone`, `status`) VALUES ('stu-10', '20261010', '', 'Joko Susilo', 'cls-xb', 'L', '0813-4455-8802', 'Aktif');
INSERT INTO `students` (`id`, `nis`, `nisn`, `name`, `class_id`, `gender`, `parent_phone`, `status`) VALUES ('stu-11', '20261011', '', 'Kartika Ayuningtyas', 'cls-xb', 'P', '0813-4455-8803', 'Aktif');
INSERT INTO `students` (`id`, `nis`, `nisn`, `name`, `class_id`, `gender`, `parent_phone`, `status`) VALUES ('stu-12', '20261012', '', 'Lutfi Hakim', 'cls-xb', 'L', '0813-4455-8804', 'Aktif');
INSERT INTO `students` (`id`, `nis`, `nisn`, `name`, `class_id`, `gender`, `parent_phone`, `status`) VALUES ('stu-13', '20261013', '', 'Mutiara Azzahra', 'cls-xb', 'P', '0813-4455-8805', 'Aktif');
INSERT INTO `students` (`id`, `nis`, `nisn`, `name`, `class_id`, `gender`, `parent_phone`, `status`) VALUES ('stu-14', '20252001', '', 'Nadia Safitri', 'cls-xi1', 'P', '0856-7788-9901', 'Aktif');
INSERT INTO `students` (`id`, `nis`, `nisn`, `name`, `class_id`, `gender`, `parent_phone`, `status`) VALUES ('stu-15', '20252002', '', 'Oki Setiawan', 'cls-xi1', 'L', '0856-7788-9902', 'Aktif');
INSERT INTO `students` (`id`, `nis`, `nisn`, `name`, `class_id`, `gender`, `parent_phone`, `status`) VALUES ('stu-16', '20252003', '', 'Putri Wulandari', 'cls-xi1', 'P', '0856-7788-9903', 'Aktif');
INSERT INTO `students` (`id`, `nis`, `nisn`, `name`, `class_id`, `gender`, `parent_phone`, `status`) VALUES ('stu-17', '20252004', '', 'Rizky Maulana', 'cls-xi1', 'L', '0856-7788-9904', 'Aktif');
INSERT INTO `students` (`id`, `nis`, `nisn`, `name`, `class_id`, `gender`, `parent_phone`, `status`) VALUES ('stu-18', '20252005', '', 'Salsa Bila Khairunnisa', 'cls-xi1', 'P', '0856-7788-9905', 'Aktif');

DROP TABLE IF EXISTS `subject_items`;
CREATE TABLE `subject_items` (
  `id` varchar(64) NOT NULL,
  `code` varchar(32) NOT NULL,
  `name` varchar(128) NOT NULL,
  `subject_group` varchar(64) NOT NULL DEFAULT 'Umum',
  `kkm` int(11) NOT NULL DEFAULT 75,
  `hours_per_week` int(11) NOT NULL DEFAULT 2,
  `teacher_name` varchar(128) DEFAULT NULL,
  `status` varchar(32) NOT NULL DEFAULT 'Aktif',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `subject_items` (`id`, `code`, `name`, `subject_group`, `kkm`, `hours_per_week`, `teacher_name`, `status`) VALUES ('sub-01', 'MAT-01', 'Matematika', 'MIPA & Teknologi', 75, 4, 'Dra. Ratna Sari Dewi, M.Pd.', 'Aktif');
INSERT INTO `subject_items` (`id`, `code`, `name`, `subject_group`, `kkm`, `hours_per_week`, `teacher_name`, `status`) VALUES ('sub-02', 'BIN-02', 'Bahasa Indonesia', 'Bahasa & Sastra', 75, 4, 'Budi Santoso, S.Pd.', 'Aktif');
INSERT INTO `subject_items` (`id`, `code`, `name`, `subject_group`, `kkm`, `hours_per_week`, `teacher_name`, `status`) VALUES ('sub-03', 'IPA-03', 'IPA Terpadu', 'MIPA & Teknologi', 75, 4, 'Ahmad Fauzi, M.Si.', 'Aktif');
INSERT INTO `subject_items` (`id`, `code`, `name`, `subject_group`, `kkm`, `hours_per_week`, `teacher_name`, `status`) VALUES ('sub-04', 'BIG-04', 'Bahasa Inggris', 'Bahasa & Sastra', 75, 3, 'Siti Nurhaliza, S.Pd.', 'Aktif');
INSERT INTO `subject_items` (`id`, `code`, `name`, `subject_group`, `kkm`, `hours_per_week`, `teacher_name`, `status`) VALUES ('sub-05', 'INF-05', 'Informatika', 'MIPA & Teknologi', 75, 3, 'Ahmad Fauzi, M.Si.', 'Aktif');

DROP TABLE IF EXISTS `grades`;
CREATE TABLE `grades` (
  `id` varchar(64) NOT NULL,
  `student_id` varchar(64) NOT NULL,
  `class_id` varchar(64) NOT NULL,
  `subject` varchar(128) NOT NULL,
  `tugas_json` text DEFAULT NULL,
  `ph_json` text DEFAULT NULL,
  `sts` int(11) DEFAULT NULL,
  `sas` int(11) DEFAULT NULL,
  `karakter_json` text DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `grades` (`id`, `student_id`, `class_id`, `subject`, `tugas_json`, `ph_json`, `sts`, `sas`, `karakter_json`, `updated_at`) VALUES ('cls-xa__Matematika__stu-01', 'stu-01', 'cls-xa', 'Matematika', '[88,90,86,92,91,89,94]', '[85,88,84,90,87,91]', 82, 86, '[90,92,89]', '2026-12-07 15:44:23');
INSERT INTO `grades` (`id`, `student_id`, `class_id`, `subject`, `tugas_json`, `ph_json`, `sts`, `sas`, `karakter_json`, `updated_at`) VALUES ('cls-xa__Matematika__stu-02', 'stu-02', 'cls-xa', 'Matematika', '[78,80,76,82,79,81,84]', '[74,76,72,78,75,79]', 64, 68, '[84,86,85]', '2026-12-07 15:44:23');
INSERT INTO `grades` (`id`, `student_id`, `class_id`, `subject`, `tugas_json`, `ph_json`, `sts`, `sas`, `karakter_json`, `updated_at`) VALUES ('cls-xa__Matematika__stu-03', 'stu-03', 'cls-xa', 'Matematika', '[92,94,90,95,93,91,96]', '[90,92,89,93,91,94]', 88, 91, '[94,93,95]', '2026-12-07 15:44:23');
INSERT INTO `grades` (`id`, `student_id`, `class_id`, `subject`, `tugas_json`, `ph_json`, `sts`, `sas`, `karakter_json`, `updated_at`) VALUES ('cls-xa__Matematika__stu-04', 'stu-04', 'cls-xa', 'Matematika', '[72,75,70,76,74,78,75]', '[68,70,65,72,71,74]', 54, 58, '[80,82,79]', '2026-12-07 15:44:23');
INSERT INTO `grades` (`id`, `student_id`, `class_id`, `subject`, `tugas_json`, `ph_json`, `sts`, `sas`, `karakter_json`, `updated_at`) VALUES ('cls-xa__Matematika__stu-05', 'stu-05', 'cls-xa', 'Matematika', '[84,86,85,88,87,85,89]', '[80,82,81,84,83,85]', 76, 79, '[88,87,90]', '2026-12-07 15:44:23');
INSERT INTO `grades` (`id`, `student_id`, `class_id`, `subject`, `tugas_json`, `ph_json`, `sts`, `sas`, `karakter_json`, `updated_at`) VALUES ('cls-xa__Matematika__stu-06', 'stu-06', 'cls-xa', 'Matematika', '[68,72,70,74,71,73,75]', '[64,68,66,70,69,71]', 48, 52, '[78,80,77]', '2026-12-07 15:44:23');
INSERT INTO `grades` (`id`, `student_id`, `class_id`, `subject`, `tugas_json`, `ph_json`, `sts`, `sas`, `karakter_json`, `updated_at`) VALUES ('cls-xa__Matematika__stu-07', 'stu-07', 'cls-xa', 'Matematika', '[86,85,88,87,89,90,88]', '[82,84,85,86,84,87]', 78, 82, '[89,90,88]', '2026-12-07 15:44:23');
INSERT INTO `grades` (`id`, `student_id`, `class_id`, `subject`, `tugas_json`, `ph_json`, `sts`, `sas`, `karakter_json`, `updated_at`) VALUES ('cls-xa__Matematika__stu-08', 'stu-08', 'cls-xa', 'Matematika', '[80,82,79,83,81,84,82]', '[77,75,79,80,78,81]', 70, 74, '[85,84,86]', '2026-12-07 15:44:23');

DROP TABLE IF EXISTS `katrol_configs`;
CREATE TABLE `katrol_configs` (
  `id` varchar(64) NOT NULL,
  `class_id` varchar(64) NOT NULL,
  `subject` varchar(128) NOT NULL,
  `sts_min` int(11) NOT NULL DEFAULT 75,
  `sts_max` int(11) NOT NULL DEFAULT 95,
  `sas_min` int(11) NOT NULL DEFAULT 75,
  `sas_max` int(11) NOT NULL DEFAULT 96,
  `scale_base` varchar(32) NOT NULL DEFAULT 'class',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `katrol_configs` (`id`, `class_id`, `subject`, `sts_min`, `sts_max`, `sas_min`, `sas_max`, `scale_base`) VALUES ('cls-xa__Matematika', 'cls-xa', 'Matematika', 75, 95, 76, 96, 'class');

DROP TABLE IF EXISTS `materials`;
CREATE TABLE `materials` (
  `id` varchar(64) NOT NULL,
  `title` varchar(255) NOT NULL,
  `subject` varchar(128) NOT NULL,
  `class_id` varchar(255) NOT NULL,
  `target_class_ids` text DEFAULT NULL,
  `type` varchar(64) NOT NULL,
  `summary` text DEFAULT NULL,
  `content` longtext DEFAULT NULL,
  `resource_url` text DEFAULT NULL,
  `cover_image` text DEFAULT NULL,
  `author_name` varchar(128) DEFAULT NULL,
  `published_at` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `materials` (`id`, `title`, `subject`, `class_id`, `target_class_ids`, `type`, `summary`, `content`, `resource_url`, `cover_image`, `author_name`, `published_at`) VALUES ('mat-01', 'Persamaan Linear Dua Variabel & Grafik Koordinat', 'Matematika', 'cls-xa', '["cls-xa"]', 'Modul', 'Panduan lengkap menyelesaikan SPLDV dengan metode eliminasi, substitusi, dan interpretasi grafik Kartesius beserta latihan soal.', 'Materi Pertemuan 1–3 Semester Genap:\n\n1. Konsep Dasar SPLDV: Bentuk umum ax + by = c dengan dua variabel berpangkat satu.\n2. Metode Grafik: Menentukan titik potong dua garis lurus pada bidang koordinat.\n3. Metode Substitusi & Eliminasi: Langkah sistematis menyederhanakan persamaan untuk memperoleh himpunan penyelesaian.\n\nLatihan Mandiri: Kerjakan 5 soal studi kasus pada halaman akhir sebelum Penilaian Harian 4.', 'https://belajar.kemdikbud.go.id', '/assets/images/materi_matematika_geometri_1796616998646.jpg', 'Dra. Ratna Sari Dewi, M.Pd.', '2026-12-06');
INSERT INTO `materials` (`id`, `title`, `subject`, `class_id`, `target_class_ids`, `type`, `summary`, `content`, `resource_url`, `cover_image`, `author_name`, `published_at`) VALUES ('mat-02', 'Struktur Sel Tumbuhan, Klorofil & Ekosistem', 'IPA Terpadu', 'ALL', '["ALL"]', 'Ringkasan', 'Ringkasan anatomi jaringan daun, proses fotosintesis pada tingkat molekuler, serta interaksi biotik-abiotik.', 'Pokok Bahasan Biologi Terpadu:\n\n• Jaringan Epidermis & Mesofil: Peran stomata dalam pertukaran gas CO2 dan O2.\n• Reaksi Terang & Siklus Calvin: Konversi energi cahaya menjadi energi kimia pada kloroplas.\n• Rantai Makanan & Jaring Ekosistem: Aliran energi antar tingkat trofik.\n\nSiapkan laporan pengamatan mikroskop sederhana untuk dikumpulkan pada Tugas 5.', 'https://rumah.belajar.go.id', '/assets/images/materi_sains_ekosistem_1796617000659.jpg', 'Ahmad Fauzi, M.Si.', '2026-12-05');
INSERT INTO `materials` (`id`, `title`, `subject`, `class_id`, `target_class_ids`, `type`, `summary`, `content`, `resource_url`, `cover_image`, `author_name`, `published_at`) VALUES ('mat-03', 'Kaidah Kebahasaan Teks Argumentasi & Resensi Buku', 'Bahasa Indonesia', 'cls-xb', '["cls-xb"]', 'Modul', 'Struktur paragraf deduktif-induktif, penggunaan konjungsi kausalitas, dan teknik menyusun kritik sastra yang objektif.', 'Panduan Literasi & Penulisan Akademik:\n\n1. Membedakan fakta empiris dan opini argumentatif dalam tajuk rencana.\n2. Menggunakan kalimat efektif serta ejaan PUEBI/EYD V yang tepat.\n3. Kerangka Resensi: Identitas karya, sinopsis ringkas, analisis keunggulan/kelemahan, dan rekomendasi pembaca.', 'https://badanbahasa.kemdikbud.go.id', '/assets/images/materi_bahasa_literasi_1796617001086.jpg', 'Budi Santoso, S.Pd.', '2026-12-07');
INSERT INTO `materials` (`id`, `title`, `subject`, `class_id`, `target_class_ids`, `type`, `summary`, `content`, `resource_url`, `cover_image`, `author_name`, `published_at`) VALUES ('mat-04', 'Algoritma Percabangan & Logika Dasar Pemrograman', 'Informatika', 'cls-xi1', '["cls-xi1"]', 'Tautan', 'Memahami flowchart if-else bersarang, operator logika boolean, serta studi kasus sistem penilaian otomatis.', 'Topik Praktikum Lab Komputer:\n\n• Mengubah alur masalah sehari-hari menjadi diagram alir (flowchart).\n• Implementasi kondisi majemuk (AND, OR, NOT) tanpa kebocoran cabang.\n• Latihan membuat kalkulator predikat nilai siswa.', 'https://informatika.belajar.id', NULL, 'Ahmad Fauzi, M.Si.', '2026-12-07');

DROP TABLE IF EXISTS `curhat_entries`;
CREATE TABLE `curhat_entries` (
  `id` varchar(64) NOT NULL,
  `student_name` varchar(128) NOT NULL,
  `is_anonymous` tinyint(1) NOT NULL DEFAULT 0,
  `class_id` varchar(64) NOT NULL,
  `category` varchar(64) NOT NULL,
  `mood` varchar(64) NOT NULL,
  `message` text NOT NULL,
  `status` varchar(32) NOT NULL DEFAULT 'Menunggu',
  `teacher_reply` text DEFAULT NULL,
  `replied_at` varchar(32) DEFAULT NULL,
  `created_at` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `curhat_entries` (`id`, `student_name`, `is_anonymous`, `class_id`, `category`, `mood`, `message`, `status`, `teacher_reply`, `replied_at`, `created_at`) VALUES ('cur-01', 'Siswa Anonim', 1, 'cls-xa', 'Akademik', 'Cemas', 'Bu/Pak, saya akhir-akhir ini merasa kewalahan membagi waktu antara latihan lomba ekstrakurikuler dan persiapan STS Matematika. Nilai PH terakhir saya turun dan saya takut mengecewakan orang tua.', 'Ditanggapi', 'Terima kasih sudah berani bercerita dengan jujur. Tidak apa-apa merasa lelah saat jadwal padat. Besok setelah jam istirahat kedua kita atur jadwal belajar ringkas bersama dan membahas topik PH yang masih sulit, ya.', '2026-12-06', '2026-12-05');
INSERT INTO `curhat_entries` (`id`, `student_name`, `is_anonymous`, `class_id`, `category`, `mood`, `message`, `status`, `teacher_reply`, `replied_at`, `created_at`) VALUES ('cur-02', 'Citra Lestari Handayani', 0, 'cls-xa', 'Pertemanan', 'Sedih', 'Saya merasa canggung di kelompok tugas proyek karena ide saya sering tidak didengarkan dan pembagian tugasnya terasa kurang adil.', 'Menunggu', '', '', '2026-12-07');
INSERT INTO `curhat_entries` (`id`, `student_name`, `is_anonymous`, `class_id`, `category`, `mood`, `message`, `status`, `teacher_reply`, `replied_at`, `created_at`) VALUES ('cur-03', 'Siswa Anonim', 1, 'cls-xi1', 'Motivasi', 'Lelah', 'Akhir semester mulai terasa berat dan saya kehilangan fokus belajar di rumah karena suasana rumah cukup bising di sore hari.', 'Menunggu', '', '', '2026-12-07');

DROP TABLE IF EXISTS `violation_rules`;
CREATE TABLE `violation_rules` (
  `id` varchar(64) NOT NULL,
  `code` varchar(32) NOT NULL,
  `name` varchar(255) NOT NULL,
  `category` varchar(32) NOT NULL,
  `points` int(11) NOT NULL,
  `sanction_guide` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `violation_rules` (`id`, `code`, `name`, `category`, `points`, `sanction_guide`) VALUES ('rule-01', 'P-01', 'Terlambat hadir melebihi 10 menit tanpa keterangan', 'Ringan', 5, 'Teguran lisan & mencatat alasan keterlambatan');
INSERT INTO `violation_rules` (`id`, `code`, `name`, `category`, `points`, `sanction_guide`) VALUES ('rule-02', 'P-02', 'Atribut seragam sekolah tidak lengkap / tidak rapi', 'Ringan', 5, 'Teguran lisan & pembinaan kerapihan oleh wali kelas');
INSERT INTO `violation_rules` (`id`, `code`, `name`, `category`, `points`, `sanction_guide`) VALUES ('rule-03', 'P-03', 'Menggunakan gawai saat pembelajaran tanpa izin guru', 'Sedang', 15, 'Penitipan gawai hingga jam pulang & pembinaan wali kelas');
INSERT INTO `violation_rules` (`id`, `code`, `name`, `category`, `points`, `sanction_guide`) VALUES ('rule-04', 'P-04', 'Meninggalkan jam pelajaran / membolos', 'Sedang', 20, 'Konseling BK, tugas pembinaan & pemberitahuan orang tua');
INSERT INTO `violation_rules` (`id`, `code`, `name`, `category`, `points`, `sanction_guide`) VALUES ('rule-05', 'P-05', 'Merusak sarana atau fasilitas kelas / sekolah', 'Berat', 35, 'Surat Peringatan 1, perbaikan fasilitas & panggilan orang tua');
INSERT INTO `violation_rules` (`id`, `code`, `name`, `category`, `points`, `sanction_guide`) VALUES ('rule-06', 'P-06', 'Perundungan (bullying) atau perkelahian di lingkungan sekolah', 'Berat', 50, 'Konseling intensif BK, Surat Peringatan & panggilan orang tua');

DROP TABLE IF EXISTS `discipline_records`;
CREATE TABLE `discipline_records` (
  `id` varchar(64) NOT NULL,
  `date` varchar(32) NOT NULL,
  `class_id` varchar(64) NOT NULL,
  `student_id` varchar(64) NOT NULL,
  `rule_id` varchar(64) DEFAULT NULL,
  `violation_name` varchar(255) NOT NULL,
  `category` varchar(32) NOT NULL,
  `points` int(11) NOT NULL,
  `description` text DEFAULT NULL,
  `reported_by` varchar(128) DEFAULT NULL,
  `follow_up_status` varchar(64) NOT NULL DEFAULT 'Belum Ditindak',
  `follow_up_action` text DEFAULT NULL,
  `follow_up_date` varchar(32) DEFAULT NULL,
  `follow_up_by` varchar(128) DEFAULT NULL,
  `follow_up_attachments` longtext DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `discipline_records` (`id`, `date`, `class_id`, `student_id`, `rule_id`, `violation_name`, `category`, `points`, `description`, `reported_by`, `follow_up_status`, `follow_up_action`, `follow_up_date`, `follow_up_by`, `follow_up_attachments`, `created_at`) VALUES ('disc-01', '2026-12-05', 'cls-xa', 'stu-06', 'rule-01', 'Terlambat hadir melebihi 10 menit tanpa keterangan', 'Ringan', 5, 'Hadir pukul 07.22 WIB saat jam pelajaran pertama sudah berlangsung.', 'Dra. Ratna Sari Dewi, M.Pd.', 'Selesai', 'Teguran lisan dan membuat komitmen datang tepat waktu bersama wali kelas.', '2026-12-05', 'Dra. Ratna Sari Dewi, M.Pd.', '[]', '2026-12-05 15:44:23');
INSERT INTO `discipline_records` (`id`, `date`, `class_id`, `student_id`, `rule_id`, `violation_name`, `category`, `points`, `description`, `reported_by`, `follow_up_status`, `follow_up_action`, `follow_up_date`, `follow_up_by`, `follow_up_attachments`, `created_at`) VALUES ('disc-02', '2026-12-06', 'cls-xb', 'stu-10', 'rule-04', 'Meninggalkan jam pelajaran / membolos', 'Sedang', 20, 'Tidak berada di kelas setelah jam istirahat kedua hingga jam pelajaran terakhir.', 'Budi Santoso, S.Pd.', 'Dalam Pembinaan', 'Dijadwalkan sesi konseling BK dan komunikasi awal dengan orang tua.', '2026-12-07', 'Guru BK & Budi Santoso, S.Pd.', '[]', '2026-12-06 15:44:23');
INSERT INTO `discipline_records` (`id`, `date`, `class_id`, `student_id`, `rule_id`, `violation_name`, `category`, `points`, `description`, `reported_by`, `follow_up_status`, `follow_up_action`, `follow_up_date`, `follow_up_by`, `follow_up_attachments`, `created_at`) VALUES ('disc-03', '2026-12-07', 'cls-xa', 'stu-02', 'rule-03', 'Menggunakan gawai saat pembelajaran tanpa izin guru', 'Sedang', 15, 'Bermain gim di ponsel saat diskusi kelompok berlangsung.', 'Dra. Ratna Sari Dewi, M.Pd.', 'Belum Ditindak', '', '', '', '[]', '2026-12-07 15:44:23');

DROP TABLE IF EXISTS `absences`;
CREATE TABLE `absences` (
  `id` varchar(64) NOT NULL,
  `date` varchar(32) NOT NULL,
  `class_id` varchar(64) NOT NULL,
  `student_id` varchar(64) NOT NULL,
  `status` varchar(32) NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `absences` (`id`, `date`, `class_id`, `student_id`, `status`, `note`, `created_at`) VALUES ('abs-01', '2026-12-07', 'cls-xa', 'stu-04', 'Sakit', 'Demam, ada surat keterangan orang tua', '2026-12-07 15:44:23');
INSERT INTO `absences` (`id`, `date`, `class_id`, `student_id`, `status`, `note`, `created_at`) VALUES ('abs-02', '2026-12-07', 'cls-xa', 'stu-06', 'Izin', 'Mengikuti lomba olimpiade tingkat kota', '2026-12-07 15:44:23');
INSERT INTO `absences` (`id`, `date`, `class_id`, `student_id`, `status`, `note`, `created_at`) VALUES ('abs-03', '2026-12-06', 'cls-xb', 'stu-10', 'Alpha', 'Belum ada keterangan hingga jam pelajaran ke-4', '2026-12-06 15:44:23');

DROP TABLE IF EXISTS `full_attendance`;
CREATE TABLE `full_attendance` (
  `id` varchar(64) NOT NULL,
  `date` varchar(32) NOT NULL,
  `class_id` varchar(64) NOT NULL,
  `total_students` int(11) NOT NULL,
  `note` text DEFAULT NULL,
  `recorded_by` varchar(128) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `full_attendance` (`id`, `date`, `class_id`, `total_students`, `note`, `recorded_by`, `created_at`) VALUES ('full-01', '2026-12-07', 'cls-xi1', 5, 'Seluruh siswa hadir tepat waktu pada jam pertama', 'Ahmad Fauzi, M.Si.', '2026-12-07 15:44:23');
INSERT INTO `full_attendance` (`id`, `date`, `class_id`, `total_students`, `note`, `recorded_by`, `created_at`) VALUES ('full-02', '2026-12-06', 'cls-xa', 8, 'Kehadiran penuh 100%, tidak ada sakit/izin/alpha', 'Dra. Ratna Sari Dewi, M.Pd.', '2026-12-06 15:44:23');
INSERT INTO `full_attendance` (`id`, `date`, `class_id`, `total_students`, `note`, `recorded_by`, `created_at`) VALUES ('full-03', '2026-12-05', 'cls-xb', 5, 'Masuk semua setelah upacara pagi', 'Budi Santoso, S.Pd.', '2026-12-05 15:44:23');

DROP TABLE IF EXISTS `truancies`;
CREATE TABLE `truancies` (
  `id` varchar(64) NOT NULL,
  `date` varchar(32) NOT NULL,
  `class_id` varchar(64) NOT NULL,
  `student_id` varchar(64) NOT NULL,
  `hour_slot` varchar(64) NOT NULL,
  `subject` varchar(128) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `recorded_by` varchar(128) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


DROP TABLE IF EXISTS `sts_scores`;
CREATE TABLE `sts_scores` (
  `id` varchar(191) NOT NULL,
  `student_id` varchar(64) NOT NULL,
  `class_id` varchar(64) NOT NULL,
  `academic_year` varchar(32) NOT NULL,
  `semester` varchar(64) NOT NULL,
  `subject` varchar(191) NOT NULL,
  `tp1` int(11) DEFAULT NULL,
  `tp2` int(11) DEFAULT NULL,
  `tp3` int(11) DEFAULT NULL,
  `kkm` int(11) NOT NULL DEFAULT 75,
  `score` int(11) DEFAULT NULL,
  `competency_note` text DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Matematika__stu-01', 'stu-01', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Matematika', 88, 85, 88, 75, 92, 'Sangat baik dalam memahami persamaan linear dan pemecahan masalah aljabar.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Bahasa Indonesia__stu-01', 'stu-01', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Bahasa Indonesia', 95, 97, 96, 75, 96, 'Menunjukkan penguasaan kompetensi Bahasa Indonesia sangat baik pada tengah semester.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__IPA Terpadu__stu-01', 'stu-01', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'IPA Terpadu', 93, 95, 94, 75, 94, 'Menunjukkan penguasaan kompetensi IPA Terpadu sangat baik pada tengah semester.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Bahasa Inggris__stu-01', 'stu-01', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Bahasa Inggris', 94, 96, 95, 75, 95, 'Menunjukkan penguasaan kompetensi Bahasa Inggris sangat baik pada tengah semester.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Informatika__stu-01', 'stu-01', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Informatika', 96, 98, 97, 75, 97, 'Menunjukkan penguasaan kompetensi Informatika sangat baik pada tengah semester.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Matematika__stu-02', 'stu-02', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Matematika', 78, 74, 76, 75, 75, 'Mampu menyelesaikan konsep dasar persamaan linear dengan baik.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Bahasa Indonesia__stu-02', 'stu-02', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Bahasa Indonesia', 78, 80, 79, 75, 79, 'Mencapai ketuntasan belajar Bahasa Indonesia dengan baik.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__IPA Terpadu__stu-02', 'stu-02', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'IPA Terpadu', 76, 78, 77, 75, 77, 'Mencapai ketuntasan belajar IPA Terpadu dengan baik.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Bahasa Inggris__stu-02', 'stu-02', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Bahasa Inggris', 77, 79, 78, 75, 78, 'Mencapai ketuntasan belajar Bahasa Inggris dengan baik.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Informatika__stu-02', 'stu-02', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Informatika', 79, 81, 80, 75, 80, 'Mencapai ketuntasan belajar Informatika dengan baik.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Matematika__stu-03', 'stu-03', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Matematika', 92, 90, 92, 75, 98, 'Sangat baik dalam memahami persamaan linear dan pemecahan masalah aljabar.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Bahasa Indonesia__stu-03', 'stu-03', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Bahasa Indonesia', 97, 98, 98, 75, 98, 'Menunjukkan penguasaan kompetensi Bahasa Indonesia sangat baik pada tengah semester.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__IPA Terpadu__stu-03', 'stu-03', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'IPA Terpadu', 97, 98, 98, 75, 98, 'Menunjukkan penguasaan kompetensi IPA Terpadu sangat baik pada tengah semester.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Bahasa Inggris__stu-03', 'stu-03', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Bahasa Inggris', 97, 98, 98, 75, 98, 'Menunjukkan penguasaan kompetensi Bahasa Inggris sangat baik pada tengah semester.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Informatika__stu-03', 'stu-03', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Informatika', 97, 98, 98, 75, 98, 'Menunjukkan penguasaan kompetensi Informatika sangat baik pada tengah semester.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Matematika__stu-04', 'stu-04', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Matematika', 72, 68, 70, 75, 75, 'Mampu menyelesaikan konsep dasar persamaan linear dengan baik.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Bahasa Indonesia__stu-04', 'stu-04', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Bahasa Indonesia', 78, 80, 79, 75, 79, 'Mencapai ketuntasan belajar Bahasa Indonesia dengan baik.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__IPA Terpadu__stu-04', 'stu-04', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'IPA Terpadu', 76, 78, 77, 75, 77, 'Mencapai ketuntasan belajar IPA Terpadu dengan baik.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Bahasa Inggris__stu-04', 'stu-04', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Bahasa Inggris', 77, 79, 78, 75, 78, 'Mencapai ketuntasan belajar Bahasa Inggris dengan baik.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Informatika__stu-04', 'stu-04', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Informatika', 79, 81, 80, 75, 80, 'Mencapai ketuntasan belajar Informatika dengan baik.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Matematika__stu-05', 'stu-05', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Matematika', 84, 80, 82, 75, 86, 'Mampu menyelesaikan konsep dasar persamaan linear dengan baik.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Bahasa Indonesia__stu-05', 'stu-05', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Bahasa Indonesia', 89, 91, 90, 75, 90, 'Menunjukkan penguasaan kompetensi Bahasa Indonesia sangat baik pada tengah semester.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__IPA Terpadu__stu-05', 'stu-05', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'IPA Terpadu', 87, 89, 88, 75, 88, 'Menunjukkan penguasaan kompetensi IPA Terpadu sangat baik pada tengah semester.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Bahasa Inggris__stu-05', 'stu-05', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Bahasa Inggris', 88, 90, 89, 75, 89, 'Menunjukkan penguasaan kompetensi Bahasa Inggris sangat baik pada tengah semester.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Informatika__stu-05', 'stu-05', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Informatika', 90, 92, 91, 75, 91, 'Menunjukkan penguasaan kompetensi Informatika sangat baik pada tengah semester.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Matematika__stu-06', 'stu-06', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Matematika', 68, 64, 68, 75, 75, 'Mampu menyelesaikan konsep dasar persamaan linear dengan baik.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Bahasa Indonesia__stu-06', 'stu-06', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Bahasa Indonesia', 78, 80, 79, 75, 79, 'Mencapai ketuntasan belajar Bahasa Indonesia dengan baik.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__IPA Terpadu__stu-06', 'stu-06', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'IPA Terpadu', 76, 78, 77, 75, 77, 'Mencapai ketuntasan belajar IPA Terpadu dengan baik.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Bahasa Inggris__stu-06', 'stu-06', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Bahasa Inggris', 77, 79, 78, 75, 78, 'Mencapai ketuntasan belajar Bahasa Inggris dengan baik.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Informatika__stu-06', 'stu-06', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Informatika', 79, 81, 80, 75, 80, 'Mencapai ketuntasan belajar Informatika dengan baik.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Matematika__stu-07', 'stu-07', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Matematika', 86, 82, 84, 75, 88, 'Sangat baik dalam memahami persamaan linear dan pemecahan masalah aljabar.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Bahasa Indonesia__stu-07', 'stu-07', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Bahasa Indonesia', 91, 93, 92, 75, 92, 'Menunjukkan penguasaan kompetensi Bahasa Indonesia sangat baik pada tengah semester.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__IPA Terpadu__stu-07', 'stu-07', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'IPA Terpadu', 89, 91, 90, 75, 90, 'Menunjukkan penguasaan kompetensi IPA Terpadu sangat baik pada tengah semester.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Bahasa Inggris__stu-07', 'stu-07', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Bahasa Inggris', 90, 92, 91, 75, 91, 'Menunjukkan penguasaan kompetensi Bahasa Inggris sangat baik pada tengah semester.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Informatika__stu-07', 'stu-07', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Informatika', 92, 94, 93, 75, 93, 'Menunjukkan penguasaan kompetensi Informatika sangat baik pada tengah semester.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Matematika__stu-08', 'stu-08', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Matematika', 80, 77, 75, 75, 80, 'Mampu menyelesaikan konsep dasar persamaan linear dengan baik.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Bahasa Indonesia__stu-08', 'stu-08', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Bahasa Indonesia', 83, 85, 84, 75, 84, 'Mencapai ketuntasan belajar Bahasa Indonesia dengan baik.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__IPA Terpadu__stu-08', 'stu-08', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'IPA Terpadu', 81, 83, 82, 75, 82, 'Mencapai ketuntasan belajar IPA Terpadu dengan baik.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Bahasa Inggris__stu-08', 'stu-08', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Bahasa Inggris', 82, 84, 83, 75, 83, 'Mencapai ketuntasan belajar Bahasa Inggris dengan baik.', '2026-12-07 15:44:23');
INSERT INTO `sts_scores` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `subject`, `tp1`, `tp2`, `tp3`, `kkm`, `score`, `competency_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__Informatika__stu-08', 'stu-08', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 'Informatika', 84, 86, 85, 75, 85, 'Mencapai ketuntasan belajar Informatika dengan baik.', '2026-12-07 15:44:23');

DROP TABLE IF EXISTS `sts_attendance`;
CREATE TABLE `sts_attendance` (
  `id` varchar(191) NOT NULL,
  `student_id` varchar(64) NOT NULL,
  `class_id` varchar(64) NOT NULL,
  `academic_year` varchar(32) NOT NULL,
  `semester` varchar(64) NOT NULL,
  `sakit` int(11) NOT NULL DEFAULT 0,
  `izin` int(11) NOT NULL DEFAULT 0,
  `alpha` int(11) NOT NULL DEFAULT 0,
  `homeroom_note` text DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `sts_attendance` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `sakit`, `izin`, `alpha`, `homeroom_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__stu-01', 'stu-01', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 0, 0, 0, 'Pertahankan kedisiplinan, keaktifan diskusi, dan prestasi belajarmu di kelas.', '2026-12-07 15:44:23');
INSERT INTO `sts_attendance` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `sakit`, `izin`, `alpha`, `homeroom_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__stu-04', 'stu-04', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 1, 0, 0, 'Terus tingkatkan ketelitian latihan soal agar capaian tengah semester semakin optimal.', '2026-12-07 15:44:23');
INSERT INTO `sts_attendance` (`id`, `student_id`, `class_id`, `academic_year`, `semester`, `sakit`, `izin`, `alpha`, `homeroom_note`, `updated_at`) VALUES ('cls-xa__2026/2027__Semester 1 (Ganjil)__stu-06', 'stu-06', 'cls-xa', '2026/2027', 'Semester 1 (Ganjil)', 0, 1, 0, 'Aktif berprestasi di kegiatan sekolah; tetap jaga keseimbangan dengan tugas harian.', '2026-12-07 15:44:23');

DROP TABLE IF EXISTS `tka_scores`;
CREATE TABLE `tka_scores` (
  `id` varchar(128) NOT NULL,
  `student_id` varchar(64) NOT NULL,
  `class_id` varchar(64) NOT NULL,
  `subjects_json` longtext NOT NULL,
  `tka_mat` decimal(6,2) DEFAULT NULL,
  `tka_bin` decimal(6,2) DEFAULT NULL,
  `custom_scores_json` longtext DEFAULT NULL,
  `updated_at` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


DROP TABLE IF EXISTS `semester_scores`;
CREATE TABLE `semester_scores` (
  `id` varchar(191) NOT NULL,
  `student_id` varchar(64) NOT NULL,
  `class_id` varchar(64) NOT NULL,
  `academic_year` varchar(32) NOT NULL,
  `semester` varchar(64) NOT NULL,
  `scores_json` longtext NOT NULL,
  `updated_at` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


DROP TABLE IF EXISTS `app_settings`;
CREATE TABLE `app_settings` (
  `setting_key` varchar(128) NOT NULL,
  `setting_value` longtext DEFAULT NULL,
  PRIMARY KEY (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `app_settings` (`setting_key`, `setting_value`) VALUES ('sts_settings', '{"schoolName":"SMP NEGERI 4 TULUNGAGUNG","schoolAddress":"JL. KH ABDUL FATAH IV/1 TLP. (0355)322519","city":"Tulungagung","reportDate":"2026-12-07","principalName":"Drs. Hendra Wijaya, M.Pd.","principalNip":"197108141998021003","logoLeft":"","logoRight":"","showKkm":true,"showDescription":true,"kopLines":{"line1":{"text":"PEMERINTAH DAERAH KABUPATEN TULUNGAGUNG","fontWeight":"bold","fontStyle":"normal","fontSize":13,"spacingAfter":0.5},"line2":{"text":"DINAS PENDIDIKAN","fontWeight":"bold","fontStyle":"normal","fontSize":14,"spacingAfter":0.5},"line3":{"text":"SMP NEGERI 4 TULUNGAGUNG","fontWeight":"bold","fontStyle":"normal","fontSize":18,"spacingAfter":0.5},"line4":{"text":"NPSN: 205155498","fontWeight":"normal","fontStyle":"normal","fontSize":11,"spacingAfter":0.5,"secondaryText":"NSS: 201051601080"},"line5":{"text":"JL. KH ABDUL FATAH IV/1 TLP. (0355)322519","fontWeight":"normal","fontStyle":"normal","fontSize":11,"spacingAfter":0.5},"line6":{"text":"T U L U N G A G U N G","fontWeight":"bold","fontStyle":"normal","fontSize":12,"spacingAfter":1.8},"line7":{"text":"LAPORAN PENILAIAN TENGAH SEMESTER GANJIL","fontWeight":"bold","fontStyle":"normal","fontSize":13,"spacingAfter":0.6},"line8":{"text":"TAHUN PELAJARAN 2026 / 2027","fontWeight":"bold","fontStyle":"normal","fontSize":12,"spacingAfter":2.6}},"keySubjects":[{"order":1,"label":"Pendidikan Agama dan Budi Pekerti","sourceSubject":"","enabled":true},{"order":2,"label":"Pendidikan Pancasila","sourceSubject":"","enabled":true},{"order":3,"label":"Bahasa Indonesia","sourceSubject":"","enabled":true},{"order":4,"label":"Matematika","sourceSubject":"","enabled":true},{"order":5,"label":"Ilmu Pengetahuan Alam","sourceSubject":"","enabled":true},{"order":6,"label":"Ilmu Pengetahuan Sosial","sourceSubject":"","enabled":true},{"order":7,"label":"Bahasa Inggris","sourceSubject":"","enabled":true},{"order":8,"label":"Pendidikan Jasmani, Olah Raga dan Kesehatan","sourceSubject":"","enabled":true},{"order":9,"label":"Informatika","sourceSubject":"","enabled":true},{"order":10,"label":"Seni Budaya / Prakarya","sourceSubject":"","enabled":true},{"order":11,"label":"Bahasa Jawa","sourceSubject":"","enabled":true}],"printPage":{"marginTop":9,"marginBottom":9,"marginLeft":14,"marginRight":14,"kopToTitleGap":3.5,"identityFontSize":9,"tableFontSize":9,"identityLeftWidth":52,"identityRowGap":1.2,"identityToTableGap":4,"tableToAbsenceGap":4,"signatureTopGap":4.5,"signatureSpace":10,"principalTopGap":4.8},"semesterSubjectOrder":["PAIBP","PPKN","BIN","BIG","MULOK","MTK","IPA","IPS","PJOK","PSB","INF","PAK"],"semesterPakClassIds":[]}');
INSERT INTO `app_settings` (`setting_key`, `setting_value`) VALUES ('login_settings', '{"schoolName":"SMP NEGERI 4 TULUNGAGUNG","schoolTagline":"RuangKelas — Sistem Kelas Sekolah Digital & Manajemen Akademik","logoUrl":"/assets/images/school_logo_1796660079827.jpg","backgroundUrl":"/assets/images/login_school_bg_1796660080821.jpg","backgroundOpacity":40,"appBackgroundUrl":"/assets/images/login_school_bg_1796660080821.jpg","appBackgroundOpacity":100,"appName":"RuangKelas","websiteLogoUrl":""}');
INSERT INTO `app_settings` (`setting_key`, `setting_value`) VALUES ('auto_backup_settings', '{"enabled":false,"scheduleDay":"everyday","timerHours":0,"timerMinutes":30,"timerSeconds":0,"autoDownloadFile":false,"driveUrl":"","driveFolderId":"1Yf1ufo1kgsUTmIzr50zOpP_CBhDYS9gE","connectionStatus":"disconnected","lastStatusMessage":"Belum terhubung ke URL Drive.","lastCheckedAt":null,"lastBackupAt":null,"lastBackupFileName":"","evidenceDriveUrl":"","evidenceDriveFolderId":"1pva09Oxkjqdni4xorx6DF5vox6Hv3XIf","evidenceConnectionStatus":"disconnected","evidenceLastStatusMessage":"Belum diuji koneksi ke folder Drive bukti kedisiplinan.","evidenceLastCheckedAt":null}');
INSERT INTO `app_settings` (`setting_key`, `setting_value`) VALUES ('tka_custom_subjects', '[{"id":"tka-mat","code":"MAT","name":"Matematika"},{"id":"tka-bin","code":"BIN","name":"Bahasa Indonesia"}]');
INSERT INTO `app_settings` (`setting_key`, `setting_value`) VALUES ('academic_years', '[{"id":"tp-20262027-ganjil","year":"2026/2027","semester":"Ganjil","isActive":true,"description":"Tahun Pelajaran aktif bawaan sistem","createdAt":"2026-12-12T09:58:45.624Z","updatedAt":"2026-12-20T13:06:56.065Z","stats":{"classes":3,"students":18,"homeroomTeachers":3,"absences":3,"grades":8,"disciplineRecords":3,"journals":0,"materials":4}}]');
INSERT INTO `app_settings` (`setting_key`, `setting_value`) VALUES ('active_academic_year_id', '"tp-20262027-ganjil"');
INSERT INTO `app_settings` (`setting_key`, `setting_value`) VALUES ('active_academic_year', '"2026/2027"');
INSERT INTO `app_settings` (`setting_key`, `setting_value`) VALUES ('active_semester', '"Ganjil"');

DROP TABLE IF EXISTS `schedules`;
CREATE TABLE `schedules` (
  `id` varchar(64) NOT NULL,
  `class_id` varchar(64) NOT NULL,
  `day` varchar(32) NOT NULL,
  `time_slot` varchar(64) NOT NULL,
  `subject` varchar(160) NOT NULL,
  `teacher_name` varchar(160) DEFAULT NULL,
  `room` varchar(100) DEFAULT NULL,
  `note` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


DROP TABLE IF EXISTS `journals`;
CREATE TABLE `journals` (
  `id` varchar(64) NOT NULL,
  `date` varchar(32) NOT NULL,
  `class_id` varchar(64) NOT NULL,
  `subject` varchar(160) NOT NULL,
  `teacher_name` varchar(160) DEFAULT NULL,
  `hour_number` varchar(64) DEFAULT NULL,
  `topic` text NOT NULL,
  `attendance_summary` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


DROP TABLE IF EXISTS `teaching_modules`;
CREATE TABLE `teaching_modules` (
  `id` varchar(64) NOT NULL,
  `title` varchar(255) NOT NULL,
  `subject` varchar(160) NOT NULL,
  `grade_level` varchar(100) NOT NULL,
  `semester` varchar(32) NOT NULL DEFAULT 'Genap',
  `allocated_hours` varchar(64) DEFAULT NULL,
  `topic` text NOT NULL,
  `learning_objectives` text DEFAULT NULL,
  `pancasila_dimensions` text DEFAULT NULL,
  `learning_model` varchar(160) DEFAULT NULL,
  `activities` text DEFAULT NULL,
  `assessment` text DEFAULT NULL,
  `file_url` text DEFAULT NULL,
  `author_name` varchar(160) DEFAULT NULL,
  `created_at` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


DROP TABLE IF EXISTS `deleted_archive`;
CREATE TABLE `deleted_archive` (
  `id` varchar(64) NOT NULL,
  `entity_type` varchar(64) NOT NULL,
  `category_label` varchar(64) NOT NULL,
  `title` varchar(255) NOT NULL,
  `detail` text DEFAULT NULL,
  `item_count` int(11) NOT NULL DEFAULT 1,
  `payload_json` longtext NOT NULL,
  `deleted_by` varchar(128) DEFAULT NULL,
  `deleted_at` varchar(64) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


DROP TABLE IF EXISTS `online_presence`;
CREATE TABLE `online_presence` (
  `session_id` varchar(64) NOT NULL,
  `portal` varchar(16) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `username` varchar(64) DEFAULT '',
  `name` varchar(160) NOT NULL,
  `role` varchar(32) NOT NULL,
  `class_name` varchar(120) DEFAULT '',
  `active_menu_label` varchar(120) DEFAULT '',
  `ip_address` varchar(64) DEFAULT '',
  `logged_in_at` int(11) DEFAULT NULL,
  `last_seen` int(11) NOT NULL,
  PRIMARY KEY (`session_id`),
  KEY `idx_last_seen` (`last_seen`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `presence_daily_history`;
CREATE TABLE `presence_daily_history` (
  `id` varchar(191) NOT NULL,
  `history_date` varchar(16) NOT NULL,
  `account_key` varchar(180) NOT NULL,
  `portal` varchar(16) NOT NULL,
  `user_id` varchar(64) DEFAULT '',
  `username` varchar(64) DEFAULT '',
  `name` varchar(160) NOT NULL,
  `role` varchar(32) NOT NULL,
  `class_name` varchar(120) DEFAULT '',
  `last_menu_label` varchar(120) DEFAULT '',
  `first_login_at` int(11) NOT NULL,
  `last_seen_at` int(11) NOT NULL,
  `last_accounted_at` int(11) NOT NULL,
  `active_seconds` int(11) NOT NULL DEFAULT 0,
  `login_count` int(11) NOT NULL DEFAULT 1,
  `last_session_id` varchar(64) DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `idx_history_date` (`history_date`),
  KEY `idx_last_seen_at` (`last_seen_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `presence_daily_history` (`id`, `history_date`, `account_key`, `portal`, `user_id`, `username`, `name`, `role`, `class_name`, `last_menu_label`, `first_login_at`, `last_seen_at`, `last_accounted_at`, `active_seconds`, `login_count`, `last_session_id`) VALUES ('d8d7bf1a78ea66c8d04af721bf0b7be38988c1b4', '2026-12-17', 'staff::usr-1::administrator sistem::admin::', 'staff', 'usr-1', 'admin', 'Administrator Sistem', 'admin', '', 'Daftar Akun Aktif', 1797501789, 1797502456, 1797502456, 536, 2, 'sid-8a237114-c14d-4253-aaf0-80c3dd5685e2');
INSERT INTO `presence_daily_history` (`id`, `history_date`, `account_key`, `portal`, `user_id`, `username`, `name`, `role`, `class_name`, `last_menu_label`, `first_login_at`, `last_seen_at`, `last_accounted_at`, `active_seconds`, `login_count`, `last_session_id`) VALUES ('79649a8eec2e3bcd81b99fbf826076c983554d5c', '2026-12-17', 'staff::usr-2::ahmad fauzi, m.si.::guru::', 'staff', 'usr-2', 'guru', 'Ahmad Fauzi, M.Si.', 'guru', '', 'Dashboard', 1797501871, 1797502306, 1797502306, 66, 2, 'sid-8a237114-c14d-4253-aaf0-80c3dd5685e2');
INSERT INTO `presence_daily_history` (`id`, `history_date`, `account_key`, `portal`, `user_id`, `username`, `name`, `role`, `class_name`, `last_menu_label`, `first_login_at`, `last_seen_at`, `last_accounted_at`, `active_seconds`, `login_count`, `last_session_id`) VALUES ('cef01171e74eb21d48007967d1faf9edf45d5e74', '2026-12-17', 'staff::usr-4::sekretaris kelas::sekretaris::', 'staff', 'usr-4', 'sekretaris', 'Sekretaris Kelas', 'sekretaris', '', 'Dashboard', 1797502309, 1797502315, 1797502315, 6, 1, 'sid-8a237114-c14d-4253-aaf0-80c3dd5685e2');
INSERT INTO `presence_daily_history` (`id`, `history_date`, `account_key`, `portal`, `user_id`, `username`, `name`, `role`, `class_name`, `last_menu_label`, `first_login_at`, `last_seen_at`, `last_accounted_at`, `active_seconds`, `login_count`, `last_session_id`) VALUES ('1a00292522fd44c533cd639d9f540ad85652c49b', '2026-12-18', 'staff::usr-1::administrator sistem::admin::', 'staff', 'usr-1', 'admin', 'Administrator Sistem', 'admin', '', 'Catat Pelanggaran Siswa', 1797567837, 1797589253, 1797589253, 1147, 3, 'sid-1402d1b9-601d-46af-975a-d59066bb0031');
INSERT INTO `presence_daily_history` (`id`, `history_date`, `account_key`, `portal`, `user_id`, `username`, `name`, `role`, `class_name`, `last_menu_label`, `first_login_at`, `last_seen_at`, `last_accounted_at`, `active_seconds`, `login_count`, `last_session_id`) VALUES ('8c4ec161614d6e8c9dc22261b74ac9780fc9fdfc', '2026-12-19', 'staff::usr-1::administrator sistem::admin::', 'staff', 'usr-1', 'admin', 'Administrator Sistem', 'admin', '', 'Bank Soal', 1797687965, 1797697017, 1797697017, 534, 4, 'sid-80f45f05-8561-43e6-9ecf-a8cbd033fd04');
INSERT INTO `presence_daily_history` (`id`, `history_date`, `account_key`, `portal`, `user_id`, `username`, `name`, `role`, `class_name`, `last_menu_label`, `first_login_at`, `last_seen_at`, `last_accounted_at`, `active_seconds`, `login_count`, `last_session_id`) VALUES ('14738286665c98e4bb8db8600b46462ad75b9b20', '2026-12-20', 'staff::usr-1::administrator sistem::admin::', 'staff', 'usr-1', 'admin', 'Administrator Sistem', 'admin', '', 'Backup & Restore', 1797772019, 1797772489, 1797772489, 421, 1, 'sid-429b31f5-ce83-462b-ad2a-17203731d39b');

DROP TABLE IF EXISTS `cbt_admin`;
CREATE TABLE `cbt_admin` (
  `Urut` double DEFAULT NULL,
  `XSekolah` longtext DEFAULT NULL,
  `XTingkat` longtext DEFAULT NULL,
  `XIp` longtext DEFAULT NULL,
  `XAlamat` longtext DEFAULT NULL,
  `XTelp` longtext DEFAULT NULL,
  `XFax` longtext DEFAULT NULL,
  `XEmail` longtext DEFAULT NULL,
  `XWeb` longtext DEFAULT NULL,
  `XLogo` longtext DEFAULT NULL,
  `XBanner` longtext DEFAULT NULL,
  `XKepSek` longtext DEFAULT NULL,
  `XAdmin` longtext DEFAULT NULL,
  `XPicAdmin` longtext DEFAULT NULL,
  `XWarna` longtext DEFAULT NULL,
  `XStatus` longtext DEFAULT NULL,
  `XKodeSekolah` longtext DEFAULT NULL,
  `XNIPKepsek` longtext DEFAULT NULL,
  `XNIPAdmin` longtext DEFAULT NULL,
  `XPengawas` longtext DEFAULT NULL,
  `XNIPPengawas` longtext DEFAULT NULL,
  KEY `idx_urut` (`Urut`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `cbt_admin` (`Urut`, `XSekolah`, `XTingkat`, `XIp`, `XAlamat`, `XTelp`, `XFax`, `XEmail`, `XWeb`, `XLogo`, `XBanner`, `XKepSek`, `XAdmin`, `XPicAdmin`, `XWarna`, `XStatus`, `XKodeSekolah`, `XNIPKepsek`, `XNIPAdmin`, `XPengawas`, `XNIPPengawas`) VALUES (2, 'SMP NEGERI 4 TULUNGAGUNG', 'SMP', '127.0.0.1', 'JL. KH ABDUL FATAH IV/1 TLP. (0355)322519', '081615555611', '-', 'www.tuwagapat.com', 'www.tuwagapat.com', '/assets/images/school_logo_1796660079827.jpg', 'logo.png', 'Drs. Hendra Wijaya, M.Pd.', 'abizayra', '15541974_1211472018934821_4807101813906355199_n.png', 'ffca01', '1', '205155498', '197108141998021003', '3333333333', '', '');

DROP TABLE IF EXISTS `cbt_user`;
CREATE TABLE `cbt_user` (
  `Urut` double DEFAULT NULL,
  `Username` longtext DEFAULT NULL,
  `Password` longtext DEFAULT NULL,
  `NIP` longtext DEFAULT NULL,
  `Nama` longtext DEFAULT NULL,
  `HP` longtext DEFAULT NULL,
  `FacebookID` longtext DEFAULT NULL,
  `login` double DEFAULT NULL,
  `Status` longtext DEFAULT NULL,
  KEY `idx_urut` (`Urut`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `cbt_user` (`Urut`, `Username`, `Password`, `NIP`, `Nama`, `HP`, `FacebookID`, `login`, `Status`) VALUES (1, 'admin', 'admin', '', 'Administrator CBT', '', '', 1, '1');
INSERT INTO `cbt_user` (`Urut`, `Username`, `Password`, `NIP`, `Nama`, `HP`, `FacebookID`, `login`, `Status`) VALUES (2, 'guru', 'guru', '', 'Guru Utama', '', '', 0, '1');
INSERT INTO `cbt_user` (`Urut`, `Username`, `Password`, `NIP`, `Nama`, `HP`, `FacebookID`, `login`, `Status`) VALUES (4, 'guru1', 'guru1', '', 'Guru ke 2', '', '', 0, '1');

DROP TABLE IF EXISTS `cbt_setid`;
CREATE TABLE `cbt_setid` (
  `Urut` double DEFAULT NULL,
  `XKodeAY` longtext DEFAULT NULL,
  `XNamaAY` longtext DEFAULT NULL,
  `XStatus` longtext DEFAULT NULL,
  KEY `idx_urut` (`Urut`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `cbt_setid` (`Urut`, `XKodeAY`, `XNamaAY`, `XStatus`) VALUES (1, 'BEE2015/16', 'Tahun Ajaran 2015/2016', '0');
INSERT INTO `cbt_setid` (`Urut`, `XKodeAY`, `XNamaAY`, `XStatus`) VALUES (2, 'BEE2016/17', 'Tahun Ajaran 2016/2017', '0');
INSERT INTO `cbt_setid` (`Urut`, `XKodeAY`, `XNamaAY`, `XStatus`) VALUES (3, '2016/2017', 'Tahun Ajaran 2016/2017', '1');

DROP TABLE IF EXISTS `cbt_tes`;
CREATE TABLE `cbt_tes` (
  `Urut` double DEFAULT NULL,
  `XKodeUjian` longtext DEFAULT NULL,
  `XNamaUjian` longtext DEFAULT NULL,
  KEY `idx_urut` (`Urut`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `cbt_tes` (`Urut`, `XKodeUjian`, `XNamaUjian`) VALUES (1, 'UH', 'Ulangan Harian');
INSERT INTO `cbt_tes` (`Urut`, `XKodeUjian`, `XNamaUjian`) VALUES (2, 'UTS', 'Ujian Tengah Semester');
INSERT INTO `cbt_tes` (`Urut`, `XKodeUjian`, `XNamaUjian`) VALUES (3, 'UAS', 'Ujian Akhir Semester');
INSERT INTO `cbt_tes` (`Urut`, `XKodeUjian`, `XNamaUjian`) VALUES (4, 'TO1', 'Try Out I');
INSERT INTO `cbt_tes` (`Urut`, `XKodeUjian`, `XNamaUjian`) VALUES (5, 'TO2', 'Try Out II');
INSERT INTO `cbt_tes` (`Urut`, `XKodeUjian`, `XNamaUjian`) VALUES (6, 'TO3', 'Try Out III');
INSERT INTO `cbt_tes` (`Urut`, `XKodeUjian`, `XNamaUjian`) VALUES (7, 'TO4', 'Try Out IV');
INSERT INTO `cbt_tes` (`Urut`, `XKodeUjian`, `XNamaUjian`) VALUES (8, 'TO5', 'Try Out V');

DROP TABLE IF EXISTS `server_sekolah`;
CREATE TABLE `server_sekolah` (
  `Urut` double DEFAULT NULL,
  `XServerId` longtext DEFAULT NULL,
  `XServerName` longtext DEFAULT NULL,
  `XSekolah` longtext DEFAULT NULL,
  `XIPSekolah` longtext DEFAULT NULL,
  `XStatus` longtext DEFAULT NULL,
  `XSN` longtext DEFAULT NULL,
  KEY `idx_urut` (`Urut`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `server_sekolah` (`Urut`, `XServerId`, `XServerName`, `XSekolah`, `XIPSekolah`, `XStatus`, `XSN`) VALUES (1, 'P0511161', 'BSMART', 'SMA BEESMART', '115.178.237.179', '1', '');

DROP TABLE IF EXISTS `cbt_kelas`;
CREATE TABLE `cbt_kelas` (
  `Urut` double DEFAULT NULL,
  `XKodeLevel` longtext DEFAULT NULL,
  `XNamaKelas` longtext DEFAULT NULL,
  `XKodeJurusan` longtext DEFAULT NULL,
  `XKodeKelas` longtext DEFAULT NULL,
  `XStatusKelas` longtext DEFAULT NULL,
  `XKodeSekolah` longtext DEFAULT NULL,
  KEY `idx_urut` (`Urut`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `cbt_kelas` (`Urut`, `XKodeLevel`, `XNamaKelas`, `XKodeJurusan`, `XKodeKelas`, `XStatusKelas`, `XKodeSekolah`) VALUES (1, 'Kelas X', 'X-A Merdeka', 'UMUM', 'X-A Merdeka', '1', '205155498');
INSERT INTO `cbt_kelas` (`Urut`, `XKodeLevel`, `XNamaKelas`, `XKodeJurusan`, `XKodeKelas`, `XStatusKelas`, `XKodeSekolah`) VALUES (2, 'Kelas X', 'X-B Merdeka', 'UMUM', 'X-B Merdeka', '1', '205155498');
INSERT INTO `cbt_kelas` (`Urut`, `XKodeLevel`, `XNamaKelas`, `XKodeJurusan`, `XKodeKelas`, `XStatusKelas`, `XKodeSekolah`) VALUES (3, 'Kelas XI', 'XI-IPA 1', 'UMUM', 'XI-IPA 1', '1', '205155498');

DROP TABLE IF EXISTS `cbt_mapel`;
CREATE TABLE `cbt_mapel` (
  `Urut` double DEFAULT NULL,
  `XKodeKelas` longtext DEFAULT NULL,
  `XKodeMapel` longtext DEFAULT NULL,
  `XNamaMapel` longtext DEFAULT NULL,
  `XPersenUH` double DEFAULT NULL,
  `XPersenUTS` double DEFAULT NULL,
  `XPersenUAS` double DEFAULT NULL,
  `XKKM` double DEFAULT NULL,
  `XMapelAgama` longtext DEFAULT NULL,
  `XKodeSekolah` longtext DEFAULT NULL,
  `XTglBuat` longtext DEFAULT NULL,
  KEY `idx_urut` (`Urut`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `cbt_mapel` (`Urut`, `XKodeKelas`, `XKodeMapel`, `XNamaMapel`, `XPersenUH`, `XPersenUTS`, `XPersenUAS`, `XKKM`, `XMapelAgama`, `XKodeSekolah`, `XTglBuat`) VALUES (1, 'ALL', 'MAT-01', 'Matematika', 70, 10, 20, 75, 'N', '205155498', '2026-12-20');
INSERT INTO `cbt_mapel` (`Urut`, `XKodeKelas`, `XKodeMapel`, `XNamaMapel`, `XPersenUH`, `XPersenUTS`, `XPersenUAS`, `XKKM`, `XMapelAgama`, `XKodeSekolah`, `XTglBuat`) VALUES (2, 'ALL', 'BIN-02', 'Bahasa Indonesia', 70, 10, 20, 75, 'N', '205155498', '2026-12-20');
INSERT INTO `cbt_mapel` (`Urut`, `XKodeKelas`, `XKodeMapel`, `XNamaMapel`, `XPersenUH`, `XPersenUTS`, `XPersenUAS`, `XKKM`, `XMapelAgama`, `XKodeSekolah`, `XTglBuat`) VALUES (3, 'ALL', 'IPA-03', 'IPA Terpadu', 70, 10, 20, 75, 'N', '205155498', '2026-12-20');
INSERT INTO `cbt_mapel` (`Urut`, `XKodeKelas`, `XKodeMapel`, `XNamaMapel`, `XPersenUH`, `XPersenUTS`, `XPersenUAS`, `XKKM`, `XMapelAgama`, `XKodeSekolah`, `XTglBuat`) VALUES (4, 'ALL', 'BIG-04', 'Bahasa Inggris', 70, 10, 20, 75, 'N', '205155498', '2026-12-20');
INSERT INTO `cbt_mapel` (`Urut`, `XKodeKelas`, `XKodeMapel`, `XNamaMapel`, `XPersenUH`, `XPersenUTS`, `XPersenUAS`, `XKKM`, `XMapelAgama`, `XKodeSekolah`, `XTglBuat`) VALUES (5, 'ALL', 'INF-05', 'Informatika', 70, 10, 20, 75, 'N', '205155498', '2026-12-20');

DROP TABLE IF EXISTS `cbt_siswa`;
CREATE TABLE `cbt_siswa` (
  `Urut` double DEFAULT NULL,
  `XNomerUjian` longtext DEFAULT NULL,
  `XNIK` longtext DEFAULT NULL,
  `XKodeJurusan` longtext DEFAULT NULL,
  `XNamaSiswa` longtext DEFAULT NULL,
  `XKodeKelas` longtext DEFAULT NULL,
  `XKodeLevel` longtext DEFAULT NULL,
  `XJenisKelamin` longtext DEFAULT NULL,
  `XPassword` longtext DEFAULT NULL,
  `XFoto` longtext DEFAULT NULL,
  `XAgama` longtext DEFAULT NULL,
  `XSetId` longtext DEFAULT NULL,
  `XSesi` double DEFAULT NULL,
  `XRuang` longtext DEFAULT NULL,
  `XKodeSekolah` longtext DEFAULT NULL,
  `XPilihan` longtext DEFAULT NULL,
  KEY `idx_urut` (`Urut`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `cbt_siswa` (`Urut`, `XNomerUjian`, `XNIK`, `XKodeJurusan`, `XNamaSiswa`, `XKodeKelas`, `XKodeLevel`, `XJenisKelamin`, `XPassword`, `XFoto`, `XAgama`, `XSetId`, `XSesi`, `XRuang`, `XKodeSekolah`, `XPilihan`) VALUES (1, '20261001', '20261001', 'UMUM', 'Aisyah Putri Maharani', 'X-A Merdeka', 'Kelas X', 'P', '123456', 'nouser.png', 'ISLAM', '2026/2027', 1, 'RUANG-1', '205155498', '');
INSERT INTO `cbt_siswa` (`Urut`, `XNomerUjian`, `XNIK`, `XKodeJurusan`, `XNamaSiswa`, `XKodeKelas`, `XKodeLevel`, `XJenisKelamin`, `XPassword`, `XFoto`, `XAgama`, `XSetId`, `XSesi`, `XRuang`, `XKodeSekolah`, `XPilihan`) VALUES (2, '20261002', '20261002', 'UMUM', 'Bagas Pratama Wijaya', 'X-A Merdeka', 'Kelas X', 'L', '123456', 'nouser.png', 'ISLAM', '2026/2027', 1, 'RUANG-1', '205155498', '');
INSERT INTO `cbt_siswa` (`Urut`, `XNomerUjian`, `XNIK`, `XKodeJurusan`, `XNamaSiswa`, `XKodeKelas`, `XKodeLevel`, `XJenisKelamin`, `XPassword`, `XFoto`, `XAgama`, `XSetId`, `XSesi`, `XRuang`, `XKodeSekolah`, `XPilihan`) VALUES (3, '20261003', '20261003', 'UMUM', 'Citra Lestari Handayani', 'X-A Merdeka', 'Kelas X', 'P', '123456', 'nouser.png', 'ISLAM', '2026/2027', 1, 'RUANG-1', '205155498', '');
INSERT INTO `cbt_siswa` (`Urut`, `XNomerUjian`, `XNIK`, `XKodeJurusan`, `XNamaSiswa`, `XKodeKelas`, `XKodeLevel`, `XJenisKelamin`, `XPassword`, `XFoto`, `XAgama`, `XSetId`, `XSesi`, `XRuang`, `XKodeSekolah`, `XPilihan`) VALUES (4, '20261004', '20261004', 'UMUM', 'Dimas Aditya Nugroho', 'X-A Merdeka', 'Kelas X', 'L', '123456', 'nouser.png', 'ISLAM', '2026/2027', 1, 'RUANG-1', '205155498', '');
INSERT INTO `cbt_siswa` (`Urut`, `XNomerUjian`, `XNIK`, `XKodeJurusan`, `XNamaSiswa`, `XKodeKelas`, `XKodeLevel`, `XJenisKelamin`, `XPassword`, `XFoto`, `XAgama`, `XSetId`, `XSesi`, `XRuang`, `XKodeSekolah`, `XPilihan`) VALUES (5, '20261005', '20261005', 'UMUM', 'Eka Rahmawati', 'X-A Merdeka', 'Kelas X', 'P', '123456', 'nouser.png', 'ISLAM', '2026/2027', 1, 'RUANG-1', '205155498', '');
INSERT INTO `cbt_siswa` (`Urut`, `XNomerUjian`, `XNIK`, `XKodeJurusan`, `XNamaSiswa`, `XKodeKelas`, `XKodeLevel`, `XJenisKelamin`, `XPassword`, `XFoto`, `XAgama`, `XSetId`, `XSesi`, `XRuang`, `XKodeSekolah`, `XPilihan`) VALUES (6, '20261006', '20261006', 'UMUM', 'Fajar Ramadhan', 'X-A Merdeka', 'Kelas X', 'L', '123456', 'nouser.png', 'ISLAM', '2026/2027', 1, 'RUANG-1', '205155498', '');
INSERT INTO `cbt_siswa` (`Urut`, `XNomerUjian`, `XNIK`, `XKodeJurusan`, `XNamaSiswa`, `XKodeKelas`, `XKodeLevel`, `XJenisKelamin`, `XPassword`, `XFoto`, `XAgama`, `XSetId`, `XSesi`, `XRuang`, `XKodeSekolah`, `XPilihan`) VALUES (7, '20261007', '20261007', 'UMUM', 'Gita Puspita Sari', 'X-A Merdeka', 'Kelas X', 'P', '123456', 'nouser.png', 'ISLAM', '2026/2027', 1, 'RUANG-1', '205155498', '');
INSERT INTO `cbt_siswa` (`Urut`, `XNomerUjian`, `XNIK`, `XKodeJurusan`, `XNamaSiswa`, `XKodeKelas`, `XKodeLevel`, `XJenisKelamin`, `XPassword`, `XFoto`, `XAgama`, `XSetId`, `XSesi`, `XRuang`, `XKodeSekolah`, `XPilihan`) VALUES (8, '20261008', '20261008', 'UMUM', 'Hendra Kusuma', 'X-A Merdeka', 'Kelas X', 'L', '123456', 'nouser.png', 'ISLAM', '2026/2027', 1, 'RUANG-1', '205155498', '');
INSERT INTO `cbt_siswa` (`Urut`, `XNomerUjian`, `XNIK`, `XKodeJurusan`, `XNamaSiswa`, `XKodeKelas`, `XKodeLevel`, `XJenisKelamin`, `XPassword`, `XFoto`, `XAgama`, `XSetId`, `XSesi`, `XRuang`, `XKodeSekolah`, `XPilihan`) VALUES (9, '20261009', '20261009', 'UMUM', 'Intan Permata', 'X-B Merdeka', 'Kelas X', 'P', '123456', 'nouser.png', 'ISLAM', '2026/2027', 1, 'RUANG-1', '205155498', '');
INSERT INTO `cbt_siswa` (`Urut`, `XNomerUjian`, `XNIK`, `XKodeJurusan`, `XNamaSiswa`, `XKodeKelas`, `XKodeLevel`, `XJenisKelamin`, `XPassword`, `XFoto`, `XAgama`, `XSetId`, `XSesi`, `XRuang`, `XKodeSekolah`, `XPilihan`) VALUES (10, '20261010', '20261010', 'UMUM', 'Joko Susilo', 'X-B Merdeka', 'Kelas X', 'L', '123456', 'nouser.png', 'ISLAM', '2026/2027', 1, 'RUANG-1', '205155498', '');
INSERT INTO `cbt_siswa` (`Urut`, `XNomerUjian`, `XNIK`, `XKodeJurusan`, `XNamaSiswa`, `XKodeKelas`, `XKodeLevel`, `XJenisKelamin`, `XPassword`, `XFoto`, `XAgama`, `XSetId`, `XSesi`, `XRuang`, `XKodeSekolah`, `XPilihan`) VALUES (11, '20261011', '20261011', 'UMUM', 'Kartika Ayuningtyas', 'X-B Merdeka', 'Kelas X', 'P', '123456', 'nouser.png', 'ISLAM', '2026/2027', 1, 'RUANG-1', '205155498', '');
INSERT INTO `cbt_siswa` (`Urut`, `XNomerUjian`, `XNIK`, `XKodeJurusan`, `XNamaSiswa`, `XKodeKelas`, `XKodeLevel`, `XJenisKelamin`, `XPassword`, `XFoto`, `XAgama`, `XSetId`, `XSesi`, `XRuang`, `XKodeSekolah`, `XPilihan`) VALUES (12, '20261012', '20261012', 'UMUM', 'Lutfi Hakim', 'X-B Merdeka', 'Kelas X', 'L', '123456', 'nouser.png', 'ISLAM', '2026/2027', 1, 'RUANG-1', '205155498', '');
INSERT INTO `cbt_siswa` (`Urut`, `XNomerUjian`, `XNIK`, `XKodeJurusan`, `XNamaSiswa`, `XKodeKelas`, `XKodeLevel`, `XJenisKelamin`, `XPassword`, `XFoto`, `XAgama`, `XSetId`, `XSesi`, `XRuang`, `XKodeSekolah`, `XPilihan`) VALUES (13, '20261013', '20261013', 'UMUM', 'Mutiara Azzahra', 'X-B Merdeka', 'Kelas X', 'P', '123456', 'nouser.png', 'ISLAM', '2026/2027', 1, 'RUANG-1', '205155498', '');
INSERT INTO `cbt_siswa` (`Urut`, `XNomerUjian`, `XNIK`, `XKodeJurusan`, `XNamaSiswa`, `XKodeKelas`, `XKodeLevel`, `XJenisKelamin`, `XPassword`, `XFoto`, `XAgama`, `XSetId`, `XSesi`, `XRuang`, `XKodeSekolah`, `XPilihan`) VALUES (14, '20252001', '20252001', 'UMUM', 'Nadia Safitri', 'XI-IPA 1', 'Kelas XI', 'P', '123456', 'nouser.png', 'ISLAM', '2026/2027', 1, 'RUANG-1', '205155498', '');
INSERT INTO `cbt_siswa` (`Urut`, `XNomerUjian`, `XNIK`, `XKodeJurusan`, `XNamaSiswa`, `XKodeKelas`, `XKodeLevel`, `XJenisKelamin`, `XPassword`, `XFoto`, `XAgama`, `XSetId`, `XSesi`, `XRuang`, `XKodeSekolah`, `XPilihan`) VALUES (15, '20252002', '20252002', 'UMUM', 'Oki Setiawan', 'XI-IPA 1', 'Kelas XI', 'L', '123456', 'nouser.png', 'ISLAM', '2026/2027', 1, 'RUANG-1', '205155498', '');
INSERT INTO `cbt_siswa` (`Urut`, `XNomerUjian`, `XNIK`, `XKodeJurusan`, `XNamaSiswa`, `XKodeKelas`, `XKodeLevel`, `XJenisKelamin`, `XPassword`, `XFoto`, `XAgama`, `XSetId`, `XSesi`, `XRuang`, `XKodeSekolah`, `XPilihan`) VALUES (16, '20252003', '20252003', 'UMUM', 'Putri Wulandari', 'XI-IPA 1', 'Kelas XI', 'P', '123456', 'nouser.png', 'ISLAM', '2026/2027', 1, 'RUANG-1', '205155498', '');
INSERT INTO `cbt_siswa` (`Urut`, `XNomerUjian`, `XNIK`, `XKodeJurusan`, `XNamaSiswa`, `XKodeKelas`, `XKodeLevel`, `XJenisKelamin`, `XPassword`, `XFoto`, `XAgama`, `XSetId`, `XSesi`, `XRuang`, `XKodeSekolah`, `XPilihan`) VALUES (17, '20252004', '20252004', 'UMUM', 'Rizky Maulana', 'XI-IPA 1', 'Kelas XI', 'L', '123456', 'nouser.png', 'ISLAM', '2026/2027', 1, 'RUANG-1', '205155498', '');
INSERT INTO `cbt_siswa` (`Urut`, `XNomerUjian`, `XNIK`, `XKodeJurusan`, `XNamaSiswa`, `XKodeKelas`, `XKodeLevel`, `XJenisKelamin`, `XPassword`, `XFoto`, `XAgama`, `XSetId`, `XSesi`, `XRuang`, `XKodeSekolah`, `XPilihan`) VALUES (18, '20252005', '20252005', 'UMUM', 'Salsa Bila Khairunnisa', 'XI-IPA 1', 'Kelas XI', 'P', '123456', 'nouser.png', 'ISLAM', '2026/2027', 1, 'RUANG-1', '205155498', '');

DROP TABLE IF EXISTS `cbt_paketsoal`;
CREATE TABLE `cbt_paketsoal` (
  `Urut` double DEFAULT NULL,
  `XKodeKelas` longtext DEFAULT NULL,
  `XLevel` longtext DEFAULT NULL,
  `XKodeJurusan` longtext DEFAULT NULL,
  `XKodeMapel` longtext DEFAULT NULL,
  `XPaketSoal` longtext DEFAULT NULL,
  `XSesi` double DEFAULT NULL,
  `XJenisSoal` double DEFAULT NULL,
  `XPilGanda` double DEFAULT NULL,
  `XEsai` double DEFAULT NULL,
  `XPersenPil` double DEFAULT NULL,
  `XPersenEsai` double DEFAULT NULL,
  `XKodeSoal` longtext DEFAULT NULL,
  `XJumPilihan` double DEFAULT NULL,
  `XJumSoal` double DEFAULT NULL,
  `JumUjian` double DEFAULT NULL,
  `XAcakSoal` longtext DEFAULT NULL,
  `XGuru` longtext DEFAULT NULL,
  `XSetId` longtext DEFAULT NULL,
  `XSemua` longtext DEFAULT NULL,
  `XStatusSoal` longtext DEFAULT NULL,
  `XTglBuat` longtext DEFAULT NULL,
  `XKodeSekolah` longtext DEFAULT NULL,
  KEY `idx_urut` (`Urut`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `cbt_paketsoal` (`Urut`, `XKodeKelas`, `XLevel`, `XKodeJurusan`, `XKodeMapel`, `XPaketSoal`, `XSesi`, `XJenisSoal`, `XPilGanda`, `XEsai`, `XPersenPil`, `XPersenEsai`, `XKodeSoal`, `XJumPilihan`, `XJumSoal`, `JumUjian`, `XAcakSoal`, `XGuru`, `XSetId`, `XSemua`, `XStatusSoal`, `XTglBuat`, `XKodeSekolah`) VALUES (1, 'ALL', 'XI', 'ALL', 'XGAL3', 'Paket Template Bahasa Inggris (bee_soal_temp.xls)', 1, 1, 6, 5, 70, 30, 'BING-XI-01', 4, 11, 11, 'Y', 'admin', '2016/2017', 'Y', 'Y', '2026-12-19', 'P9999991');

DROP TABLE IF EXISTS `cbt_soal`;
CREATE TABLE `cbt_soal` (
  `Urut` double DEFAULT NULL,
  `XKodeMapel` longtext DEFAULT NULL,
  `XKodeSoal` longtext DEFAULT NULL,
  `XJenisSoal` double DEFAULT NULL,
  `XKodeKelas` longtext DEFAULT NULL,
  `XLevel` longtext DEFAULT NULL,
  `XNomerSoal` double DEFAULT NULL,
  `XRagu` longtext DEFAULT NULL,
  `XTanya` longtext DEFAULT NULL,
  `XAudioTanya` longtext DEFAULT NULL,
  `XVideoTanya` longtext DEFAULT NULL,
  `XGambarTanya` longtext DEFAULT NULL,
  `XJawab1` longtext DEFAULT NULL,
  `XJawab2` longtext DEFAULT NULL,
  `XJawab3` longtext DEFAULT NULL,
  `XJawab4` longtext DEFAULT NULL,
  `XJawab5` longtext DEFAULT NULL,
  `XGambarJawab1` longtext DEFAULT NULL,
  `XGambarJawab2` longtext DEFAULT NULL,
  `XGambarJawab3` longtext DEFAULT NULL,
  `XGambarJawab4` longtext DEFAULT NULL,
  `XGambarJawab5` longtext DEFAULT NULL,
  `XKunciJawaban` longtext DEFAULT NULL,
  `XKategori` double DEFAULT NULL,
  `XAcakSoal` longtext DEFAULT NULL,
  `XAcakOpsi` longtext DEFAULT NULL,
  `XAgama` longtext DEFAULT NULL,
  `XKodeSekolah` longtext DEFAULT NULL,
  KEY `idx_urut` (`Urut`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `cbt_soal` (`Urut`, `XKodeMapel`, `XKodeSoal`, `XJenisSoal`, `XKodeKelas`, `XLevel`, `XNomerSoal`, `XRagu`, `XTanya`, `XAudioTanya`, `XVideoTanya`, `XGambarTanya`, `XJawab1`, `XJawab2`, `XJawab3`, `XJawab4`, `XJawab5`, `XGambarJawab1`, `XGambarJawab2`, `XGambarJawab3`, `XGambarJawab4`, `XGambarJawab5`, `XKunciJawaban`, `XKategori`, `XAcakSoal`, `XAcakOpsi`, `XAgama`, `XKodeSekolah`) VALUES (1, 'XGAL3', 'BING-XI-01', 1, 'ALL', 'XI', 1, '', 'Where did Ifa and her mother plan to go?', '', '', 'soal1.jpg', 'Bandung', 'Bunaken', 'Surabaya', 'Kupang', '', '', '', '', '', '', '2', 1, 'T', 'T', '', 'P9999991');
INSERT INTO `cbt_soal` (`Urut`, `XKodeMapel`, `XKodeSoal`, `XJenisSoal`, `XKodeKelas`, `XLevel`, `XNomerSoal`, `XRagu`, `XTanya`, `XAudioTanya`, `XVideoTanya`, `XGambarTanya`, `XJawab1`, `XJawab2`, `XJawab3`, `XJawab4`, `XJawab5`, `XGambarJawab1`, `XGambarJawab2`, `XGambarJawab3`, `XGambarJawab4`, `XGambarJawab5`, `XKunciJawaban`, `XKategori`, `XAcakSoal`, `XAcakOpsi`, `XAgama`, `XKodeSekolah`) VALUES (2, 'XGAL3', 'BING-XI-01', 1, 'ALL', 'XI', 2, '', '"Sorry that we have to cancel our trip to Bunaken next month." The underlined word is closest in meaning to ....', '', 'angrybirds.mp4', '', 'Expedition', 'Adventure', 'Cruise', 'Tour', '', '', '', '', '', '', '4', 2, 'T', 'T', '', 'P9999991');
INSERT INTO `cbt_soal` (`Urut`, `XKodeMapel`, `XKodeSoal`, `XJenisSoal`, `XKodeKelas`, `XLevel`, `XNomerSoal`, `XRagu`, `XTanya`, `XAudioTanya`, `XVideoTanya`, `XGambarTanya`, `XJawab1`, `XJawab2`, `XJawab3`, `XJawab4`, `XJawab5`, `XGambarJawab1`, `XGambarJawab2`, `XGambarJawab3`, `XGambarJawab4`, `XGambarJawab5`, `XKunciJawaban`, `XKategori`, `XAcakSoal`, `XAcakOpsi`, `XAgama`, `XKodeSekolah`) VALUES (3, 'XGAL3', 'BING-XI-01', 1, 'ALL', 'XI', 3, '', 'Visitors will possibly choose IKONYO Grand Hotel because ....', '', '', 'soal1.png', 'it gives them airline ticket discount', 'it is the only hotel down town', 'it is promoted on the Internet', 'it offers good facilities', '', '', '', '', '', '', '4', 3, 'T', 'Y', '', 'P9999991');
INSERT INTO `cbt_soal` (`Urut`, `XKodeMapel`, `XKodeSoal`, `XJenisSoal`, `XKodeKelas`, `XLevel`, `XNomerSoal`, `XRagu`, `XTanya`, `XAudioTanya`, `XVideoTanya`, `XGambarTanya`, `XJawab1`, `XJawab2`, `XJawab3`, `XJawab4`, `XJawab5`, `XGambarJawab1`, `XGambarJawab2`, `XGambarJawab3`, `XGambarJawab4`, `XGambarJawab5`, `XKunciJawaban`, `XKategori`, `XAcakSoal`, `XAcakOpsi`, `XAgama`, `XKodeSekolah`) VALUES (4, 'XGAL3', 'BING-XI-01', 1, 'ALL', 'XI', 4, '', 'What is the conclusion taken from the advertisement?', 'smalistening.mp3', '', '', 'there is a minimarket at the hotel', 'parents with small children should pay more', 'we can hold a wedding party at IKONYO Hotel', 'certain food are available in the restaurants', '', '', '', '', '', '', '4', 1, 'A', 'T', '', 'P9999991');
INSERT INTO `cbt_soal` (`Urut`, `XKodeMapel`, `XKodeSoal`, `XJenisSoal`, `XKodeKelas`, `XLevel`, `XNomerSoal`, `XRagu`, `XTanya`, `XAudioTanya`, `XVideoTanya`, `XGambarTanya`, `XJawab1`, `XJawab2`, `XJawab3`, `XJawab4`, `XJawab5`, `XGambarJawab1`, `XGambarJawab2`, `XGambarJawab3`, `XGambarJawab4`, `XGambarJawab5`, `XKunciJawaban`, `XKategori`, `XAcakSoal`, `XAcakOpsi`, `XAgama`, `XKodeSekolah`) VALUES (5, 'XGAL3', 'BING-XI-01', 1, 'ALL', 'XI', 5, '', 'According to the text, 23 March is commemorated\'s ...', '', '', 'soal1.jpg', 'Choir Day anniversary', 'the school\'s principal birthday', 'the school anniversary', 'Ms. Andini\'s special day', '', '', '', '', '', '', '3', 2, 'A', 'Y', '', 'P9999991');
INSERT INTO `cbt_soal` (`Urut`, `XKodeMapel`, `XKodeSoal`, `XJenisSoal`, `XKodeKelas`, `XLevel`, `XNomerSoal`, `XRagu`, `XTanya`, `XAudioTanya`, `XVideoTanya`, `XGambarTanya`, `XJawab1`, `XJawab2`, `XJawab3`, `XJawab4`, `XJawab5`, `XGambarJawab1`, `XGambarJawab2`, `XGambarJawab3`, `XGambarJawab4`, `XGambarJawab5`, `XKunciJawaban`, `XKategori`, `XAcakSoal`, `XAcakOpsi`, `XAgama`, `XKodeSekolah`) VALUES (6, 'XGAL3', 'BING-XI-01', 1, 'ALL', 'XI', 6, '', 'To whom should we meet to get the detailed information?', '', '', '', 'The principal', 'Ms. Andini', 'The winning team', 'The students of SMP Bintang Kejora', '', '', '', '', '', '', '2', 3, 'A', 'T', '', 'P9999991');
INSERT INTO `cbt_soal` (`Urut`, `XKodeMapel`, `XKodeSoal`, `XJenisSoal`, `XKodeKelas`, `XLevel`, `XNomerSoal`, `XRagu`, `XTanya`, `XAudioTanya`, `XVideoTanya`, `XGambarTanya`, `XJawab1`, `XJawab2`, `XJawab3`, `XJawab4`, `XJawab5`, `XGambarJawab1`, `XGambarJawab2`, `XGambarJawab3`, `XGambarJawab4`, `XGambarJawab5`, `XKunciJawaban`, `XKategori`, `XAcakSoal`, `XAcakOpsi`, `XAgama`, `XKodeSekolah`) VALUES (7, 'XGAL3', 'BING-XI-01', 2, 'ALL', 'XI', 56, '', 'Soal Esai 1', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 1, 'A', 'T', '', 'P9999991');
INSERT INTO `cbt_soal` (`Urut`, `XKodeMapel`, `XKodeSoal`, `XJenisSoal`, `XKodeKelas`, `XLevel`, `XNomerSoal`, `XRagu`, `XTanya`, `XAudioTanya`, `XVideoTanya`, `XGambarTanya`, `XJawab1`, `XJawab2`, `XJawab3`, `XJawab4`, `XJawab5`, `XGambarJawab1`, `XGambarJawab2`, `XGambarJawab3`, `XGambarJawab4`, `XGambarJawab5`, `XKunciJawaban`, `XKategori`, `XAcakSoal`, `XAcakOpsi`, `XAgama`, `XKodeSekolah`) VALUES (8, 'XGAL3', 'BING-XI-01', 2, 'ALL', 'XI', 57, '', 'Soal Esai 2', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 2, 'A', 'T', '', 'P9999991');
INSERT INTO `cbt_soal` (`Urut`, `XKodeMapel`, `XKodeSoal`, `XJenisSoal`, `XKodeKelas`, `XLevel`, `XNomerSoal`, `XRagu`, `XTanya`, `XAudioTanya`, `XVideoTanya`, `XGambarTanya`, `XJawab1`, `XJawab2`, `XJawab3`, `XJawab4`, `XJawab5`, `XGambarJawab1`, `XGambarJawab2`, `XGambarJawab3`, `XGambarJawab4`, `XGambarJawab5`, `XKunciJawaban`, `XKategori`, `XAcakSoal`, `XAcakOpsi`, `XAgama`, `XKodeSekolah`) VALUES (9, 'XGAL3', 'BING-XI-01', 2, 'ALL', 'XI', 58, '', 'Soal Esai 3', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 3, 'A', 'T', '', 'P9999991');
INSERT INTO `cbt_soal` (`Urut`, `XKodeMapel`, `XKodeSoal`, `XJenisSoal`, `XKodeKelas`, `XLevel`, `XNomerSoal`, `XRagu`, `XTanya`, `XAudioTanya`, `XVideoTanya`, `XGambarTanya`, `XJawab1`, `XJawab2`, `XJawab3`, `XJawab4`, `XJawab5`, `XGambarJawab1`, `XGambarJawab2`, `XGambarJawab3`, `XGambarJawab4`, `XGambarJawab5`, `XKunciJawaban`, `XKategori`, `XAcakSoal`, `XAcakOpsi`, `XAgama`, `XKodeSekolah`) VALUES (10, 'XGAL3', 'BING-XI-01', 2, 'ALL', 'XI', 59, '', 'Soal Esai 4', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 1, 'A', 'T', '', 'P9999991');
INSERT INTO `cbt_soal` (`Urut`, `XKodeMapel`, `XKodeSoal`, `XJenisSoal`, `XKodeKelas`, `XLevel`, `XNomerSoal`, `XRagu`, `XTanya`, `XAudioTanya`, `XVideoTanya`, `XGambarTanya`, `XJawab1`, `XJawab2`, `XJawab3`, `XJawab4`, `XJawab5`, `XGambarJawab1`, `XGambarJawab2`, `XGambarJawab3`, `XGambarJawab4`, `XGambarJawab5`, `XKunciJawaban`, `XKategori`, `XAcakSoal`, `XAcakOpsi`, `XAgama`, `XKodeSekolah`) VALUES (11, 'XGAL3', 'BING-XI-01', 2, 'ALL', 'XI', 60, '', 'Soal Esai 5', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 2, 'A', 'T', '', 'P9999991');

DROP TABLE IF EXISTS `cbt_tugas`;
CREATE TABLE `cbt_tugas` (
  `Urut` double DEFAULT NULL,
  `XLevel` longtext DEFAULT NULL,
  `XNIK` longtext DEFAULT NULL,
  `XKodeMapel` longtext DEFAULT NULL,
  `XKodeKelas` longtext DEFAULT NULL,
  `XKodeJurusan` longtext DEFAULT NULL,
  `XSemester` double DEFAULT NULL,
  `XSetId` longtext DEFAULT NULL,
  `XNilaiTugas` double DEFAULT NULL,
  KEY `idx_urut` (`Urut`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `cbt_tugas` (`Urut`, `XLevel`, `XNIK`, `XKodeMapel`, `XKodeKelas`, `XKodeJurusan`, `XSemester`, `XSetId`, `XNilaiTugas`) VALUES (1, 'SMU', 'SMK01001', 'XGAL1', 'X', 'IPA', 1, '2016/2017', 70);

DROP TABLE IF EXISTS `cbt_ujian`;
CREATE TABLE `cbt_ujian` (
  `Urut` double DEFAULT NULL,
  `XKodeUjian` longtext DEFAULT NULL,
  `XSemester` double DEFAULT NULL,
  `XLevel` longtext DEFAULT NULL,
  `XKodeKelas` longtext DEFAULT NULL,
  `XKodeJurusan` longtext DEFAULT NULL,
  `XKodeMapel` longtext DEFAULT NULL,
  `XKodeSoal` longtext DEFAULT NULL,
  `XLambat` longtext DEFAULT NULL,
  `XJumPilihan` double DEFAULT NULL,
  `XJumSoal` double DEFAULT NULL,
  `XPilGanda` double DEFAULT NULL,
  `XEsai` double DEFAULT NULL,
  `XAcakSoal` longtext DEFAULT NULL,
  `XTglUjian` longtext DEFAULT NULL,
  `XJamUjian` longtext DEFAULT NULL,
  `XTglSelesai` longtext DEFAULT NULL,
  `XBatasMasuk` longtext DEFAULT NULL,
  `XSisaWaktu` longtext DEFAULT NULL,
  `XLamaUjian` longtext DEFAULT NULL,
  `XIdleTime` double DEFAULT NULL,
  `XTokenUjian` longtext DEFAULT NULL,
  `XGuru` longtext DEFAULT NULL,
  `XTglBuat` longtext DEFAULT NULL,
  `XSetId` longtext DEFAULT NULL,
  `XStatusUjian` longtext DEFAULT NULL,
  `XPengawas` longtext DEFAULT NULL,
  `XNIPPengawas` longtext DEFAULT NULL,
  `XSesi` double DEFAULT NULL,
  `XKodeSekolah` longtext DEFAULT NULL,
  KEY `idx_urut` (`Urut`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `cbt_ujian` (`Urut`, `XKodeUjian`, `XSemester`, `XLevel`, `XKodeKelas`, `XKodeJurusan`, `XKodeMapel`, `XKodeSoal`, `XLambat`, `XJumPilihan`, `XJumSoal`, `XPilGanda`, `XEsai`, `XAcakSoal`, `XTglUjian`, `XJamUjian`, `XTglSelesai`, `XBatasMasuk`, `XSisaWaktu`, `XLamaUjian`, `XIdleTime`, `XTokenUjian`, `XGuru`, `XTglBuat`, `XSetId`, `XStatusUjian`, `XPengawas`, `XNIPPengawas`, `XSesi`, `XKodeSekolah`) VALUES (1, 'UH', 1, 'XI', 'ALL', 'ALL', 'XGAL3', 'BING-XI-01', '0', 4, 11, 6, 5, 'Y', '2026-12-19', '07:00:00', '2026-12-19', '23:59:00', '01:00:00', '01:00:00', 0, 'ZQIFG', 'admin', '2026-12-19', '2016/2017', '1', 'Sigit Hariono', '99999999999', 1, 'P9999991');

DROP TABLE IF EXISTS `cbt_siswa_ujian`;
CREATE TABLE `cbt_siswa_ujian` (
  `Urut` double DEFAULT NULL,
  KEY `idx_urut` (`Urut`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


DROP TABLE IF EXISTS `cbt_jawaban`;
CREATE TABLE `cbt_jawaban` (
  `Urut` double DEFAULT NULL,
  KEY `idx_urut` (`Urut`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


DROP TABLE IF EXISTS `cbt_nilai`;
CREATE TABLE `cbt_nilai` (
  `Urut` double DEFAULT NULL,
  KEY `idx_urut` (`Urut`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


DROP TABLE IF EXISTS `cbt_upload_file`;
CREATE TABLE `cbt_upload_file` (
  `Urut` double DEFAULT NULL,
  `XNamaFile` longtext DEFAULT NULL,
  `XFolder` longtext DEFAULT NULL,
  `XCreated` longtext DEFAULT NULL,
  KEY `idx_urut` (`Urut`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `cbt_upload_file` (`Urut`, `XNamaFile`, `XFolder`, `XCreated`) VALUES (1, 'smalistening.mp3', 'audio', '2026-12-19');
INSERT INTO `cbt_upload_file` (`Urut`, `XNamaFile`, `XFolder`, `XCreated`) VALUES (2, 'soal1.jpg', 'pictures', '2026-12-19');
INSERT INTO `cbt_upload_file` (`Urut`, `XNamaFile`, `XFolder`, `XCreated`) VALUES (3, 'soal1.png', 'pictures', '2026-12-19');
INSERT INTO `cbt_upload_file` (`Urut`, `XNamaFile`, `XFolder`, `XCreated`) VALUES (4, 'angrybirds.mp4', 'video', '2026-12-19');

-- --------------------------------------------------------------------------
-- Sinkronisasi Menu Baru (Idempoten / Aman untuk MySQL & MariaDB):
-- Berikan akses submenu 'raport-semester-peringkat-global' (Peringkat Global)
-- bagi akun non-admin yang sebelumnya sudah memiliki 'raport-semester-peringkat'.
-- Tidak ada perubahan kolom/tabel baru untuk Absensi Hari Ini maupun TKA.
-- --------------------------------------------------------------------------
UPDATE `users`
SET `allowed_menus` = REPLACE(
  `allowed_menus`,
  '"raport-semester-peringkat"',
  '"raport-semester-peringkat","raport-semester-peringkat-global"'
)
WHERE `allowed_menus` IS NOT NULL
  AND `allowed_menus` LIKE '%"raport-semester-peringkat"%'
  AND `allowed_menus` NOT LIKE '%"raport-semester-peringkat-global"%';

SET FOREIGN_KEY_CHECKS = 1;
COMMIT;
