-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 01 Des 2026 pada 04.01
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_portfolio`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add contact message', 7, 'add_contactmessage'),
(26, 'Can change contact message', 7, 'change_contactmessage'),
(27, 'Can delete contact message', 7, 'delete_contactmessage'),
(28, 'Can view contact message', 7, 'view_contactmessage'),
(29, 'Can add education', 8, 'add_education'),
(30, 'Can change education', 8, 'change_education'),
(31, 'Can delete education', 8, 'delete_education'),
(32, 'Can view education', 8, 'view_education'),
(33, 'Can add experience', 9, 'add_experience'),
(34, 'Can change experience', 9, 'change_experience'),
(35, 'Can delete experience', 9, 'delete_experience'),
(36, 'Can view experience', 9, 'view_experience'),
(37, 'Can add profile', 10, 'add_profile'),
(38, 'Can change profile', 10, 'change_profile'),
(39, 'Can delete profile', 10, 'delete_profile'),
(40, 'Can view profile', 10, 'view_profile'),
(41, 'Can add project', 11, 'add_project'),
(42, 'Can change project', 11, 'change_project'),
(43, 'Can delete project', 11, 'delete_project'),
(44, 'Can view project', 11, 'view_project'),
(45, 'Can add skill', 12, 'add_skill'),
(46, 'Can change skill', 12, 'change_skill'),
(47, 'Can delete skill', 12, 'delete_skill'),
(48, 'Can view skill', 12, 'view_skill');

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$1000000$ckjsq1ryiE7qMV5KRjp4gu$AalKm9cObUvczrjGUuDI5nmJDURrKtzZBLeuuXL+1xo=', '2026-11-30 01:06:02.272710', 1, 'julgon', '', '', '', 1, 1, '2026-11-29 02:35:18.262646');

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2026-11-29 02:47:55.970999', '1', 'JULINO GONÇALVES', 1, '[{\"added\": {}}]', 10, 1),
(2, '2026-11-29 02:51:09.708312', '1', 'JULINO GONÇALVES', 2, '[{\"changed\": {\"fields\": [\"Fotografia perfil\"]}}]', 10, 1),
(3, '2026-11-29 02:55:59.732917', '1', 'JULINO GONÇALVES', 2, '[{\"changed\": {\"fields\": [\"Fotografia perfil\"]}}]', 10, 1),
(4, '2026-11-29 02:58:34.112363', '1', 'L.ENG.INFORMATICA - UNIVERSIDADE NACIONAL TIMOR LOROSA\'E (UNTL)', 1, '[{\"added\": {}}]', 8, 1),
(5, '2026-11-29 03:07:00.411177', '1', 'DIRETOR KOMPANIA @ JULGON HATUABE, UNIP LDA', 1, '[{\"added\": {}}]', 9, 1),
(6, '2026-11-29 03:20:02.738489', '1', 'Obra Konstrusaun Moru Protesaun Gabion Mota Leimea-Kraik Left Side Pakote III,Sta 1+200 –1+800 Suco Leimea-Kraik, Postu Administativu Hatulia A, Municipo Ermera”', 1, '[{\"added\": {}}]', 11, 1),
(7, '2026-11-29 03:26:17.952657', '1', 'Gestaun Projetu	85 Supervizaun Konstrusaun	80 Jestaun Ekipa	80 Planeamentu no BoQ	75 AutoCAD	70 Micr (85%)', 1, '[{\"added\": {}}]', 12, 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(7, 'portfolio', 'contactmessage'),
(8, 'portfolio', 'education'),
(9, 'portfolio', 'experience'),
(10, 'portfolio', 'profile'),
(11, 'portfolio', 'project'),
(12, 'portfolio', 'skill'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Struktur dari tabel `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-11-29 02:33:34.381548'),
(2, 'auth', '0001_initial', '2026-11-29 02:33:35.040029'),
(3, 'admin', '0001_initial', '2026-11-29 02:33:35.218835'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-11-29 02:33:35.230702'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-11-29 02:33:35.242302'),
(6, 'contenttypes', '0002_remove_content_type_name', '2026-11-29 02:33:35.325762'),
(7, 'auth', '0002_alter_permission_name_max_length', '2026-11-29 02:33:35.389432'),
(8, 'auth', '0003_alter_user_email_max_length', '2026-11-29 02:33:35.412960'),
(9, 'auth', '0004_alter_user_username_opts', '2026-11-29 02:33:35.430185'),
(10, 'auth', '0005_alter_user_last_login_null', '2026-11-29 02:33:35.501136'),
(11, 'auth', '0006_require_contenttypes_0002', '2026-11-29 02:33:35.507247'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2026-11-29 02:33:35.523875'),
(13, 'auth', '0008_alter_user_username_max_length', '2026-11-29 02:33:35.541882'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2026-11-29 02:33:35.559461'),
(15, 'auth', '0010_alter_group_name_max_length', '2026-11-29 02:33:35.578591'),
(16, 'auth', '0011_update_proxy_permissions', '2026-11-29 02:33:35.590301'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2026-11-29 02:33:35.606159'),
(18, 'portfolio', '0001_initial', '2026-11-29 02:33:35.702976'),
(19, 'sessions', '0001_initial', '2026-11-29 02:33:35.749942');

-- --------------------------------------------------------

--
-- Struktur dari tabel `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('qqg986ivp7tcqnbizssnomfkqcc6qse3', '.eJxVjEsOwiAUAO_y1oZQAYEu3XsG8j4gVUOT0q6MdzdNutDtzGTekHBba9p6XtIkMMIAp19GyM_cdiEPbPdZ8dzWZSK1J-qwXd1mya_r0f4NKvYKI2ivjWGMxJmjsZwLunOQwrrgEMUbLUTWkGD0XMwFbXbeOpHAgUU0fL4OrDlL:1xXpqE:wu3CC9fXVjt1SKbiJLIEbkQwDrhROVtwQ9TiCNOiknM', '2026-12-14 01:06:02.283331');

-- --------------------------------------------------------

--
-- Struktur dari tabel `portfolio_contactmessage`
--

CREATE TABLE `portfolio_contactmessage` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(254) NOT NULL,
  `subject` varchar(200) NOT NULL,
  `message` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `is_read` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `portfolio_education`
--

CREATE TABLE `portfolio_education` (
  `id` bigint(20) NOT NULL,
  `institution` varchar(200) NOT NULL,
  `level` varchar(100) NOT NULL,
  `start_year` int(10) UNSIGNED NOT NULL CHECK (`start_year` >= 0),
  `end_year` int(10) UNSIGNED DEFAULT NULL CHECK (`end_year` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `portfolio_education`
--

INSERT INTO `portfolio_education` (`id`, `institution`, `level`, `start_year`, `end_year`) VALUES
(1, 'UNIVERSIDADE NACIONAL TIMOR LOROSA\'E (UNTL)', 'L.ENG.INFORMATICA', 2025, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `portfolio_experience`
--

CREATE TABLE `portfolio_experience` (
  `id` bigint(20) NOT NULL,
  `company` varchar(200) NOT NULL,
  `position` varchar(150) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `description` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `portfolio_experience`
--

INSERT INTO `portfolio_experience` (`id`, `company`, `position`, `start_date`, `end_date`, `description`) VALUES
(1, 'JULGON HATUABE, UNIP LDA', 'DIRETOR KOMPANIA', '2022-01-25', NULL, 'SUPERVIZAUN \r\nSei halo supervizaun ba projetu Obra Konstrusaun Moru Protesaun Gabion Mota Leimea-Kraik Left Side Pakote III,Sta 1+200 –1+800 Suco Leimea-Kraik, Postu Administativu Hatulia A, Municipo Ermera” maka hanesan tuir mai:\r\n1.	Kontrolu kualidade iha aspeitu tékniku, sei halo husi ekipa tékniku MOP no kompañia hodi hare direita servisu iha terenu tuir progresu fiziku no espesifikasaun material ne’ebé uza ba nesesidade projeitu.\r\n2.	Fo orientasaun ba traballador sira hodi aselera projeitu ne’ebé ho kualidade no termina tuir nia tempu.\r\n3.	Traballador sira ne’ebé iha interese no abilidade ba servisu gabion nian iha projetu ida ne’e, kompania sei uza badaen profisional ka komunidade profisional iha servisu ida ne’e. \r\nKOODERNASAUN\r\n Durante servisu ida  ne’e la’o kompania tenki iha kordenasaun ne’ebé diak entre traballador sira, autoridade lokal no autoridade relevante sira seluk. Liu-liu enjineru sira ne’ebé destakadu. Nune’e kordena nafatin ho MOP atu implementa servisu iha terenu tuir time schedule ne’ebé maka kompañia subemete ona ba obra nain. Liu kordenasaun ne’ebe diak ho parte sira atu nune’e bele servisu lais ho kualidade diak.\r\nFINALIZAUN PROJEITU\r\nHalo fali quality check ba servisu ne’ebé maka traballador sira konklui tuir dezeñu no BoQ molok submete pagamentu ba Obra nain 100% molok ekipa MOP ba halo espesaun final iha terenu. Hafoin hetan aprovasaun husi tekniku MOP nian bele halo dezmantelasaun ba kontruksaun.');

-- --------------------------------------------------------

--
-- Struktur dari tabel `portfolio_profile`
--

CREATE TABLE `portfolio_profile` (
  `id` bigint(20) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `photo` varchar(100) DEFAULT NULL,
  `title` varchar(150) NOT NULL,
  `intro` longtext NOT NULL,
  `biography` longtext NOT NULL,
  `birth_date` date DEFAULT NULL,
  `address` varchar(200) NOT NULL,
  `email` varchar(254) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `about_description` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `portfolio_profile`
--

INSERT INTO `portfolio_profile` (`id`, `full_name`, `photo`, `title`, `intro`, `biography`, `birth_date`, `address`, `email`, `phone`, `about_description`) VALUES
(1, 'JULINO GONÇALVES', 'profile/ino.png', 'ESTUDANTE', 'Hau estudante ne\'ebé iha interese boot iha dezenvolvimentu website no teknolojia informasaun. Hau gosta aprende Python, Django no MySQL.', 'Hau naran Julino Gonçalves, estudante iha Universidade Nacional Timor Lorosa\'e (UNTL). Hau iha interese iha área programasaun no dezenvolvimentu website, no kontinua aprende atu hasa\'e hau nia abilidade.', '2000-12-06', 'Leimea Craic Hatualia A Ermera', '25072julinogoncalves@gmail.com', '75760102', 'Hau ema ne\'ebé dedikadu, gosta aprende buat foun no bele servisu ho ekipa. Hau hakarak sai programadór profisionál iha futuru.');

-- --------------------------------------------------------

--
-- Struktur dari tabel `portfolio_project`
--

CREATE TABLE `portfolio_project` (
  `id` bigint(20) NOT NULL,
  `name` varchar(200) NOT NULL,
  `description` longtext NOT NULL,
  `image` varchar(100) DEFAULT NULL,
  `technologies` varchar(250) NOT NULL,
  `link` varchar(200) NOT NULL,
  `created_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `portfolio_project`
--

INSERT INTO `portfolio_project` (`id`, `name`, `description`, `image`, `technologies`, `link`, `created_at`) VALUES
(1, 'Obra Konstrusaun Moru Protesaun Gabion Mota Leimea-Kraik Left Side Pakote III,Sta 1+200 –1+800 Suco Leimea-Kraik, Postu Administativu Hatulia A, Municipo Ermera”', 'Iha seksaun ne’e, konkonrente tenki fo esplikasaun ba planu ezekusaun obras ne’e nian tuir rekerementu iha parte II kaderno de encargos. Iha parte ne’e konkorente tenki esplika konaba metodu ezekusaun projetu nian (statement work methods) ho detalus aktividade, rejultadu, responsabilidade no interpendensia aktividade sira ne’e nian tuir BoQ no dezeñu obras nian. \r\n\r\nPRELIMINARIA :\r\nBainhira atu halo konstruksaun kompania iha metodu sira hanesan tuir mai:\r\n\r\n1.	Sei halo uluk kordenasaun ho autoridade lokal sira hanesan xefe aldeia, xefe suku nomos parte siguransa nian hanesan PNTL eskuadra liu-liu OPS iha suku ne’ebé atu halo ezekusaun ba obra ne’ebe sei halo. Liu husi kordensaun ida ne’e hodi hare konaba oinsa servisu ida ne’e atu lao diak no susesu. Nune’e nessesario tebes oinsa atu prepara traballador sira hodi bele partisipa iha projetu “Obra Konstrusaun Moru Protesaun Gabion Mota Leimea-Kraik Left Side Pakote III,Sta 1+200 – 1+800 Suco Leimea-Kraik, Postu Administativu Hatulia A, Municipo Ermera” \r\n2.	Halo avaliasaun ba kontratu hodi hare espesifikasaun ba material ne’ebé maka sei utiliza refere. No servisu tekniku nian hodi hala’o fali plano dezeñu iha terenu bazeia ba kondisaun iha fatin implementasaun projeitu.\r\n3.	Mobilizasaun material ba fatin servisu bazeia ba kalendariu ne’ebe maka iha hodi nune’e labele halo fali emgrafamentu material iha fatin projeitu.\r\n4.	Prepara estanderizaun ba implementasaun no halo jestaun projetu hanesan tuir mai :\r\n\r\n	Plano ba halo relatoriu semanal  tuir progresu  servisu dezeñu no BoQ ne’ebé iha.\r\n	Halo rekrutamentu ba traballador sira\r\n	Supervizaun ba material sira husi projetu nain, konaba espesifikasaun material konstruksaun nian\r\n	Fo mos estimulasaun ou formsaun servisu tekniku nian ba traballador sira, molok sira halo servisu. Atu nune’e bele garante kualidade nomos finalize servisu tuir tempu durasaun ne’ebé  termina iha kontratu.', 'projects/JULGON.PNG', 'Gabion, Konkreto, AutoCAD, BoQ, Microsoft Excel, Jestaun Projetu', '', '2026-11-29 03:20:02.724841');

-- --------------------------------------------------------

--
-- Struktur dari tabel `portfolio_skill`
--

CREATE TABLE `portfolio_skill` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `level` int(10) UNSIGNED NOT NULL CHECK (`level` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `portfolio_skill`
--

INSERT INTO `portfolio_skill` (`id`, `name`, `level`) VALUES
(1, 'Gestaun Projetu	85 Supervizaun Konstrusaun	80 Jestaun Ekipa	80 Planeamentu no BoQ	75 AutoCAD	70 Micr', 85);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indeks untuk tabel `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indeks untuk tabel `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indeks untuk tabel `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indeks untuk tabel `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indeks untuk tabel `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indeks untuk tabel `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indeks untuk tabel `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indeks untuk tabel `portfolio_contactmessage`
--
ALTER TABLE `portfolio_contactmessage`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `portfolio_education`
--
ALTER TABLE `portfolio_education`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `portfolio_experience`
--
ALTER TABLE `portfolio_experience`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `portfolio_profile`
--
ALTER TABLE `portfolio_profile`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `portfolio_project`
--
ALTER TABLE `portfolio_project`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `portfolio_skill`
--
ALTER TABLE `portfolio_skill`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT untuk tabel `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT untuk tabel `portfolio_contactmessage`
--
ALTER TABLE `portfolio_contactmessage`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `portfolio_education`
--
ALTER TABLE `portfolio_education`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `portfolio_experience`
--
ALTER TABLE `portfolio_experience`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `portfolio_profile`
--
ALTER TABLE `portfolio_profile`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `portfolio_project`
--
ALTER TABLE `portfolio_project`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `portfolio_skill`
--
ALTER TABLE `portfolio_skill`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Ketidakleluasaan untuk tabel `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Ketidakleluasaan untuk tabel `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Ketidakleluasaan untuk tabel `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Ketidakleluasaan untuk tabel `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
