--
-- PostgreSQL database dump
--


-- Dumped from database version 19.0
-- Dumped by pg_dump version 19.0

SET
statement_timeout = 0;
SET
lock_timeout = 0;
SET
idle_in_transaction_session_timeout = 0;
SET
transaction_timeout = 0;
SET
client_encoding = 'UTF8';
SET
standard_conforming_strings = on;
SET
check_function_bodies = false;
SET
xmloption = content;
SET
client_min_messages = warning;
SET
row_security = off;

--
-- Data for Name: localized_content; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-profile.completion', 'profile.completion', 'profile', 'overview', 'note', 'id',
        'Detail profil', 'Ringkasan kelengkapan data yang dipakai untuk personalisasi.',
        'Lengkapi field yang tersedia untuk mendapatkan rekomendasi yang lebih personal. Kamu tidak perlu mengisi semua data sekaligus; simpan informasi yang sudah diketahui dan lengkapi sisanya ketika kondisi atau pengukuran berubah.',
        '[{"body": "Field yang sudah diisi digunakan sebagai konteks, bukan sebagai diagnosis.", "title": "Data yang tersedia"}, {"body": "Field yang belum diukur boleh dibiarkan kosong agar aplikasi tidak menebak nilai.", "title": "Data yang kosong"}]',
        10, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-profile.settings', 'profile.settings', 'profile', 'settings', 'action', 'id',
        'Semua pengaturan', 'Akun, notifikasi, privasi, dan bantuan.',
        'Halaman pengaturan menggabungkan kontrol akun, preferensi notifikasi, data kesehatan, privasi, dan bantuan dalam satu navigasi. Gunakan halaman ini ketika kamu ingin mengubah cara FitSense bekerja tanpa mencari menu di banyak tempat.',
        '[{"body": "Perbarui profil, bahasa, tampilan, dan keamanan akun.", "title": "Akun"}, {"body": "Atur pengingat yang disimpan di perangkat ini.", "title": "Notifikasi"}, {"body": "Tinjau izin, ekspor data, penghapusan akun, dan jawaban umum.", "title": "Privasi dan bantuan"}]',
        20, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-profile.notifications', 'profile.notifications', 'profile', 'settings', 'action', 'id',
        'Notifikasi', 'Pilih pengingat yang boleh muncul di perangkat ini.',
        'Preferensi notifikasi disimpan secara lokal. Switch aplikasi menentukan kategori yang ingin kamu terima, sedangkan izin sistem dan pengiriman push tetap mengikuti pengaturan perangkat serta layanan yang tersedia.',
        '[{"body": "Matikan kategori yang tidak diperlukan tanpa menghapus riwayat data.", "title": "Kategori terpisah"}, {"body": "Jika notifikasi tidak muncul, periksa izin aplikasi pada pengaturan perangkat.", "title": "Izin sistem"}]',
        30, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-profile.privacy', 'profile.privacy', 'profile', 'settings', 'action', 'id',
        'Privasi dan keamanan', 'Kelola izin, ekspor data, dan penghapusan akun.',
        'Gunakan halaman privasi untuk meninjau izin lokasi, membaca ringkasan kebijakan, meminta salinan data, dan menghapus akun. Penghapusan akun bersifat permanen dan dapat meminta login ulang Firebase sebelum diproses.',
        '[{"body": "Cabut izin lokasi dari pengaturan sistem kapan saja.", "title": "Izin perangkat"}, {"body": "Simpan informasi yang masih dibutuhkan sebelum menghapus akun.", "title": "Ekspor sebelum menghapus"}]',
        40, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-profile.help', 'profile.help', 'profile', 'settings', 'action', 'id', 'Pusat bantuan',
        'Temukan jawaban dan hubungi dukungan dengan aman.',
        'Pusat bantuan memuat pertanyaan umum tentang profil, notifikasi, hasil kesehatan, dan penghapusan data. Jika masalah belum terjawab, hubungi dukungan dengan email akun, versi aplikasi, dan langkah yang sudah dicoba.',
        '[{"body": "Periksa jawaban yang tersedia agar dukungan dapat menangani masalah yang lebih spesifik.", "title": "Baca sebelum menghubungi"}, {"body": "Jangan sertakan password, token, atau kode verifikasi dalam pesan dukungan.", "title": "Jangan kirim rahasia"}]',
        50, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-profile.completion', 'profile.completion', 'profile', 'overview', 'note', 'en',
        'Profile details', 'A summary of the data used for personalization.',
        'Complete the available fields to receive more personal recommendations. You do not need to fill everything at once; save what you already know and add the rest when your condition or measurements change.',
        '[{"body": "Completed fields provide context, not a diagnosis.", "title": "Available data"}, {"body": "Leave measurements you have not taken empty so the app does not invent values.", "title": "Empty fields"}]',
        10, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-profile.settings', 'profile.settings', 'profile', 'settings', 'action', 'en',
        'All settings', 'Account, notifications, privacy, and help.',
        'The settings hub combines account controls, notification preferences, health data access, privacy, and help in one place. Use it when you want to change how FitSense works without searching through separate menus.',
        '[{"body": "Update your profile, language, appearance, and account security.", "title": "Account"}, {"body": "Choose which reminders are stored on this device.", "title": "Notifications"}, {"body": "Review permissions, data export, account deletion, and common answers.", "title": "Privacy and help"}]',
        20, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-profile.notifications', 'profile.notifications', 'profile', 'settings', 'action', 'en',
        'Notifications', 'Choose which reminders may appear on this device.',
        'Notification preferences are stored locally. App switches decide which categories you want to receive, while system permission and push delivery still follow device settings and available services.',
        '[{"body": "Turn off categories you do not need without deleting your history.", "title": "Separate categories"}, {"body": "If notifications do not appear, check the app permission in device settings.", "title": "System permission"}]',
        30, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-profile.privacy', 'profile.privacy', 'profile', 'settings', 'action', 'en',
        'Privacy and security', 'Manage permissions, data export, and account deletion.',
        'Use the privacy page to review location permission, read the policy summary, request a copy of your data, and delete your account. Account deletion is permanent and may require a recent Firebase login before it can proceed.',
        '[{"body": "Revoke location permission from system settings at any time.", "title": "Device permissions"}, {"body": "Save any information you still need before removing the account.", "title": "Export before deleting"}]',
        40, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-profile.help', 'profile.help', 'profile', 'settings', 'action', 'en', 'Help center',
        'Find answers and contact support safely.',
        'The help center covers common questions about profiles, notifications, health results, and data deletion. If an issue remains unresolved, contact support with your account email, app version, and the steps you already tried.',
        '[{"body": "Check the available answers so support can focus on the specific problem.", "title": "Read first"}, {"body": "Do not include passwords, tokens, or verification codes in support messages.", "title": "Never send secrets"}]',
        50, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-settings.hero', 'settings.hero', 'settings', 'overview', 'hero', 'id', 'Pusat pengaturan',
        'Kelola akun FitSense, preferensi, dan kontrol datamu.',
        'Preferensi lokal tersimpan di perangkat ini. Aksi profil dan akun memakai layanan terhubung saat tersedia, sedangkan konten bantuan dimuat dari backend agar dapat diperbarui tanpa merilis ulang aplikasi.',
        '[{"body": "Bahasa, tema, dan switch notifikasi disimpan di perangkat.", "title": "Preferensi lokal"}, {"body": "Profil dan aktivitas disinkronkan melalui layanan backend saat koneksi tersedia.", "title": "Data akun"}, {"body": "Buka halaman domain dari satu pusat navigasi yang ringkas.", "title": "Kontrol terpusat"}]',
        10, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-settings.account', 'settings.account', 'settings', 'sections', 'action', 'id', 'Akun',
        'Edit profil, bahasa, tampilan, dan keamanan akun.',
        'Halaman akun menggabungkan identitas profil, pilihan bahasa dan tema, serta informasi keamanan. Periksa kembali data sebelum menyimpan karena perubahan profil memengaruhi konteks rekomendasi dan ringkasan kesehatan.',
        '[{"body": "Perbarui nama, username, bio, data tubuh, tujuan, dan tingkat aktivitas.", "title": "Identitas"}, {"body": "Pilih Bahasa Indonesia atau English untuk antarmuka dan konten backend.", "title": "Bahasa"}, {"body": "Pilih tema sistem, terang, atau gelap sesuai lingkungan.", "title": "Tampilan"}]',
        20, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-settings.notifications', 'settings.notifications', 'settings', 'sections', 'action', 'id',
        'Notifikasi', 'Simpan preferensi pengingat dan insight di perangkat ini.',
        'Atur kategori notifikasi yang ingin diterima, termasuk pengingat latihan, peringatan kesehatan, insight mingguan, dan informasi produk. Preferensi ini tidak mengubah data riwayat atau hasil skrining.',
        '[{"body": "Matikan semua kategori tanpa menghapus preferensi masing-masing.", "title": "Switch utama"}, {"body": "Tunda notifikasi non-darurat pada waktu istirahat.", "title": "Jam tenang"}]',
        30, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-settings.health', 'settings.health', 'settings', 'sections', 'action', 'id',
        'Kesehatan & data', 'Buka data tubuh, riwayat, skrining, dan nutrisi.',
        'Pusat kesehatan menyatukan pencatatan data tubuh, riwayat pengukuran, tujuan, penilaian kesehatan, pemeriksa gejala, dan nutrisi. Setiap fitur menampilkan keterbatasan dan tidak menggantikan pemeriksaan medis.',
        '[{"body": "Masukkan pengukuran dengan satuan dan waktu yang benar.", "title": "Catat"}, {"body": "Baca tren dan kualitas data sebelum menarik kesimpulan.", "title": "Tinjau"}, {"body": "Gunakan hasil sebagai bahan diskusi, bukan diagnosis.", "title": "Skrining"}]',
        40, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-settings.privacy', 'settings.privacy', 'settings', 'sections', 'action', 'id',
        'Privasi & keamanan', 'Tinjau izin, kebijakan, ekspor, dan penghapusan.',
        'Halaman privasi menjelaskan izin perangkat, penggunaan data, dan siklus hidup akun. Sebelum menghapus akun, ekspor informasi yang masih dibutuhkan dan pahami bahwa tindakan tersebut tidak dapat dibatalkan.',
        '[{"body": "Kelola akses lokasi untuk aktivitas yang membutuhkan rute.", "title": "Izin"}, {"body": "Minta salinan data melalui dukungan sampai endpoint otomatis tersedia.", "title": "Ekspor"}, {"body": "Konfirmasi penghapusan akun dan selesaikan login ulang bila diminta.", "title": "Penghapusan"}]',
        50, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-settings.help', 'settings.help', 'settings', 'sections', 'action', 'id',
        'Bantuan & tentang', 'Baca FAQ, dukungan, lisensi, dan informasi versi.',
        'Pusat bantuan menyediakan jawaban atas pertanyaan umum, alamat dukungan, lisensi open source, dan informasi versi aplikasi. Sertakan versi serta bahasa aktif ketika melaporkan masalah agar penanganan lebih cepat.',
        '[{"body": "Periksa pertanyaan umum sebelum menghubungi dukungan.", "title": "FAQ"}, {"body": "Kirim langkah reproduksi tanpa menyertakan password atau token.", "title": "Dukungan"}, {"body": "Lihat atribusi komponen open source yang digunakan aplikasi.", "title": "Lisensi"}]',
        60, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-settings.hero', 'settings.hero', 'settings', 'overview', 'hero', 'en', 'Settings center',
        'Manage your FitSense account, preferences, and data controls.',
        'Local preferences remain on this device. Profile and account actions use connected services when available, while help content is loaded from the backend so it can be updated without releasing a new app build.',
        '[{"body": "Language, theme, and notification switches are stored on the device.", "title": "Local preferences"}, {"body": "Profile and activity sync through backend services when connectivity is available.", "title": "Account data"}, {"body": "Open each domain from one concise navigation hub.", "title": "Central control"}]',
        10, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-settings.account', 'settings.account', 'settings', 'sections', 'action', 'en', 'Account',
        'Edit profile, language, appearance, and account security.',
        'The account page combines profile identity, language and theme choices, and security information. Review the data before saving because profile changes affect recommendation context and health summaries.',
        '[{"body": "Update your name, username, bio, body data, goals, and activity level.", "title": "Identity"}, {"body": "Choose Bahasa Indonesia or English for the interface and backend content.", "title": "Language"}, {"body": "Choose system, light, or dark mode for your environment.", "title": "Appearance"}]',
        20, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-settings.notifications', 'settings.notifications', 'settings', 'sections', 'action', 'en',
        'Notifications', 'Save reminders and insight preferences on this device.',
        'Choose which notification categories you want to receive, including workout reminders, health alerts, weekly insights, and product information. These preferences do not change history or screening results.',
        '[{"body": "Turn off every category without deleting each individual preference.", "title": "Master switch"}, {"body": "Delay non-urgent notifications during rest periods.", "title": "Quiet hours"}]',
        30, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-settings.health', 'settings.health', 'settings', 'sections', 'action', 'en',
        'Health & data', 'Open body metrics, history, screening, and nutrition.',
        'The health hub combines body data entry, measurement history, goals, health assessment, symptom checking, and nutrition. Every feature states its limits and does not replace a medical examination.',
        '[{"body": "Enter measurements with the correct unit and time.", "title": "Record"}, {"body": "Read trends and data quality before drawing conclusions.", "title": "Review"}, {"body": "Use results as discussion material, not a diagnosis.", "title": "Screen"}]',
        40, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-settings.privacy', 'settings.privacy', 'settings', 'sections', 'action', 'en',
        'Privacy & security', 'Review permissions, policy, export, and deletion.',
        'The privacy page explains device permissions, data use, and the account lifecycle. Before deleting your account, export any information you still need and understand that the action cannot be undone.',
        '[{"body": "Manage location access for activities that need a route.", "title": "Permissions"}, {"body": "Request a copy of your data through support until an automated endpoint is available.", "title": "Export"}, {"body": "Confirm account deletion and complete a recent login when requested.", "title": "Deletion"}]',
        50, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-settings.help', 'settings.help', 'settings', 'sections', 'action', 'en', 'Help & about',
        'Read FAQs, support details, licenses, and version information.',
        'The help center provides answers to common questions, the support address, open-source licenses, and app version information. Include your version and active language when reporting a problem so it can be handled faster.',
        '[{"body": "Check common questions before contacting support.", "title": "FAQ"}, {"body": "Send reproduction steps without passwords or tokens.", "title": "Support"}, {"body": "View attribution for the open-source components used by the app.", "title": "Licenses"}]',
        60, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-account.hero', 'account.hero', 'account', 'overview', 'hero', 'id', 'Pengaturan akun',
        'Kelola identitas, preferensi, dan cara FitSense berinteraksi denganmu.',
        'Gunakan halaman ini untuk memastikan informasi akun tetap akurat. Data profil yang lengkap membantu FitSense menyusun rekomendasi latihan dan ringkasan kesehatan yang lebih relevan, tanpa mengubahnya menjadi diagnosis medis.',
        '[{"body": "Nama, username, tujuan, dan data tubuh dipakai sebagai konteks personalisasi.", "title": "Profil yang konsisten"}, {"body": "Bahasa dan tampilan disimpan di perangkat, sedangkan profil utama disinkronkan ke backend saat kamu menyimpannya.", "title": "Preferensi tersimpan"}, {"body": "Kamu dapat memperbarui profil atau keluar dari akun kapan saja.", "title": "Kontrol tetap di tanganmu"}]',
        10, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-account.hero', 'account.hero', 'account', 'overview', 'hero', 'en', 'Account settings',
        'Manage your identity, preferences, and the way FitSense interacts with you.',
        'Use this page to keep account information accurate. A complete profile helps FitSense create more relevant workout recommendations and health summaries without turning them into a medical diagnosis.',
        '[{"body": "Your name, username, goals, and body data provide context for personalization.", "title": "Consistent profile"}, {"body": "Language and appearance are stored on the device, while the main profile syncs to the backend when saved.", "title": "Saved preferences"}, {"body": "Update your profile or sign out whenever you need.", "title": "You stay in control"}]',
        10, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-account.profile', 'account.profile', 'account', 'profile', 'item', 'id', 'Edit profil',
        'Perbarui nama, username, bio, data tubuh, tujuan, dan tingkat aktivitas.',
        'Lengkapi informasi secara bertahap. Kolom wajib ditandai oleh formulir. Data tubuh yang tidak diketahui boleh dibiarkan kosong; FitSense tidak akan menebak nilai yang belum pernah kamu ukur.',
        '[{"body": "Gunakan nama yang mudah dikenali dan username yang tidak membocorkan informasi sensitif.", "title": "Nama dan username"}, {"body": "Masukkan tinggi dan berat terbaru dengan satuan yang benar agar BMI dan rekomendasi tidak keliru.", "title": "Data tubuh"}, {"body": "Pilih tujuan yang paling mendekati kondisi saat ini; pilihan ini dapat diubah ketika prioritasmu berubah.", "title": "Tujuan dan aktivitas"}]',
        20, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-account.profile', 'account.profile', 'account', 'profile', 'item', 'en', 'Edit profile',
        'Update your name, username, bio, body data, goals, and activity level.',
        'Complete information gradually. Required fields are marked by the form. Unknown body data can remain empty; FitSense will not invent values that you have not measured.',
        '[{"body": "Use a recognizable name and a username that does not reveal sensitive information.", "title": "Name and username"}, {"body": "Enter current height and weight with the correct units so BMI and recommendations are not misleading.", "title": "Body data"}, {"body": "Choose what best describes your current situation; you can change it when your priorities change.", "title": "Goals and activity"}]',
        20, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-account.email', 'account.email', 'account', 'profile', 'item', 'id', 'Email akun',
        'Email dari penyedia login digunakan sebagai identitas akun FitSense.',
        'Email ditampilkan sebagai informasi akun dan tidak dapat diubah dari formulir profil biasa. Jika alamat email atau akses Google bermasalah, gunakan pusat bantuan agar proses pemulihan dapat diverifikasi dengan aman.',
        '[{"body": "Jangan bagikan token, kode verifikasi, atau kata sandi kepada siapa pun.", "title": "Privasi"}, {"body": "Hubungi dukungan dari alamat email yang masih dapat kamu akses dan jelaskan masalahnya.", "title": "Akses hilang"}]',
        30, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-account.email', 'account.email', 'account', 'profile', 'item', 'en', 'Account email',
        'Your identity provider email is used as your FitSense account identity.',
        'The email is displayed as account information and cannot be changed from the regular profile form. If your Google access or email is affected, use the help center so recovery can be handled safely.',
        '[{"body": "Never share tokens, verification codes, or passwords.", "title": "Privacy"}, {"body": "Contact support from an email address you can still access and explain the problem.", "title": "Lost access"}]',
        30, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-account.language', 'account.language', 'account', 'preferences', 'item', 'id', 'Bahasa',
        'Pilih Bahasa Indonesia atau English untuk antarmuka dan respons API.',
        'Saat bahasa diubah, aplikasi mengirim locale aktif ke backend melalui header Accept-Language. Konten yang tersedia dari database akan dimuat ulang dalam bahasa pilihanmu.',
        '[{"body": "Pilihan default FitSense untuk perangkat dan akun baru.", "title": "Bahasa Indonesia"}, {"body": "Gunakan English bila kamu ingin membaca istilah latihan dan kesehatan dalam bahasa Inggris.", "title": "English"}]',
        40, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-account.language', 'account.language', 'account', 'preferences', 'item', 'en', 'Language',
        'Choose Bahasa Indonesia or English for the interface and API responses.',
        'When the language changes, the app sends the active locale to the backend through the Accept-Language header. Database content is reloaded in your chosen language when available.',
        '[{"body": "The default FitSense choice for new devices and accounts.", "title": "Bahasa Indonesia"}, {"body": "Choose English when you prefer workout and health terminology in English.", "title": "English"}]',
        40, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-account.appearance', 'account.appearance', 'account', 'preferences', 'item', 'id',
        'Tampilan', 'Atur tema sistem, terang, atau gelap sesuai kondisi lingkungan.',
        'Tema hanya memengaruhi cara aplikasi ditampilkan di perangkat ini. Tema tidak mengubah data akun, pengaturan kesehatan, atau isi yang tersimpan di backend.',
        '[{"body": "Mengikuti pengaturan tema pada perangkat.", "title": "Sistem"}, {"body": "Menggunakan latar terang untuk kondisi siang atau ruangan terang.", "title": "Terang"}, {"body": "Mengurangi cahaya antarmuka ketika digunakan pada lingkungan redup.", "title": "Gelap"}]',
        50, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-account.appearance', 'account.appearance', 'account', 'preferences', 'item', 'en',
        'Appearance', 'Choose system, light, or dark mode for the environment around you.',
        'Appearance only changes how the app is rendered on this device. It does not change account data, health settings, or content stored in the backend.',
        '[{"body": "Follows the device theme setting.", "title": "System"}, {"body": "Uses a light interface for daytime or bright rooms.", "title": "Light"}, {"body": "Reduces interface brightness in dim environments.", "title": "Dark"}]',
        50, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-account.security', 'account.security', 'account', 'security', 'note', 'id',
        'Keamanan akun', 'FitSense menggunakan Firebase Authentication untuk sesi login.',
        'Jaga keamanan perangkat dan akun Google yang terhubung. FitSense tidak meminta password Google di dalam aplikasi. Saat selesai memakai perangkat bersama, gunakan tombol Keluar agar cache dan antrean sinkronisasi lokal dibersihkan.',
        '[{"body": "Aktifkan kunci layar dan jangan menyimpan sesi pada perangkat yang dipakai bersama.", "title": "Perangkat pribadi"}, {"body": "Keluar dari akun setelah menggunakan perangkat umum atau setelah meminjamkan perangkat.", "title": "Sesi yang aman"}]',
        60, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-account.security', 'account.security', 'account', 'security', 'note', 'en',
        'Account security', 'FitSense uses Firebase Authentication for login sessions.',
        'Protect the connected Google account and the device. FitSense never asks for your Google password inside the app. When using a shared device, sign out so local cache and pending sync data are cleared.',
        '[{"body": "Use a screen lock and avoid keeping a session on a shared device.", "title": "Personal device"}, {"body": "Sign out after using a public or borrowed device.", "title": "Safe session"}]',
        60, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-notifications.hero', 'notifications.hero', 'notifications', 'overview', 'hero', 'id',
        'Pengaturan notifikasi', 'Pilih pengingat dan informasi apa yang boleh muncul di perangkat ini.',
        'Preferensi notifikasi pada halaman ini disimpan secara lokal. Switch mengatur pilihanmu, tetapi izin notifikasi sistem dan kemampuan pengiriman push tetap bergantung pada pengaturan perangkat serta layanan backend.',
        '[{"body": "Mematikan satu kategori tidak menghapus riwayat latihan atau data kesehatan.", "title": "Kamu dapat mengubahnya kapan saja"}, {"body": "Peringatan hanya membantu mengingatkan peninjauan data; jangan gunakan sebagai pengganti layanan medis.", "title": "Notifikasi kesehatan bukan diagnosis"}]',
        10, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-notifications.hero', 'notifications.hero', 'notifications', 'overview', 'hero', 'en',
        'Notification settings', 'Choose which reminders and information may appear on this device.',
        'Preferences on this page are stored locally. Switches record your choice, while system notification permission and push delivery still depend on device settings and available backend services.',
        '[{"body": "Turning off a category does not delete workout or health history.", "title": "Change anytime"}, {"body": "Alerts help you remember to review data; they are not a replacement for medical care.", "title": "Health notifications are not diagnoses"}]',
        10, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-notifications.master', 'notifications.master', 'notifications', 'categories', 'item', 'id',
        'Semua notifikasi', 'Aktifkan atau nonaktifkan seluruh kategori notifikasi FitSense.',
        'Ketika switch utama dimatikan, kategori di bawahnya tetap menyimpan preferensi terakhir tetapi tidak dianggap aktif oleh aplikasi. Nyalakan kembali untuk memakai pengaturan kategori sebelumnya.',
        '[{"body": "Kategori yang kamu pilih dapat digunakan untuk pengingat lokal atau push ketika layanan terkait tersedia.", "title": "Aktif"}, {"body": "FitSense tidak menampilkan pengingat dari kategori yang dikendalikan oleh switch utama.", "title": "Nonaktif"}]',
        20, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-notifications.master', 'notifications.master', 'notifications', 'categories', 'item', 'en',
        'All notifications', 'Enable or disable every FitSense notification category.',
        'When the master switch is off, each category keeps its last preference but is not considered active by the app. Turn it back on to reuse those category preferences.',
        '[{"body": "Your selected categories may be used for local reminders or push when the related service is available.", "title": "On"}, {"body": "FitSense does not show reminders controlled by the master switch.", "title": "Off"}]',
        20, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-notifications.workout', 'notifications.workout', 'notifications', 'categories', 'item',
        'id', 'Pengingat latihan', 'Pengingat sesi, target aktivitas, pemanasan, dan istirahat.',
        'Gunakan pengingat ini untuk menjaga konsistensi tanpa memaksa target. Jadwal ideal harus menyesuaikan energi, waktu, kondisi kesehatan, dan kemampuanmu pada hari tersebut.',
        '[{"body": "Mengingatkan rencana latihan yang belum dimulai.", "title": "Sesi latihan"}, {"body": "Mengingatkan jeda dan pemulihan agar beban latihan tidak berlebihan.", "title": "Istirahat"}]',
        30, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-notifications.workout', 'notifications.workout', 'notifications', 'categories', 'item',
        'en', 'Workout reminders', 'Reminders for sessions, activity goals, warm-ups, and rest.',
        'Use reminders to support consistency without forcing a target. An appropriate schedule should account for energy, time, health, and ability on that day.',
        '[{"body": "Reminds you about a planned session that has not started.", "title": "Training session"}, {"body": "Reminds you to pause and recover so training load does not become excessive.", "title": "Rest"}]',
        30, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-notifications.health', 'notifications.health', 'notifications', 'categories', 'item', 'id',
        'Peringatan kesehatan', 'Pengingat untuk meninjau pengukuran, gejala, dan hasil skrining.',
        'Peringatan kesehatan bersifat informasional. Nilai yang tampak tidak biasa perlu diperiksa ulang dengan alat yang sesuai dan, bila perlu, dibicarakan dengan tenaga kesehatan.',
        '[{"body": "Periksa waktu pengukuran dan sumber data sebelum menarik kesimpulan.", "title": "Data terbaru"}, {"body": "Jika gejala berat atau memburuk, cari bantuan darurat dan jangan menunggu notifikasi aplikasi.", "title": "Tanda bahaya"}]',
        40, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-notifications.health', 'notifications.health', 'notifications', 'categories', 'item', 'en',
        'Health alerts', 'Reminders to review measurements, symptoms, and screening results.',
        'Health alerts are informational. An unusual value should be rechecked with a suitable device and, when appropriate, discussed with a healthcare professional.',
        '[{"body": "Check measurement time and source before drawing conclusions.", "title": "Recent data"}, {"body": "If symptoms are severe or worsening, seek emergency help and do not wait for an app notification.", "title": "Warning signs"}]',
        40, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-notifications.insights', 'notifications.insights', 'notifications', 'categories', 'item',
        'id', 'Insight mingguan', 'Ringkasan kebiasaan, tren aktivitas, dan progres mingguan.',
        'Insight dirancang untuk membantu melihat pola, bukan memberi penilaian mutlak. Data yang sedikit, stale, atau bertentangan dapat menghasilkan ringkasan terbatas atau tidak menghasilkan insight.',
        '[{"body": "Lihat perubahan dari beberapa hari atau minggu, bukan satu angka saja.", "title": "Pola"}, {"body": "Pertimbangkan tidur, stres, penyakit, perjalanan, dan perubahan jadwal saat membaca tren.", "title": "Konteks"}]',
        50, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-notifications.insights', 'notifications.insights', 'notifications', 'categories', 'item',
        'en', 'Weekly insights', 'A weekly summary of habits, activity trends, and progress.',
        'Insights help you notice patterns rather than provide absolute judgments. Sparse, stale, or conflicting data may produce a limited summary or no insight.',
        '[{"body": "Review changes across several days or weeks rather than one number.", "title": "Patterns"}, {"body": "Consider sleep, stress, illness, travel, and schedule changes when reading a trend.", "title": "Context"}]',
        50, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-notifications.marketing', 'notifications.marketing', 'notifications', 'categories', 'item',
        'id', 'Promosi dan produk', 'Tips produk, fitur baru, dan informasi promosi FitSense.',
        'Kategori ini terpisah dari pengingat latihan dan peringatan kesehatan. Mematikannya tidak memengaruhi fitur inti, penyimpanan data, atau keamanan akun.',
        '[{"body": "Matikan kategori ini bila kamu hanya ingin menerima informasi yang berhubungan langsung dengan penggunaan aplikasi.", "title": "Lebih sedikit gangguan"}]',
        60, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-notifications.marketing', 'notifications.marketing', 'notifications', 'categories', 'item',
        'en', 'Promotions and product news', 'Product tips, new features, and FitSense promotion information.',
        'This category is separate from workout reminders and health alerts. Turning it off does not affect core features, data storage, or account security.',
        '[{"body": "Turn it off when you only want information directly related to using the app.", "title": "Less noise"}]',
        60, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-notifications.delivery', 'notifications.delivery', 'notifications', 'delivery', 'section',
        'id', 'Cara notifikasi dikirim', 'Pahami perbedaan preferensi aplikasi dan izin sistem.',
        'Switch di FitSense menyatakan preferensimu. Sistem operasi dapat tetap memblokir notifikasi, membatasi aktivitas latar belakang, atau menunda pengiriman untuk menghemat baterai.',
        '[{"body": "Pastikan izin notifikasi aplikasi aktif pada pengaturan perangkat.", "title": "Izin sistem"}, {"body": "Mode hemat baterai ekstrem dapat menunda pengingat terjadwal.", "title": "Baterai"}, {"body": "Push notification memerlukan koneksi dan konfigurasi layanan yang tersedia.", "title": "Koneksi"}]',
        70, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-notifications.delivery', 'notifications.delivery', 'notifications', 'delivery', 'section',
        'en', 'How notifications are delivered',
        'Understand the difference between app preferences and system permission.',
        'A FitSense switch records your preference. The operating system may still block notifications, limit background activity, or delay delivery to save battery.',
        '[{"body": "Make sure app notifications are enabled in device settings.", "title": "System permission"}, {"body": "Extreme battery saver modes can delay scheduled reminders.", "title": "Battery"}, {"body": "Push notifications require a connection and an available service configuration.", "title": "Connectivity"}]',
        70, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-notifications.quiet_hours', 'notifications.quiet_hours', 'notifications', 'delivery',
        'item', 'id', 'Jam tenang', 'Tunda notifikasi non-darurat pada waktu istirahat.',
        'Jam tenang membantu mengurangi gangguan. Pengaturan ini tidak boleh dipakai untuk menunda bantuan medis atau mengabaikan gejala serius.',
        '[{"body": "Pilih rentang waktu tidur atau fokus yang paling sesuai dengan rutinitasmu.", "title": "Atur sesuai kebiasaan"}, {"body": "Untuk kondisi darurat, hubungi layanan darurat secara langsung.", "title": "Tetap waspada"}]',
        80, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-notifications.quiet_hours', 'notifications.quiet_hours', 'notifications', 'delivery',
        'item', 'en', 'Quiet hours', 'Delay non-urgent notifications during rest periods.',
        'Quiet hours reduce interruptions. They must never be used to delay medical help or ignore serious symptoms.',
        '[{"body": "Choose the rest or focus window that matches your routine.", "title": "Fit your routine"}, {"body": "For an emergency, contact emergency services directly.", "title": "Stay alert"}]',
        80, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-notifications.storage', 'notifications.storage', 'notifications', 'delivery', 'note', 'id',
        'Penyimpanan preferensi', 'Preferensi ini tersimpan di perangkat yang sedang digunakan.',
        'Jika kamu mengganti perangkat atau menghapus data aplikasi, preferensi lokal dapat kembali ke nilai awal. Status akun dan data utama tetap mengikuti layanan backend sesuai kebijakan penyimpanan.',
        '[{"body": "Periksa kembali semua switch setelah login di perangkat baru.", "title": "Perangkat baru"}]', 90,
        'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-notifications.storage', 'notifications.storage', 'notifications', 'delivery', 'note', 'en',
        'Preference storage', 'These preferences are stored on the device currently in use.',
        'If you change devices or clear app data, local preferences may return to their defaults. Account and primary data follow the backend according to its storage policy.',
        '[{"body": "Review every switch after signing in on a new device.", "title": "New device"}]', 90, 'settings-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-health.hero', 'health.hero', 'health', 'overview', 'hero', 'id', 'Kesehatan & data',
        'Satu tempat untuk mencatat, membaca, dan meninjau data tubuhmu.',
        'Gunakan pusat ini untuk membuka data tubuh, riwayat pengukuran, tujuan, skrining kesehatan, pemeriksa gejala, dan nutrisi. FitSense hanya menyajikan informasi pendukung dan tidak melakukan pemeriksaan organ secara langsung.',
        '[{"body": "Gunakan satuan yang benar dan catat sumber pengukuran bila tersedia.", "title": "Masukkan data yang dapat dipercaya"}, {"body": "Data stale, konflik, atau tidak cukup dapat membuat hasil abstain atau terbatas.", "title": "Periksa kualitas data"}, {"body": "Skrining bukan diagnosis, resep, atau keputusan perawatan.", "title": "Gunakan penilaian dengan hati-hati"}]',
        10, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-health.hero', 'health.hero', 'health', 'overview', 'hero', 'en', 'Health & data',
        'One place to record, read, and review your body data.',
        'Use this hub to open body metrics, measurement history, goals, health screening, symptom checking, and nutrition. FitSense provides supporting information and does not directly examine organs.',
        '[{"body": "Use the correct unit and record the measurement source when available.", "title": "Use trustworthy data"}, {"body": "Stale, conflicting, or insufficient data can make results abstain or remain limited.", "title": "Check data quality"}, {"body": "Screening is not a diagnosis, prescription, or care decision.", "title": "Use assessments carefully"}]',
        10, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-health.center', 'health.center', 'health', 'overview', 'section', 'id',
        'Pusat data kesehatan', 'Buka domain di bawah untuk mencatat atau meninjau informasi.',
        'Setiap domain memiliki tujuan dan keterbatasan sendiri. Gunakan data terbaru yang diukur dengan benar, simpan konteks seperti sumber dan waktu, dan jangan menganggap satu nilai sebagai kesimpulan kondisi kesehatanmu.',
        '[{"body": "Masukkan data pada domain yang sesuai agar riwayat tetap terstruktur.", "title": "Pencatatan"}, {"body": "Bandingkan beberapa pengukuran dan perhatikan konteks sebelum menyimpulkan tren.", "title": "Peninjauan"}]',
        15, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-health.center', 'health.center', 'health', 'overview', 'section', 'en',
        'Health data center', 'Open a domain below to record or review information.',
        'Each domain has its own purpose and limits. Use current, correctly measured data, keep context such as source and time, and avoid treating a single value as a conclusion about your health.',
        '[{"body": "Enter data in the matching domain so history stays structured.", "title": "Recording"}, {"body": "Compare several measurements and consider context before concluding a trend.", "title": "Review"}]',
        15, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-health.body_metrics', 'health.body_metrics', 'health', 'records', 'item', 'id',
        'Data tubuh', 'Berat, tinggi, komposisi tubuh, lingkar pinggang, dan metrik terkait.',
        'Data tubuh membantu menghitung metrik turunan seperti BMI atau rentang berat referensi. Nilai tersebut adalah estimasi berbasis input, bukan pengukuran langsung kondisi organ atau komposisi tubuh yang sempurna.',
        '[{"body": "Gunakan waktu dan kondisi pengukuran yang serupa ketika membandingkan tren.", "title": "Konsistensi"}, {"body": "Kamu dapat menyimpan sebagian data tanpa mengisi semua kolom.", "title": "Kelengkapan"}]',
        20, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-health.body_metrics', 'health.body_metrics', 'health', 'records', 'item', 'en',
        'Body metrics', 'Weight, height, body composition, waist, and related measurements.',
        'Body data supports derived metrics such as BMI or reference weight ranges. These are input-based estimates, not perfect direct measurements of organ health or body composition.',
        '[{"body": "Use similar measurement conditions when comparing trends.", "title": "Consistency"}, {"body": "You can save some data without filling every field.", "title": "Completeness"}]',
        20, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-health.measurements', 'health.measurements', 'health', 'records', 'item', 'id',
        'Riwayat pengukuran',
        'Tinjau denyut nadi, tekanan darah, gula darah, SpO₂, suhu, tidur, dan catatan kesehatan.',
        'Riwayat membantu melihat urutan waktu dan sumber pengukuran. Satu nilai tidak cukup untuk menyimpulkan kondisi; perhatikan tren, waktu, konteks, serta kualitas alat.',
        '[{"body": "Bedakan input manual, wearable, dan sumber lain agar konteks tetap jelas.", "title": "Sumber data"}, {"body": "Tanggal dan waktu membantu membedakan kondisi istirahat, setelah olahraga, atau saat sedang sakit.", "title": "Waktu pengukuran"}, {"body": "Jika nilai terlihat tidak masuk akal, ulangi pengukuran sesuai petunjuk alat.", "title": "Periksa ulang"}]',
        30, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-health.measurements', 'health.measurements', 'health', 'records', 'item', 'en',
        'Measurement history',
        'Review heart rate, blood pressure, glucose, SpO2, temperature, sleep, and health notes.',
        'History helps show order and source over time. One value is not enough to infer a condition; consider trends, time, context, and device quality.',
        '[{"body": "Separate manual, wearable, and other input so context remains clear.", "title": "Data source"}, {"body": "Time helps distinguish rest, post-exercise, and illness conditions.", "title": "Measurement time"}, {"body": "If a value looks implausible, repeat it according to the device instructions.", "title": "Recheck"}]',
        30, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-health.goals', 'health.goals', 'health', 'planning', 'item', 'id', 'Goals dan target',
        'Atur sasaran latihan, aktivitas, berat, kebiasaan, dan progres.',
        'Target yang baik cukup spesifik untuk diikuti tetapi tetap dapat disesuaikan. FitSense menampilkan progres berdasarkan data yang tersedia dan tidak menganggap target tercapai bila bukti belum cukup.',
        '[{"body": "Pilih sasaran yang sesuai dengan waktu, pengalaman, dan kondisi fisikmu.", "title": "Mulai realistis"}, {"body": "Ubah target ketika jadwal, prioritas, atau kondisi kesehatan berubah.", "title": "Tinjau berkala"}]',
        40, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-health.goals', 'health.goals', 'health', 'planning', 'item', 'en', 'Goals and targets',
        'Set training, activity, weight, habit, and progress targets.',
        'Good targets are specific enough to follow but flexible enough to adapt. FitSense shows progress from available evidence and does not treat a goal as achieved when evidence is missing.',
        '[{"body": "Choose a target that matches your time, experience, and physical condition.", "title": "Start realistically"}, {"body": "Change it when your schedule, priorities, or health changes.", "title": "Review regularly"}]',
        40, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-health.assessment', 'health.assessment', 'health', 'screening', 'item', 'id',
        'Penilaian kesehatan', 'Ringkasan skrining berbasis data vital, tubuh, aktivitas, dan profil.',
        'Penilaian menggunakan aturan deterministik dan, bila tersedia serta tervalidasi, layanan intelligence. Hasil berisi status, kualitas data, confidence, sumber, keterbatasan, dan anjuran untuk meninjau bersama tenaga kesehatan.',
        '[{"body": "Jangan gunakan hasil untuk mengganti diagnosis, pemeriksaan, atau keputusan terapi.", "title": "Bukan diagnosis"}, {"body": "FitSense dapat menyatakan data tidak cukup atau konflik daripada mengarang kesimpulan.", "title": "Abstain bila perlu"}]',
        50, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-health.assessment', 'health.assessment', 'health', 'screening', 'item', 'en',
        'Health assessment', 'A screening summary based on vital signs, body data, activity, and profile.',
        'The assessment uses deterministic rules and, where available and validated, intelligence services. Results include status, data quality, confidence, sources, limitations, and prompts to review with a healthcare professional.',
        '[{"body": "Do not use the result to replace diagnosis, examination, or treatment decisions.", "title": "Not a diagnosis"}, {"body": "FitSense can report insufficient or conflicting data instead of inventing a conclusion.", "title": "May abstain"}]',
        50, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-health.symptoms', 'health.symptoms', 'health', 'screening', 'item', 'id',
        'Pemeriksa gejala', 'Catat gejala, durasi, dan tingkat keparahan untuk skrining edukatif.',
        'Pemeriksa gejala mengelompokkan kemungkinan pola secara terbatas berdasarkan katalog aturan. Ia tidak memeriksa organ, tidak memastikan penyakit, dan tidak memberi resep.',
        '[{"body": "Cari bantuan darurat bila gejala berat, mendadak, atau memburuk.", "title": "Gejala berat"}, {"body": "Masukkan durasi dan severity dengan jujur; jangan memilih gejala hanya agar hasil muncul.", "title": "Catatan lengkap"}]',
        60, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-health.symptoms', 'health.symptoms', 'health', 'screening', 'item', 'en',
        'Symptom checker', 'Record symptoms, duration, and severity for educational screening.',
        'The checker groups limited possible patterns from a rules catalog. It does not examine organs, confirm a disease, or prescribe treatment.',
        '[{"body": "Seek emergency help if symptoms are severe, sudden, or worsening.", "title": "Severe symptoms"}, {"body": "Enter duration and severity honestly; do not select symptoms simply to produce a result.", "title": "Complete notes"}]',
        60, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-health.nutrition', 'health.nutrition', 'health', 'planning', 'item', 'id', 'Nutrisi',
        'Catat makanan dan minuman untuk melihat kebiasaan harian.',
        'Catatan nutrisi membantu refleksi kebiasaan, bukan menggantikan konsultasi ahli gizi. Perhatikan alergi, kondisi medis, kebutuhan energi, budaya makan, dan saran profesional ketika membuat perubahan.',
        '[{"body": "Porsi dan waktu yang lebih konsisten membuat ringkasan lebih berguna.", "title": "Catat apa adanya"}, {"body": "Jangan memakai estimasi kalori sebagai satu-satunya dasar keputusan makan.", "title": "Konteks kesehatan"}]',
        70, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-health.nutrition', 'health.nutrition', 'health', 'planning', 'item', 'en', 'Nutrition',
        'Record food and drinks to understand daily habits.',
        'Nutrition logs support habit reflection and do not replace a dietitian. Consider allergies, medical conditions, energy needs, food culture, and professional advice when making changes.',
        '[{"body": "Consistent portions and timing make summaries more useful.", "title": "Record honestly"}, {"body": "Do not use calorie estimates as the only basis for eating decisions.", "title": "Keep context"}]',
        70, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-help.licenses', 'help.licenses', 'help', 'about', 'item', 'en', 'Open-source licenses',
        'View Flutter and dependency licenses used by the app.',
        'FitSense uses open-source components under their respective licenses. The system license page shows the attributions collected by Flutter and the installed dependencies.',
        '[{"body": "Licenses are available for transparency about software components.", "title": "Attribution"}]', 70,
        'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-health.quality', 'health.quality', 'health', 'quality', 'note', 'id',
        'Kualitas dan sumber data', 'Kenali alasan hasil dapat terbatas, stale, atau tidak tersedia.',
        'Kualitas data dipengaruhi kelengkapan profil, ketepatan waktu, sumber pengukuran, satuan, konsistensi antar nilai, dan koneksi sinkronisasi. Sistem lebih aman bila menolak input yang tidak valid daripada menampilkan angka yang tampak meyakinkan tetapi salah.',
        '[{"body": "Profil dan pengukuran memiliki field penting yang dapat digunakan.", "title": "Lengkap"}, {"body": "Data cukup dekat dengan waktu analisis dan belum melewati batas staleness.", "title": "Terbaru"}, {"body": "Nilai tidak bertentangan secara jelas dengan input lain.", "title": "Konsisten"}]',
        80, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-health.quality', 'health.quality', 'health', 'quality', 'note', 'en',
        'Data quality and sources', 'Understand why a result may be limited, stale, or unavailable.',
        'Data quality depends on profile completeness, recency, measurement source, units, consistency across values, and sync connectivity. A safe system rejects invalid input instead of showing a convincing but wrong number.',
        '[{"body": "Required profile and measurement fields are available.", "title": "Complete"}, {"body": "Data is close enough to the analysis time and has not passed its staleness limit.", "title": "Recent"}, {"body": "Values do not clearly conflict with other inputs.", "title": "Consistent"}]',
        80, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-privacy.hero', 'privacy.hero', 'privacy', 'overview', 'hero', 'id', 'Privasi & keamanan',
        'Pahami data yang dipakai FitSense dan kendalikan siklus hidup akunmu.',
        'Halaman ini memisahkan izin perangkat, penjelasan privasi, permintaan ekspor, dan penghapusan akun. Baca detailnya sebelum memberikan izin atau menghapus data.',
        '[{"body": "Masukkan hanya data yang kamu perlukan untuk fitur yang ingin digunakan.", "title": "Minimalkan data"}, {"body": "FitSense menjelaskan tujuan penggunaan data dan keterbatasan hasil kesehatan.", "title": "Transparan"}, {"body": "Gunakan ekspor atau pusat bantuan bila kamu membutuhkan salinan atau klarifikasi.", "title": "Bisa ditinjau"}]',
        10, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-privacy.hero', 'privacy.hero', 'privacy', 'overview', 'hero', 'en', 'Privacy & security',
        'Understand FitSense data use and control your account lifecycle.',
        'This page separates device permissions, privacy explanations, export requests, and account deletion. Read the details before granting permission or removing data.',
        '[{"body": "Enter only the data needed for the features you want to use.", "title": "Minimize data"}, {"body": "FitSense explains data use and the limits of health results.", "title": "Be transparent"}, {"body": "Use export or the help center when you need a copy or clarification.", "title": "Reviewable"}]',
        10, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-privacy.location', 'privacy.location', 'privacy', 'permissions', 'item', 'id',
        'Izin lokasi', 'Kelola akses GPS untuk jogging, running, cycling, dan walking.',
        'Lokasi dipakai ketika kamu memulai pelacakan aktivitas yang membutuhkan rute. Aplikasi menyaring fix dengan akurasi lebih buruk dari 50 meter dan menyimpan rute yang selesai sesuai alur sinkronisasi.',
        '[{"body": "Berikan izin ini bila kamu ingin melacak rute ketika aplikasi sedang aktif.", "title": "Saat digunakan"}, {"body": "GPS yang terlalu tidak akurat dapat diabaikan agar jarak dan polyline tidak menyesatkan.", "title": "Akurasi"}, {"body": "Izin dapat dicabut dari pengaturan sistem kapan saja.", "title": "Kendali perangkat"}]',
        20, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-privacy.location', 'privacy.location', 'privacy', 'permissions', 'item', 'en',
        'Location permission', 'Manage GPS access for jogging, running, cycling, and walking.',
        'Location is used when you start an activity that needs a route. The app filters fixes with accuracy worse than 50 meters and stores completed routes through the sync flow.',
        '[{"body": "Grant this permission when you want to track a route while the app is active.", "title": "While in use"}, {"body": "Very inaccurate GPS fixes can be ignored so distance and polylines remain useful.", "title": "Accuracy"}, {"body": "Revoke permission from system settings at any time.", "title": "Device control"}]',
        20, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-privacy.policy', 'privacy.policy', 'privacy', 'documents', 'item', 'id',
        'Kebijakan privasi', 'Ringkasan pengumpulan, penggunaan, penyimpanan, dan penghapusan data.',
        'FitSense menggunakan data akun, profil, aktivitas, kesehatan, nutrisi, dan preferensi untuk menjalankan fitur yang kamu pilih. Data kesehatan harus diperlakukan sebagai informasi sensitif: gunakan akun pribadi, perangkat aman, dan koneksi yang tepercaya.',
        '[{"body": "Data dipakai untuk menampilkan fitur, menyimpan riwayat, menghitung ringkasan, dan menyediakan skrining berbasis aturan.", "title": "Penggunaan"}, {"body": "Jangan memasukkan identitas atau data orang lain tanpa kewenangan yang sah.", "title": "Pembagian"}, {"body": "Penghapusan akun meminta penghapusan data terkait sesuai kemampuan layanan dan kebijakan retensi.", "title": "Penghapusan"}]',
        30, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-privacy.policy', 'privacy.policy', 'privacy', 'documents', 'item', 'en', 'Privacy policy',
        'A summary of data collection, use, storage, and deletion.',
        'FitSense uses account, profile, activity, health, nutrition, and preference data to run the features you choose. Health data should be treated as sensitive information: use a personal device, a secure connection, and a private account.',
        '[{"body": "Data supports features, history, summaries, and rules-based screening.", "title": "Use"}, {"body": "Do not enter another person’s identity or data without lawful authority.", "title": "Sharing"}, {"body": "Account deletion requests removal of related data subject to service capabilities and retention rules.", "title": "Deletion"}]',
        30, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-privacy.terms', 'privacy.terms', 'privacy', 'documents', 'item', 'id',
        'Syarat & ketentuan', 'Aturan penggunaan FitSense sebagai alat kebugaran dan skrining edukatif.',
        'FitSense bukan layanan diagnosis, bukan pengganti dokter, dan bukan alat untuk keadaan darurat. Kamu bertanggung jawab memastikan input yang dikirim benar serta memakai fitur sesuai kemampuan dan hukum yang berlaku.',
        '[{"body": "Jangan menyalahgunakan aplikasi, mengganggu layanan, atau memasukkan data yang tidak berhak kamu proses.", "title": "Penggunaan wajar"}, {"body": "Hentikan aktivitas bila nyeri, pusing, sesak, atau merasa tidak aman.", "title": "Keselamatan"}]',
        40, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-privacy.terms', 'privacy.terms', 'privacy', 'documents', 'item', 'en', 'Terms of service',
        'Rules for using FitSense as a fitness and educational screening tool.',
        'FitSense is not a diagnostic service, a doctor replacement, or an emergency tool. You are responsible for accurate input and for using the features within your ability and applicable law.',
        '[{"body": "Do not abuse the app, disrupt services, or submit data you are not authorized to process.", "title": "Fair use"}, {"body": "Stop activity if you feel pain, dizziness, breathlessness, or unsafe.", "title": "Safety"}]',
        40, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-privacy.export', 'privacy.export', 'privacy', 'data', 'item', 'id', 'Ekspor data',
        'Minta salinan profil, aktivitas, kesehatan, nutrisi, dan preferensi yang tersimpan.',
        'Permintaan ekspor diproses melalui dukungan sampai endpoint ekspor otomatis tersedia. Sertakan email akun, bahasa pilihan, dan rentang data yang diinginkan. Jangan mengirim password atau token.',
        '[{"body": "Permintaan harus berasal dari pemilik akun atau pihak yang memiliki kewenangan yang sah.", "title": "Verifikasi"}, {"body": "Dukungan akan mengonfirmasi format, cakupan, dan perkiraan proses sebelum mengirim data.", "title": "Format"}]',
        50, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-privacy.export', 'privacy.export', 'privacy', 'data', 'item', 'en', 'Export data',
        'Request a copy of stored profile, activity, health, nutrition, and preference data.',
        'Export requests are handled through support until an automated export endpoint is available. Include your account email, preferred language, and requested date range. Never send a password or token.',
        '[{"body": "The request must come from the account owner or an authorized party.", "title": "Verification"}, {"body": "Support will confirm format, scope, and an estimated process before sending data.", "title": "Format"}]',
        50, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-privacy.delete', 'privacy.delete', 'privacy', 'data', 'item', 'id', 'Hapus akun',
        'Hapus akun Firebase dan data terkait secara permanen setelah konfirmasi.',
        'Penghapusan adalah tindakan permanen. Firebase dapat meminta login ulang karena alasan keamanan. Setelah berhasil, aplikasi mengembalikanmu ke halaman autentikasi dan tidak boleh menggunakan cache akun lama.',
        '[{"body": "Ekspor atau simpan informasi yang masih diperlukan.", "title": "Sebelum menghapus"}, {"body": "Jika Firebase menolak karena sesi lama, login kembali lalu ulangi proses.", "title": "Login ulang"}, {"body": "Pastikan keputusan sudah benar sebelum mengonfirmasi.", "title": "Tidak dapat dibatalkan"}]',
        60, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-privacy.delete', 'privacy.delete', 'privacy', 'data', 'item', 'en', 'Delete account',
        'Permanently delete the Firebase account and related data after confirmation.',
        'Deletion is permanent. Firebase may require a recent login for security. After success, the app returns to authentication and must not use old account cache.',
        '[{"body": "Export or save information you still need.", "title": "Before deleting"}, {"body": "If Firebase rejects an old session, sign in again and retry.", "title": "Recent login"}, {"body": "Confirm only when you are sure.", "title": "Cannot be undone"}]',
        60, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-privacy.security', 'privacy.security', 'privacy', 'security', 'note', 'id',
        'Praktik keamanan', 'Langkah sederhana untuk menjaga akun dan data kesehatan.',
        'Gunakan perangkat dengan kunci layar, perbarui aplikasi dan sistem operasi, hindari Wi-Fi yang tidak tepercaya untuk data sensitif, dan laporkan perilaku mencurigakan melalui pusat bantuan.',
        '[{"body": "Keluar setelah memakai perangkat bersama.", "title": "Sesi"}, {"body": "Jangan pernah mengirim token, kode verifikasi, atau kredensial melalui chat dukungan.", "title": "Informasi rahasia"}]',
        70, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-privacy.security', 'privacy.security', 'privacy', 'security', 'note', 'en',
        'Security practices', 'Simple steps to protect your account and health data.',
        'Use a screen lock, update the app and operating system, avoid untrusted Wi-Fi for sensitive data, and report suspicious behavior through the help center.',
        '[{"body": "Sign out after using a shared device.", "title": "Session"}, {"body": "Never send tokens, passwords, or verification codes through support chat.", "title": "Secrets"}]',
        70, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-help.hero', 'help.hero', 'help', 'overview', 'hero', 'id', 'Bantuan & tentang',
        'Temukan jawaban, hubungi dukungan, dan pahami versi FitSense yang kamu gunakan.',
        'Pusat bantuan menyatukan jawaban penggunaan umum, batasan skrining kesehatan, bantuan akun, lisensi open source, dan informasi versi. Konten ini dikelola dari backend sehingga dapat diperbarui tanpa merilis ulang aplikasi.',
        '[{"body": "Buka pertanyaan yang sesuai sebelum menghubungi dukungan.", "title": "Jawaban cepat"}, {"body": "Jangan sertakan password, token, atau data medis orang lain dalam pesan.", "title": "Dukungan aman"}]',
        10, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-help.hero', 'help.hero', 'help', 'overview', 'hero', 'en', 'Help & about',
        'Find answers, contact support, and understand the FitSense build you use.',
        'The help center combines common usage answers, health-screening limits, account support, open-source licenses, and version information. This content is managed in the backend so it can be updated without releasing a new app build.',
        '[{"body": "Open the relevant question before contacting support.", "title": "Quick answers"}, {"body": "Do not include passwords, tokens, or another person’s medical data in a message.", "title": "Safe support"}]',
        10, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-help.center', 'help.center', 'help', 'overview', 'section', 'id', 'Pusat bantuan',
        'Baca jawaban di bawah sebelum menghubungi dukungan.',
        'Pertanyaan umum disusun untuk membantu menyelesaikan masalah umum secara mandiri. Jika jawaban belum sesuai, hubungi dukungan dengan informasi yang lengkap dan jangan sertakan rahasia akun.',
        '[{"body": "Periksa pertanyaan yang paling dekat dengan masalahmu.", "title": "Cari jawaban"}, {"body": "Sertakan langkah yang sudah dicoba agar penanganan lebih cepat.", "title": "Hubungi dukungan"}]',
        15, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-help.center', 'help.center', 'help', 'overview', 'section', 'en', 'Help center',
        'Read the answers below before contacting support.',
        'The common questions are organized to help you resolve typical issues independently. If the answer does not fit, contact support with complete information and never include account secrets.',
        '[{"body": "Check the question closest to your problem first.", "title": "Find an answer"}, {"body": "Include the steps you already tried so the issue can be handled faster.", "title": "Contact support"}]',
        15, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-help.faq.heading', 'help.faq.heading', 'help', 'faq', 'section', 'id',
        'Pertanyaan yang sering ditanyakan', 'Jawaban terstruktur untuk pertanyaan akun dan kesehatan.',
        'Setiap jawaban menjelaskan langkah yang dapat dilakukan dan batasan yang perlu dipahami. Gunakan informasi ini sebagai panduan awal, bukan sebagai pengganti instruksi tenaga profesional untuk kondisi medis.',
        '[{"body": "Pelajari cara memperbarui data serta mengelola akses akun.", "title": "Profil dan akun"}, {"body": "Pahami perbedaan preferensi aplikasi dan izin sistem.", "title": "Notifikasi"}, {"body": "Kenali batas skrining, ekspor data, dan penghapusan akun.", "title": "Kesehatan dan privasi"}]',
        18, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-help.version', 'help.version', 'help', 'about', 'item', 'id', 'Versi aplikasi',
        'Periksa versi saat melaporkan masalah atau meminta bantuan.',
        'Versi aplikasi membantu tim menghubungkan masalah dengan build, perubahan API, dan perilaku perangkat tertentu. Gunakan versi terbaru bila memungkinkan, tetapi jangan menunda bantuan medis karena masalah aplikasi.',
        '[{"body": "Sertakan nomor versi, platform, dan bahasa aktif.", "title": "Saat menghubungi dukungan"}]', 80,
        'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-help.faq.heading', 'help.faq.heading', 'help', 'faq', 'section', 'en',
        'Frequently asked questions', 'Structured answers for common account and health questions.',
        'Each answer explains the steps you can take and the limits you should understand. Use this information as an initial guide, not as a substitute for professional instructions about a medical condition.',
        '[{"body": "Learn how to update data and manage account access.", "title": "Profile and account"}, {"body": "Understand the difference between app preferences and system permission.", "title": "Notifications"}, {"body": "Learn about screening limits, data export, and account deletion.", "title": "Health and privacy"}]',
        18, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-help.faq.profile', 'help.faq.profile', 'help', 'faq', 'faq', 'id',
        'Bagaimana cara mengubah profil?', 'Buka Profil, pilih Edit profil, ubah field yang diperlukan, lalu simpan.',
        'Field yang tersimpan akan dikirim ke backend menggunakan locale aktif. Jika koneksi gagal, aplikasi dapat menyimpan perubahan ke antrean lokal sesuai dukungan repository dan akan mencoba sinkronisasi saat online.',
        '[{"body": "Buka halaman Profil dari navigasi utama.", "title": "Langkah 1"}, {"body": "Tekan Edit profil dan lengkapi field yang tersedia.", "title": "Langkah 2"}, {"body": "Tekan Simpan perubahan dan periksa pesan hasilnya.", "title": "Langkah 3"}]',
        20, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-help.faq.profile', 'help.faq.profile', 'help', 'faq', 'faq', 'en',
        'How do I change my profile?', 'Open Profile, choose Edit profile, change the needed fields, and save.',
        'Saved fields are sent to the backend using the active locale. If the connection fails, the app may queue changes through the repository and retry when online.',
        '[{"body": "Open Profile from the main navigation.", "title": "Step 1"}, {"body": "Tap Edit profile and complete the available fields.", "title": "Step 2"}, {"body": "Tap Save changes and read the result message.", "title": "Step 3"}]',
        20, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-help.faq.notifications', 'help.faq.notifications', 'help', 'faq', 'faq', 'id',
        'Mengapa notifikasi tidak muncul?',
        'Periksa switch FitSense, izin sistem, mode Jangan Ganggu, baterai, dan koneksi.',
        'Preferensi lokal yang aktif belum tentu berarti sistem operasi mengizinkan notifikasi. Periksa pengaturan aplikasi pada perangkat dan pastikan layanan push sudah tersedia untuk environment yang kamu gunakan.',
        '[{"body": "Pastikan notifikasi aplikasi tidak diblokir oleh sistem.", "title": "Periksa izin"}, {"body": "Mode Jangan Ganggu atau hemat baterai dapat menunda pengiriman.", "title": "Periksa mode perangkat"}]',
        30, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-help.faq.notifications', 'help.faq.notifications', 'help', 'faq', 'faq', 'en',
        'Why are notifications not appearing?',
        'Check FitSense switches, system permission, Do Not Disturb, battery settings, and connectivity.',
        'An enabled local preference does not guarantee that the operating system will show a notification. Check app settings on the device and make sure push services are configured for the environment.',
        '[{"body": "Make sure app notifications are not blocked by the system.", "title": "Check permission"}, {"body": "Do Not Disturb and battery saver can delay delivery.", "title": "Check device modes"}]',
        30, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-help.faq.health', 'help.faq.health', 'help', 'faq', 'faq', 'id',
        'Apakah hasil kesehatan adalah diagnosis?',
        'Tidak. Hasil FitSense adalah skrining dan edukasi berbasis data yang tersedia.',
        'Sistem dapat abstain ketika data tidak cukup, stale, tidak valid, atau bertentangan. Hasil tidak boleh digunakan untuk memulai, menghentikan, atau mengubah terapi. Untuk gejala berat atau memburuk, cari pertolongan medis.',
        '[{"body": "Bawa catatan dan pertanyaan ke tenaga kesehatan bila diperlukan.", "title": "Gunakan sebagai konteks"}, {"body": "Jangan menunggu aplikasi untuk keadaan darurat.", "title": "Prioritaskan keselamatan"}]',
        40, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-help.faq.health', 'help.faq.health', 'help', 'faq', 'faq', 'en',
        'Are health results diagnoses?', 'No. FitSense results are screening and education based on available data.',
        'The system can abstain when data is insufficient, stale, invalid, or conflicting. Results must not be used to start, stop, or change treatment. Seek medical help for severe or worsening symptoms.',
        '[{"body": "Bring records and questions to a healthcare professional when needed.", "title": "Use as context"}, {"body": "Do not wait for the app during an emergency.", "title": "Prioritize safety"}]',
        40, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-help.faq.privacy', 'help.faq.privacy', 'help', 'faq', 'faq', 'id',
        'Bagaimana cara menghapus data?', 'Gunakan Ekspor data sebelum memilih Hapus akun di Privasi & keamanan.',
        'Hapus akun memerlukan konfirmasi dan dapat meminta login ulang Firebase. Setelah berhasil, aplikasi menghapus jalur lokal yang tersedia dan mengembalikanmu ke autentikasi.',
        '[{"body": "Minta ekspor bila kamu masih membutuhkan riwayat.", "title": "Simpan dulu"}, {"body": "Penghapusan permanen tidak dapat dibatalkan.", "title": "Konfirmasi"}]',
        50, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-help.faq.privacy', 'help.faq.privacy', 'help', 'faq', 'faq', 'en',
        'How do I delete my data?', 'Use Export data before choosing Delete account in Privacy & security.',
        'Account deletion requires confirmation and may require a recent Firebase login. After success, the app clears available local paths and returns you to authentication.',
        '[{"body": "Request an export if you still need history.", "title": "Save first"}, {"body": "Permanent deletion cannot be undone.", "title": "Confirm"}]',
        50, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-help.support', 'help.support', 'help', 'support', 'item', 'id', 'Hubungi dukungan',
        'Kirim pertanyaan dengan email akun dan langkah yang sudah dicoba.',
        'Alamat dukungan: support@fitsense.app. Jelaskan perangkat, versi aplikasi, bahasa aktif, waktu kejadian, dan pesan error yang terlihat. Hapus token, password, dan data pribadi yang tidak diperlukan dari lampiran.',
        '[{"body": "Sertakan langkah reproduksi dan apakah masalah terjadi online atau offline.", "title": "Masalah teknis"}, {"body": "Sertakan jenis data dan waktu pencatatan tanpa mengirim rahasia akun.", "title": "Masalah data"}]',
        60, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-help.support', 'help.support', 'help', 'support', 'item', 'en', 'Contact support',
        'Send your account email and the steps you already tried.',
        'Support email: support@fitsense.app. Include device, app version, active language, time of occurrence, and visible error text. Remove tokens, passwords, and unnecessary personal information from attachments.',
        '[{"body": "Include reproduction steps and whether it happens online or offline.", "title": "Technical issue"}, {"body": "Include the data type and recording time without sending account secrets.", "title": "Data issue"}]',
        60, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-help.licenses', 'help.licenses', 'help', 'about', 'item', 'id', 'Lisensi open source',
        'Lihat lisensi Flutter dan dependency yang digunakan aplikasi.',
        'FitSense menggunakan komponen open source dengan lisensi masing-masing. Halaman lisensi sistem menampilkan atribusi yang dikumpulkan oleh Flutter dan dependency yang terpasang.',
        '[{"body": "Lisensi tersedia untuk transparansi penggunaan komponen perangkat lunak.", "title": "Atribusi"}]',
        70, 'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-help.version', 'help.version', 'help', 'about', 'item', 'en', 'App version',
        'Check the version when reporting a problem or requesting support.',
        'The app version helps the team connect an issue to a build, API changes, and device-specific behavior. Use the latest version when possible, but never delay medical help because of an app issue.',
        '[{"body": "Include version number, platform, and active language.", "title": "When contacting support"}]', 80,
        'settings-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-licenses.hero', 'licenses.hero', 'licenses', 'overview', 'hero', 'en', 'Open source licenses',
        '',
        'This app bundles the open source software listed below with their licenses. Tap a package to read the full terms.',
        '[]', 10, 'settings-v1', true, '2026-12-20 09:00:00+07',
        '2026-12-20 09:00:00+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-en-licenses.copyright', 'licenses.copyright', 'licenses', 'about', 'item', 'en', 'Copyright',
        'Ownership notice for the FitSense application.',
        '© 2026 FitSense. All rights reserved.',
        '[]', 20, 'settings-v1', true, '2026-12-20 09:00:00+07',
        '2026-12-20 09:00:00+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-licenses.hero', 'licenses.hero', 'licenses', 'overview', 'hero', 'id', 'Lisensi open source',
        '',
        'Aplikasi ini menyertakan perangkat lunak open source berikut beserta lisensinya. Ketuk salah satu paket untuk membaca ketentuan lengkapnya.',
        '[]', 10, 'settings-v1', true, '2026-12-20 09:00:00+07',
        '2026-12-20 09:00:00+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.localized_content (id, content_key, page, section, content_type, locale, title, subtitle, body,
                                      points, sort_order, version, is_active, created_at, updated_at)
VALUES ('settings-content-id-licenses.copyright', 'licenses.copyright', 'licenses', 'about', 'item', 'id', 'Hak cipta',
        'Pemberitahuan kepemilikan aplikasi FitSense.',
        '© 2026 FitSense. Seluruh hak cipta dilindungi.',
        '[]', 20, 'settings-v1', true, '2026-12-20 09:00:00+07',
        '2026-12-20 09:00:00+07') ON CONFLICT (content_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, section = EXCLUDED.section, content_type = EXCLUDED.content_type, title = EXCLUDED.title, subtitle = EXCLUDED.subtitle, body = EXCLUDED.body, points = EXCLUDED.points, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;


--
-- PostgreSQL database dump complete
--
