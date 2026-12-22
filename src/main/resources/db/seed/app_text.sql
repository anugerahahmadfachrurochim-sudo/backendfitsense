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
-- Data for Name: app_text; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-common.app_name', 'common.app_name', 'common', 'id', 'FitSense', 0, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-common.app_name', 'common.app_name', 'common', 'en', 'FitSense', 0, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-common.tagline', 'common.tagline', 'common', 'id', 'Move smarter. Feel stronger.', 1,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-common.tagline', 'common.tagline', 'common', 'en', 'Move smarter. Feel stronger.', 1,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-common.cancel', 'common.cancel', 'common', 'id', 'Batal', 2, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-common.cancel', 'common.cancel', 'common', 'en', 'Cancel', 2, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-common.save', 'common.save', 'common', 'id', 'Simpan', 3, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-common.save', 'common.save', 'common', 'en', 'Save', 3, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-common.close', 'common.close', 'common', 'id', 'Tutup', 4, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-common.close', 'common.close', 'common', 'en', 'Close', 4, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-common.connect', 'common.connect', 'common', 'id', 'Hubungkan', 5, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-common.connect', 'common.connect', 'common', 'en', 'Connect', 5, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-common.optional_field', 'common.optional_field', 'common', 'id', 'Opsional', 6, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-common.optional_field', 'common.optional_field', 'common', 'en', 'Optional', 6, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-common.search', 'common.search', 'common', 'id', 'Cari', 7, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-common.search', 'common.search', 'common', 'en', 'Search', 7, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-common.no_results', 'common.no_results', 'common', 'id', 'Tidak ada hasil', 8, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-common.no_results', 'common.no_results', 'common', 'en', 'No results', 8, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-home.good_morning', 'home.good_morning', 'home', 'id', 'Selamat pagi,', 9, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-home.good_morning', 'home.good_morning', 'home', 'en', 'Good morning,', 9, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-home.today', 'home.today', 'home', 'id', 'Hari ini', 10, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-home.today', 'home.today', 'home', 'en', 'Today', 10, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-home.snapshot', 'home.snapshot', 'home', 'id', 'Ringkasan hari ini', 11, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-home.snapshot', 'home.snapshot', 'home', 'en', 'Today’s snapshot', 11, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-home.small_steps', 'home.small_steps', 'home', 'id', 'Langkah kecil,
momentum besar.', 12, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-home.small_steps', 'home.small_steps', 'home', 'en', 'Small steps,
big momentum.', 12, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-home.activity_goal', 'home.activity_goal', 'home', 'id',
        '{percent}% dari target aktivitas harianmu', 13, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-home.activity_goal', 'home.activity_goal', 'home', 'en', '{percent}% of your daily activity goal',
        13, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-home.your_metrics', 'home.your_metrics', 'home', 'id', 'Metrikmu', 14, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-home.your_metrics', 'home.your_metrics', 'home', 'en', 'Your metrics', 14, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-home.see_all', 'home.see_all', 'home', 'id', 'Lihat semua', 15, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-home.see_all', 'home.see_all', 'home', 'en', 'See all', 15, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-home.kcal_burned', 'home.kcal_burned', 'home', 'id', 'kalori terbakar', 16, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-home.kcal_burned', 'home.kcal_burned', 'home', 'en', 'calories burned', 16, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-home.bpm_average', 'home.bpm_average', 'home', 'id', 'rata-rata bpm', 17, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-home.bpm_average', 'home.bpm_average', 'home', 'en', 'bpm average', 17, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-home.active_minutes', 'home.active_minutes', 'home', 'id', 'menit aktif', 18, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-home.active_minutes', 'home.active_minutes', 'home', 'en', 'active minutes', 18, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-home.workouts', 'home.workouts', 'home', 'id', 'latihan fisik', 19, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-home.workouts', 'home.workouts', 'home', 'en', 'workouts', 19, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-home.first_insight', 'home.first_insight', 'home', 'id', 'Insight pertamamu', 20, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-home.first_insight', 'home.first_insight', 'home', 'en', 'Your first insight', 20, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-home.complete_workout', 'home.complete_workout', 'home', 'id',
        'Selesaikan latihan untuk membuka rekomendasi personal.', 21, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-home.complete_workout', 'home.complete_workout', 'home', 'en',
        'Complete a workout to unlock a personalized recommendation.', 21, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-navigation.profile', 'navigation.profile', 'navigation', 'id', 'Profil', 22, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-navigation.profile', 'navigation.profile', 'navigation', 'en', 'Profile', 22, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-navigation.menu', 'navigation.menu', 'navigation', 'id', 'Menu', 23, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-navigation.menu', 'navigation.menu', 'navigation', 'en', 'Menu', 23, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-navigation.health_menu', 'navigation.health_menu', 'navigation', 'id', 'Kesehatan', 24,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-navigation.health_menu', 'navigation.health_menu', 'navigation', 'en', 'Health', 24, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-navigation.training_menu', 'navigation.training_menu', 'navigation', 'id', 'Latihan Fisik', 25,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-navigation.training_menu', 'navigation.training_menu', 'navigation', 'en', 'Training', 25,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-navigation.account_menu', 'navigation.account_menu', 'navigation', 'id', 'Akun', 26, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-navigation.account_menu', 'navigation.account_menu', 'navigation', 'en', 'Account', 26,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-navigation.your_workouts', 'navigation.your_workouts', 'navigation', 'id', 'Latihan Fisikmu', 27,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-navigation.your_workouts', 'navigation.your_workouts', 'navigation', 'en', 'Your workouts', 27,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-navigation.plans_sessions', 'navigation.plans_sessions', 'navigation', 'id',
        'Rencana dan sesi latihan akan tersedia di sini.', 28, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-navigation.plans_sessions', 'navigation.plans_sessions', 'navigation', 'en',
        'Plans and sessions will live here.', 28, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-navigation.your_progress', 'navigation.your_progress', 'navigation', 'id', 'Progresmu', 29,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-navigation.your_progress', 'navigation.your_progress', 'navigation', 'en', 'Your progress', 29,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-navigation.log_activity', 'navigation.log_activity', 'navigation', 'id',
        'Catat aktivitas untuk melihat progres dari waktu ke waktu.', 30, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-navigation.log_activity', 'navigation.log_activity', 'navigation', 'en',
        'Log activity to see your progress over time.', 30, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-appearance.appearance', 'appearance.appearance', 'appearance', 'id', 'Tampilan', 31, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-appearance.appearance', 'appearance.appearance', 'appearance', 'en', 'Appearance', 31,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-appearance.appearance_description', 'appearance.appearance_description', 'appearance', 'id',
        'Pilih tampilan FitSense di perangkat ini.', 32, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-appearance.appearance_description', 'appearance.appearance_description', 'appearance', 'en',
        'Choose how FitSense looks on this device.', 32, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-appearance.follow_system', 'appearance.follow_system', 'appearance', 'id',
        'Mengikuti tema ponsel secara otomatis', 33, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-appearance.follow_system', 'appearance.follow_system', 'appearance', 'en',
        'Automatically follows your phone theme', 33, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-appearance.system', 'appearance.system', 'appearance', 'id', 'System', 34, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-appearance.system', 'appearance.system', 'appearance', 'en', 'System', 34, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-appearance.light', 'appearance.light', 'appearance', 'id', 'Light', 35, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-appearance.light', 'appearance.light', 'appearance', 'en', 'Light', 35, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-appearance.night', 'appearance.night', 'appearance', 'id', 'Night', 36, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-appearance.night', 'appearance.night', 'appearance', 'en', 'Night', 36, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.google_account', 'profile.google_account', 'profile', 'id', 'Akun Google', 37,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.google_account', 'profile.google_account', 'profile', 'en', 'Google account', 37,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.language', 'profile.language', 'profile', 'id', 'Bahasa', 38, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.language', 'profile.language', 'profile', 'en', 'Language', 38, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.english', 'profile.english', 'profile', 'id', 'English', 39, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.english', 'profile.english', 'profile', 'en', 'English', 39, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.indonesian', 'profile.indonesian', 'profile', 'id', 'Bahasa Indonesia', 40, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.indonesian', 'profile.indonesian', 'profile', 'en', 'Bahasa Indonesia', 40, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.units', 'profile.units', 'profile', 'id', 'Satuan', 41, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.units', 'profile.units', 'profile', 'en', 'Units', 41, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.metric', 'profile.metric', 'profile', 'id', 'Metric', 42, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.metric', 'profile.metric', 'profile', 'en', 'Metric', 42, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.imperial', 'profile.imperial', 'profile', 'id', 'Imperial', 43, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.imperial', 'profile.imperial', 'profile', 'en', 'Imperial', 43, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.complete_profile', 'profile.complete_profile', 'profile', 'id', 'Lengkapi profil', 44,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.complete_profile', 'profile.complete_profile', 'profile', 'en', 'Complete profile', 44,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.tell_us_about_you', 'profile.tell_us_about_you', 'profile', 'id', 'Ceritakan tentangmu',
        45, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.tell_us_about_you', 'profile.tell_us_about_you', 'profile', 'en', 'Tell us about you', 45,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.subtitle', 'profile.subtitle', 'profile', 'id',
        'Data ini digunakan untuk personalisasi rekomendasi FitSense.', 46, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.subtitle', 'profile.subtitle', 'profile', 'en',
        'This data helps personalize your FitSense recommendations.', 46, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.first_name', 'profile.first_name', 'profile', 'id', 'Nama depan', 47, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.first_name', 'profile.first_name', 'profile', 'en', 'First name', 47, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.middle_name', 'profile.middle_name', 'profile', 'id', 'Nama tengah (opsional)', 48,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.middle_name', 'profile.middle_name', 'profile', 'en', 'Middle name (optional)', 48,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.last_name', 'profile.last_name', 'profile', 'id', 'Nama belakang', 49, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.last_name', 'profile.last_name', 'profile', 'en', 'Last name', 49, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.generated_full_name', 'profile.generated_full_name', 'profile', 'id',
        'Nama lengkap otomatis', 50, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.generated_full_name', 'profile.generated_full_name', 'profile', 'en',
        'Generated full name', 50, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.full_name_auto', 'profile.full_name_auto', 'profile', 'id',
        'Nama lengkap akan dibuat otomatis', 51, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.full_name_auto', 'profile.full_name_auto', 'profile', 'en',
        'Full name will be generated automatically', 51, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.username', 'profile.username', 'profile', 'id', 'Username', 52, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.username', 'profile.username', 'profile', 'en', 'Username', 52, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.birth_place', 'profile.birth_place', 'profile', 'id', 'Tempat lahir', 53, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.birth_place', 'profile.birth_place', 'profile', 'en', 'Birth place', 53, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.birth_date', 'profile.birth_date', 'profile', 'id', 'Tanggal lahir', 54, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.birth_date', 'profile.birth_date', 'profile', 'en', 'Birth date', 54, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.gender', 'profile.gender', 'profile', 'id', 'Gender', 55, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.gender', 'profile.gender', 'profile', 'en', 'Gender', 55, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.height', 'profile.height', 'profile', 'id', 'Tinggi (cm)', 56, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.height', 'profile.height', 'profile', 'en', 'Height (cm)', 56, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.weight', 'profile.weight', 'profile', 'id', 'Berat (kg)', 57, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.weight', 'profile.weight', 'profile', 'en', 'Weight (kg)', 57, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.activity_level', 'profile.activity_level', 'profile', 'id', 'Level aktivitas', 58,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.activity_level', 'profile.activity_level', 'profile', 'en', 'Activity level', 58,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.fitness_goal', 'profile.fitness_goal', 'profile', 'id', 'Tujuan fitness', 59,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.fitness_goal', 'profile.fitness_goal', 'profile', 'en', 'Fitness goal', 59, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.bio_optional', 'profile.bio_optional', 'profile', 'id', 'Bio (opsional)', 60,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.bio_optional', 'profile.bio_optional', 'profile', 'en', 'Bio (optional)', 60,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.save_continue', 'profile.save_continue', 'profile', 'id', 'Simpan dan lanjutkan', 61,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.save_continue', 'profile.save_continue', 'profile', 'en', 'Save and continue', 61,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.choose_birth_date', 'profile.choose_birth_date', 'profile', 'id',
        'Pilih tanggal lahir terlebih dahulu.', 62, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.choose_birth_date', 'profile.choose_birth_date', 'profile', 'en',
        'Choose your birth date first.', 62, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.save_failed', 'profile.save_failed', 'profile', 'id', 'Data gagal disimpan. Coba lagi.',
        63, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.save_failed', 'profile.save_failed', 'profile', 'en',
        'We could not save your data. Try again.', 63, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.required', 'profile.required', 'profile', 'id', 'Wajib diisi', 64, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.required', 'profile.required', 'profile', 'en', 'Required', 64, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.username_no_space', 'profile.username_no_space', 'profile', 'id',
        'Username tidak boleh memiliki spasi', 65, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.username_no_space', 'profile.username_no_space', 'profile', 'en',
        'Username cannot contain spaces', 65, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.male', 'profile.male', 'profile', 'id', 'Laki-laki', 66, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.male', 'profile.male', 'profile', 'en', 'Male', 66, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.female', 'profile.female', 'profile', 'id', 'Perempuan', 67, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.female', 'profile.female', 'profile', 'en', 'Female', 67, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.other', 'profile.other', 'profile', 'id', 'Lainnya', 68, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.other', 'profile.other', 'profile', 'en', 'Other', 68, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.sedentary', 'profile.sedentary', 'profile', 'id', 'Sedentari', 69, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.sedentary', 'profile.sedentary', 'profile', 'en', 'Sedentary', 69, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.low_activity', 'profile.low_activity', 'profile', 'id', 'Ringan', 70, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.low_activity', 'profile.low_activity', 'profile', 'en', 'Light', 70, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.moderate', 'profile.moderate', 'profile', 'id', 'Sedang', 71, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.moderate', 'profile.moderate', 'profile', 'en', 'Moderate', 71, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.active', 'profile.active', 'profile', 'id', 'Aktif', 72, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.active', 'profile.active', 'profile', 'en', 'Active', 72, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.extreme', 'profile.extreme', 'profile', 'id', 'Sangat aktif', 73, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.extreme', 'profile.extreme', 'profile', 'en', 'Extreme', 73, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.lose_weight', 'profile.lose_weight', 'profile', 'id', 'Menurunkan berat badan', 74,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.lose_weight', 'profile.lose_weight', 'profile', 'en', 'Lose weight', 74, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.maintain', 'profile.maintain', 'profile', 'id', 'Mempertahankan', 75, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.maintain', 'profile.maintain', 'profile', 'en', 'Maintain', 75, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.build_muscle', 'profile.build_muscle', 'profile', 'id', 'Membangun otot', 76,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.build_muscle', 'profile.build_muscle', 'profile', 'en', 'Build muscle', 76, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.endurance', 'profile.endurance', 'profile', 'id', 'Meningkatkan endurance', 77,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.endurance', 'profile.endurance', 'profile', 'en', 'Improve endurance', 77, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.account_information', 'profile.account_information', 'profile', 'id', 'Informasi akun', 78,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.account_information', 'profile.account_information', 'profile', 'en',
        'Account information', 78, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.preferences', 'profile.preferences', 'profile', 'id', 'Preferensi profil', 79,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.preferences', 'profile.preferences', 'profile', 'en', 'Profile preferences', 79,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.email', 'profile.email', 'profile', 'id', 'Email', 80, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.email', 'profile.email', 'profile', 'en', 'Email', 80, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.details', 'profile.details', 'profile', 'id', 'Detail profil', 81, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.details', 'profile.details', 'profile', 'en', 'Profile details', 81, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.no_profile_data', 'profile.no_profile_data', 'profile', 'id',
        'Lengkapi profil untuk mendapatkan rekomendasi yang lebih personal.', 82, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.no_profile_data', 'profile.no_profile_data', 'profile', 'en',
        'Complete your profile to get more personal recommendations.', 82, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.profile_photo', 'profile.profile_photo', 'profile', 'id', 'Foto profil', 83, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.profile_photo', 'profile.profile_photo', 'profile', 'en', 'Profile photo', 83,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-profile.change_photo', 'profile.change_photo', 'profile', 'id', 'Ganti foto profil', 84,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-profile.change_photo', 'profile.change_photo', 'profile', 'en', 'Change profile photo', 84,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-onboarding.onboarding_title', 'onboarding.onboarding_title', 'onboarding', 'id',
        'FitSense yang memahami dirimu.', 85, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-onboarding.onboarding_title', 'onboarding.onboarding_title', 'onboarding', 'en',
        'FitSense that understands you.', 85, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-onboarding.onboarding_subtitle', 'onboarding.onboarding_subtitle', 'onboarding', 'id',
        'Bangun kebiasaan yang terasa personal, terukur, dan berkelanjutan.', 86, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-onboarding.onboarding_subtitle', 'onboarding.onboarding_subtitle', 'onboarding', 'en',
        'Build habits that feel personal, measurable, and sustainable.', 86, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-onboarding.continue_with_google', 'onboarding.continue_with_google', 'onboarding', 'id',
        'Lanjut dengan Google', 87, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-onboarding.continue_with_google', 'onboarding.continue_with_google', 'onboarding', 'en',
        'Continue with Google', 87, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-onboarding.legal_prefix', 'onboarding.legal_prefix', 'onboarding', 'id',
        'Dengan melanjutkan, kamu menyetujui ', 88, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-onboarding.legal_prefix', 'onboarding.legal_prefix', 'onboarding', 'en',
        'By continuing, you agree to our ', 88, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-onboarding.legal_conjunction', 'onboarding.legal_conjunction', 'onboarding', 'id', ' dan ', 89,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-onboarding.legal_conjunction', 'onboarding.legal_conjunction', 'onboarding', 'en', ' and ', 89,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-onboarding.legal_suffix', 'onboarding.legal_suffix', 'onboarding', 'id', '.', 90, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-onboarding.legal_suffix', 'onboarding.legal_suffix', 'onboarding', 'en', '.', 90, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-auth.connecting', 'auth.connecting', 'auth', 'id', 'Menghubungkan...', 91, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-auth.connecting', 'auth.connecting', 'auth', 'en', 'Connecting...', 91, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-auth.google_account_unavailable', 'auth.google_account_unavailable', 'auth', 'id',
        'Akun Google tidak dapat dibaca.', 92, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-auth.google_account_unavailable', 'auth.google_account_unavailable', 'auth', 'en',
        'Your Google account could not be read.', 92, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-auth.login_failed', 'auth.login_failed', 'auth', 'id', 'Login gagal. Silakan coba lagi.', 93,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-auth.login_failed', 'auth.login_failed', 'auth', 'en', 'Login failed. Please try again.', 93,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-auth.login_network_failed', 'auth.login_network_failed', 'auth', 'id',
        'Login gagal. Periksa koneksi internet kamu.', 94, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-auth.login_network_failed', 'auth.login_network_failed', 'auth', 'en',
        'Login failed. Check your internet connection.', 94, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-workout.next_workout', 'workout.next_workout', 'workout', 'id', 'Latihan berikutnya', 95,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-workout.next_workout', 'workout.next_workout', 'workout', 'en', 'Next workout', 95, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-workout.full_body_strength', 'workout.full_body_strength', 'workout', 'id', 'Full Body Strength',
        96, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-workout.full_body_strength', 'workout.full_body_strength', 'workout', 'en', 'Full Body Strength',
        96, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-workout.warmup', 'workout.warmup', 'workout', 'id', 'Pemanasan', 97, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-workout.warmup', 'workout.warmup', 'workout', 'en', 'Warm-up', 97, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-workout.strength', 'workout.strength', 'workout', 'id', 'Kekuatan', 98, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-workout.strength', 'workout.strength', 'workout', 'en', 'Strength', 98, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-workout.minutes', 'workout.minutes', 'workout', 'id', 'menit', 99, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-workout.minutes', 'workout.minutes', 'workout', 'en', 'min', 99, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-workout.start_workout', 'workout.start_workout', 'workout', 'id', 'Mulai latihan', 100,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-workout.start_workout', 'workout.start_workout', 'workout', 'en', 'Start workout', 100,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-workout.exercises', 'workout.exercises', 'workout', 'id', 'Gerakan', 101, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-workout.exercises', 'workout.exercises', 'workout', 'en', 'Exercises', 101, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-workout.view_plan', 'workout.view_plan', 'workout', 'id', 'Lihat rencana', 102, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-workout.view_plan', 'workout.view_plan', 'workout', 'en', 'View plan', 102, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-workout.workout_detail', 'workout.workout_detail', 'workout', 'id', 'Detail latihan', 103,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-workout.workout_detail', 'workout.workout_detail', 'workout', 'en', 'Workout details', 103,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-workout.bodyweight_squat', 'workout.bodyweight_squat', 'workout', 'id', 'Bodyweight Squat', 104,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-workout.bodyweight_squat', 'workout.bodyweight_squat', 'workout', 'en', 'Bodyweight Squat', 104,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-workout.dumbbell_press', 'workout.dumbbell_press', 'workout', 'id', 'Dumbbell Press', 105,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-workout.dumbbell_press', 'workout.dumbbell_press', 'workout', 'en', 'Dumbbell Press', 105,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-workout.mountain_climbers', 'workout.mountain_climbers', 'workout', 'id', 'Mountain Climbers', 106,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-workout.mountain_climbers', 'workout.mountain_climbers', 'workout', 'en', 'Mountain Climbers', 106,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-workout.exercise_sets_reps', 'workout.exercise_sets_reps', 'workout', 'id',
        '{sets} set • {reps} repetisi', 107, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-workout.exercise_sets_reps', 'workout.exercise_sets_reps', 'workout', 'en',
        '{sets} sets • {reps} reps', 107, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-workout.exercise_sets_seconds', 'workout.exercise_sets_seconds', 'workout', 'id',
        '{sets} set • {seconds} detik', 108, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-workout.exercise_sets_seconds', 'workout.exercise_sets_seconds', 'workout', 'en',
        '{sets} sets • {seconds} sec', 108, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-workout.mark_complete', 'workout.mark_complete', 'workout', 'id', 'Tandai selesai', 109,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-workout.mark_complete', 'workout.mark_complete', 'workout', 'en', 'Mark complete', 109,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-workout.completed_exercise', 'workout.completed_exercise', 'workout', 'id', 'Selesai', 110,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-workout.completed_exercise', 'workout.completed_exercise', 'workout', 'en', 'Completed', 110,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-progress.progress_summary', 'progress.progress_summary', 'progress', 'id', 'Ringkasan progres',
        111, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-progress.progress_summary', 'progress.progress_summary', 'progress', 'en', 'Progress summary', 111,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-progress.this_week', 'progress.this_week', 'progress', 'id', 'Minggu ini', 112, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-progress.this_week', 'progress.this_week', 'progress', 'en', 'This week', 112, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-progress.consistency', 'progress.consistency', 'progress', 'id', 'Konsistensi', 113, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-progress.consistency', 'progress.consistency', 'progress', 'en', 'Consistency', 113, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-progress.completed', 'progress.completed', 'progress', 'id', 'Selesai', 114, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-progress.completed', 'progress.completed', 'progress', 'en', 'Completed', 114, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-progress.calories', 'progress.calories', 'progress', 'id', 'Kalori', 115, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-progress.calories', 'progress.calories', 'progress', 'en', 'Calories', 115, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-progress.active_days', 'progress.active_days', 'progress', 'id', 'Hari aktif', 116, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-progress.active_days', 'progress.active_days', 'progress', 'en', 'Active days', 116, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-progress.weekly_activity', 'progress.weekly_activity', 'progress', 'id', 'Aktivitas mingguan', 117,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-progress.weekly_activity', 'progress.weekly_activity', 'progress', 'en', 'Weekly activity', 117,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-progress.keep_going', 'progress.keep_going', 'progress', 'id',
        'Pertahankan ritmemu. Konsistensi mengalahkan intensitas sesaat.', 118, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-progress.keep_going', 'progress.keep_going', 'progress', 'en',
        'Keep your rhythm. Consistency beats occasional intensity.', 118, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.title', 'activity.title', 'activity', 'id', 'Aktivitas', 119, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.title', 'activity.title', 'activity', 'en', 'Activity', 119, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.choose_sport', 'activity.choose_sport', 'activity', 'id', 'Pilih olahraga', 120,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.choose_sport', 'activity.choose_sport', 'activity', 'en', 'Choose a sport', 120,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.jogging', 'activity.jogging', 'activity', 'id', 'Joging', 121, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.jogging', 'activity.jogging', 'activity', 'en', 'Jogging', 121, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.fitness', 'activity.fitness', 'activity', 'id', 'Fitness', 122, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.fitness', 'activity.fitness', 'activity', 'en', 'Fitness', 122, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.gym', 'activity.gym', 'activity', 'id', 'Gym', 123, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.gym', 'activity.gym', 'activity', 'en', 'Gym', 123, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.home_workout', 'activity.home_workout', 'activity', 'id', 'Latihan Fisik', 124,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.home_workout', 'activity.home_workout', 'activity', 'en', 'Workout', 124,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.start_sport', 'activity.start_sport', 'activity', 'id', 'Mulai olahraga', 125,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.start_sport', 'activity.start_sport', 'activity', 'en', 'Start sport', 125, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.start_activity', 'activity.start_activity', 'activity', 'id', 'Mulai aktivitas', 126,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.start_activity', 'activity.start_activity', 'activity', 'en', 'Start activity', 126,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.live_gps_feature', 'activity.live_gps_feature', 'activity', 'id',
        'GPS live dan pelacakan rute', 127, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.live_gps_feature', 'activity.live_gps_feature', 'activity', 'en',
        'Live GPS and route tracking', 127, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.open_street_map_feature', 'activity.open_street_map_feature', 'activity', 'id',
        'Peta OpenStreetMap gratis', 128, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.open_street_map_feature', 'activity.open_street_map_feature', 'activity', 'en',
        'Free OpenStreetMap map', 128, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.route_line_feature', 'activity.route_line_feature', 'activity', 'id',
        'Garis rute yang sudah dilewati', 129, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.route_line_feature', 'activity.route_line_feature', 'activity', 'en',
        'Line for the route already covered', 129, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.distance_meters', 'activity.distance_meters', 'activity', 'id', 'meter', 130,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.distance_meters', 'activity.distance_meters', 'activity', 'en', 'meters', 130,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.distance_kilometers', 'activity.distance_kilometers', 'activity', 'id', 'kilometer', 131,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.distance_kilometers', 'activity.distance_kilometers', 'activity', 'en', 'kilometers', 131,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.average_speed', 'activity.average_speed', 'activity', 'id', 'Kecepatan rata-rata', 132,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.average_speed', 'activity.average_speed', 'activity', 'en', 'Average speed', 132,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.max_speed', 'activity.max_speed', 'activity', 'id', 'Kecepatan maks', 133, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.max_speed', 'activity.max_speed', 'activity', 'en', 'Max speed', 133, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.ml_intensity', 'activity.ml_intensity', 'activity', 'id', 'Intensitas ML', 134,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.ml_intensity', 'activity.ml_intensity', 'activity', 'en', 'ML intensity', 134,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.ml_score', 'activity.ml_score', 'activity', 'id', 'Skor', 135, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.ml_score', 'activity.ml_score', 'activity', 'en', 'Score', 135, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.ml_confidence', 'activity.ml_confidence', 'activity', 'id', 'Keyakinan', 136,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.ml_confidence', 'activity.ml_confidence', 'activity', 'en', 'Confidence', 136,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.intensity_high', 'activity.intensity_high', 'activity', 'id', 'Tinggi', 137,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.intensity_high', 'activity.intensity_high', 'activity', 'en', 'High', 137, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.intensity_moderate', 'activity.intensity_moderate', 'activity', 'id', 'Sedang', 138,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.intensity_moderate', 'activity.intensity_moderate', 'activity', 'en', 'Moderate', 138,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.intensity_light', 'activity.intensity_light', 'activity', 'id', 'Ringan', 139,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.intensity_light', 'activity.intensity_light', 'activity', 'en', 'Light', 139,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.recommendation_hydrate_recover', 'activity.recommendation_hydrate_recover', 'activity',
        'id', 'Pertahankan hidrasi dan lakukan pemulihan setelah aktivitas.', 140, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.recommendation_hydrate_recover', 'activity.recommendation_hydrate_recover', 'activity',
        'en', 'Stay hydrated and recover after the activity.', 140, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.recommendation_increase_gradually', 'activity.recommendation_increase_gradually',
        'activity', 'id', 'Tingkatkan durasi secara bertahap sesuai kemampuan.', 141, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.recommendation_increase_gradually', 'activity.recommendation_increase_gradually',
        'activity', 'en', 'Increase duration gradually according to your ability.', 141, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.gps_searching', 'activity.gps_searching', 'activity', 'id', 'Mencari sinyal GPS...', 142,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.gps_searching', 'activity.gps_searching', 'activity', 'en', 'Searching for GPS signal...',
        142, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.gps_ready', 'activity.gps_ready', 'activity', 'id', 'GPS aktif', 143, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.gps_ready', 'activity.gps_ready', 'activity', 'en', 'GPS active', 143, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.gps_permission_denied', 'activity.gps_permission_denied', 'activity', 'id',
        'Izin lokasi ditolak.', 144, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.gps_permission_denied', 'activity.gps_permission_denied', 'activity', 'en',
        'Location permission denied.', 144, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.gps_service_disabled', 'activity.gps_service_disabled', 'activity', 'id',
        'Layanan lokasi tidak aktif.', 145, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.gps_service_disabled', 'activity.gps_service_disabled', 'activity', 'en',
        'Location service is disabled.', 145, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.gps_unavailable', 'activity.gps_unavailable', 'activity', 'id', 'GPS tidak tersedia.',
        146, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.gps_unavailable', 'activity.gps_unavailable', 'activity', 'en', 'GPS unavailable.', 146,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.saved', 'activity.saved', 'activity', 'id', 'Aktivitas tersimpan.', 147, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.saved', 'activity.saved', 'activity', 'en', 'Activity saved.', 147, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.save_failed', 'activity.save_failed', 'activity', 'id', 'Gagal menyimpan aktivitas.', 148,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.save_failed', 'activity.save_failed', 'activity', 'en', 'Failed to save activity.', 148,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.tracked_activity', 'activity.tracked_activity', 'activity', 'id', 'Aktivitas terlacak',
        149, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.tracked_activity', 'activity.tracked_activity', 'activity', 'en', 'Tracked activity', 149,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.distance', 'activity.distance', 'activity', 'id', 'Jarak', 150, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.distance', 'activity.distance', 'activity', 'en', 'Distance', 150, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.pace', 'activity.pace', 'activity', 'id', 'Pace', 151, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.pace', 'activity.pace', 'activity', 'en', 'Pace', 151, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.speed', 'activity.speed', 'activity', 'id', 'Kecepatan', 152, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.speed', 'activity.speed', 'activity', 'en', 'Speed', 152, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.elevation', 'activity.elevation', 'activity', 'id', 'Elevasi', 153, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.elevation', 'activity.elevation', 'activity', 'en', 'Elevation', 153, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.pause', 'activity.pause', 'activity', 'id', 'Jeda', 154, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.pause', 'activity.pause', 'activity', 'en', 'Pause', 154, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.resume', 'activity.resume', 'activity', 'id', 'Lanjutkan', 155, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.resume', 'activity.resume', 'activity', 'en', 'Resume', 155, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.finish', 'activity.finish', 'activity', 'id', 'Selesai', 156, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.finish', 'activity.finish', 'activity', 'en', 'Finish', 156, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.add_activity', 'activity.add_activity', 'activity', 'id', 'Tambah aktivitas', 157,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.add_activity', 'activity.add_activity', 'activity', 'en', 'Add activity', 157,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.recent_activity', 'activity.recent_activity', 'activity', 'id', 'Aktivitas terbaru', 158,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.recent_activity', 'activity.recent_activity', 'activity', 'en', 'Recent activity', 158,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.today', 'activity.today', 'activity', 'id', 'Hari ini • {minutes} menit', 159,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.today', 'activity.today', 'activity', 'en', 'Today • {minutes} min', 159, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.average', 'activity.average', 'activity', 'id', 'Rata-rata • {bpm} bpm', 160,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.average', 'activity.average', 'activity', 'en', 'Average • {bpm} bpm', 160, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.walking', 'activity.walking', 'activity', 'id', 'Jalan kaki', 161, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.walking', 'activity.walking', 'activity', 'en', 'Walking', 161, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.running', 'activity.running', 'activity', 'id', 'Lari', 162, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.running', 'activity.running', 'activity', 'en', 'Running', 162, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.cycling', 'activity.cycling', 'activity', 'id', 'Bersepeda', 163, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.cycling', 'activity.cycling', 'activity', 'en', 'Cycling', 163, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.duration', 'activity.duration', 'activity', 'id', 'Durasi', 164, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.duration', 'activity.duration', 'activity', 'en', 'Duration', 164, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.heart_rate', 'activity.heart_rate', 'activity', 'id', 'Denyut jantung', 165,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.heart_rate', 'activity.heart_rate', 'activity', 'en', 'Heart rate', 165, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.no_activity', 'activity.no_activity', 'activity', 'id',
        'Belum ada aktivitas yang dicatat.', 166, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.no_activity', 'activity.no_activity', 'activity', 'en',
        'No activity has been logged yet.', 166, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.log_activity_title', 'activity.log_activity_title', 'activity', 'id', 'Catat aktivitas',
        167, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.log_activity_title', 'activity.log_activity_title', 'activity', 'en', 'Log activity', 167,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.type', 'activity.type', 'activity', 'id', 'Jenis aktivitas', 168, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.type', 'activity.type', 'activity', 'en', 'Activity type', 168, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.save_activity', 'activity.save_activity', 'activity', 'id', 'Simpan aktivitas', 169,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.save_activity', 'activity.save_activity', 'activity', 'en', 'Save activity', 169,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.select_activity', 'activity.select_activity', 'activity', 'id', 'Pilih aktivitas', 170,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.select_activity', 'activity.select_activity', 'activity', 'en', 'Select activity', 170,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.date', 'activity.date', 'activity', 'id', 'Tanggal', 171, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.date', 'activity.date', 'activity', 'en', 'Date', 171, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.duration_minutes', 'activity.duration_minutes', 'activity', 'id', 'Durasi (menit)', 172,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.duration_minutes', 'activity.duration_minutes', 'activity', 'en', 'Duration (minutes)',
        172, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.calories_burned', 'activity.calories_burned', 'activity', 'id', 'Kalori terbakar', 173,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.calories_burned', 'activity.calories_burned', 'activity', 'en', 'Calories burned', 173,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.optional_notes', 'activity.optional_notes', 'activity', 'id', 'Catatan (opsional)', 174,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.optional_notes', 'activity.optional_notes', 'activity', 'en', 'Notes (optional)', 174,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-insights.personal_insights', 'insights.personal_insights', 'insights', 'id', 'Insight personal',
        175, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-insights.personal_insights', 'insights.personal_insights', 'insights', 'en', 'Personal insights',
        175, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-insights.recovery_check_in', 'insights.recovery_check_in', 'insights', 'id', 'Recovery check-in',
        176, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-insights.recovery_check_in', 'insights.recovery_check_in', 'insights', 'en', 'Recovery check-in',
        176, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-insights.view_detail', 'insights.view_detail', 'insights', 'id', 'Lihat detail', 177,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-insights.view_detail', 'insights.view_detail', 'insights', 'en', 'View detail', 177, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-insights.insight_disclaimer', 'insights.insight_disclaimer', 'insights', 'id',
        'Bukan diagnosis medis. Gunakan sebagai panduan kebiasaan.', 178, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-insights.insight_disclaimer', 'insights.insight_disclaimer', 'insights', 'en',
        'Not a medical diagnosis. Use this as a habit guide.', 178, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.title', 'settings.title', 'settings', 'id', 'Pengaturan', 179, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.title', 'settings.title', 'settings', 'en', 'Settings', 179, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.edit_profile', 'settings.edit_profile', 'settings', 'id', 'Edit profil', 180,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.edit_profile', 'settings.edit_profile', 'settings', 'en', 'Edit profile', 180,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.save_changes', 'settings.save_changes', 'settings', 'id', 'Simpan perubahan', 181,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.save_changes', 'settings.save_changes', 'settings', 'en', 'Save changes', 181,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.sign_out', 'settings.sign_out', 'settings', 'id', 'Keluar', 182, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.sign_out', 'settings.sign_out', 'settings', 'en', 'Sign out', 182, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.confirm_sign_out', 'settings.confirm_sign_out', 'settings', 'id',
        'Apakah kamu yakin ingin keluar dari akun ini?', 183, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.confirm_sign_out', 'settings.confirm_sign_out', 'settings', 'en',
        'Are you sure you want to sign out?', 183, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.profile_updated', 'settings.profile_updated', 'settings', 'id',
        'Profil berhasil diperbarui.', 184, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.profile_updated', 'settings.profile_updated', 'settings', 'en', 'Profile updated.', 184,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.fill_required', 'settings.fill_required', 'settings', 'id', 'Field ini wajib diisi.', 185,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.fill_required', 'settings.fill_required', 'settings', 'en', 'This field is required.',
        185, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.choose_gender', 'settings.choose_gender', 'settings', 'id', 'Pilih gender', 186,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.choose_gender', 'settings.choose_gender', 'settings', 'en', 'Choose gender', 186,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.notifications', 'settings.notifications', 'settings', 'id', 'Notifikasi', 187,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.notifications', 'settings.notifications', 'settings', 'en', 'Notifications', 187,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.privacy', 'settings.privacy', 'settings', 'id', 'Privasi dan keamanan', 188,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.privacy', 'settings.privacy', 'settings', 'en', 'Privacy and security', 188,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.help_center', 'settings.help_center', 'settings', 'id', 'Pusat bantuan', 189,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.help_center', 'settings.help_center', 'settings', 'en', 'Help center', 189, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.subtitle', 'settings.subtitle', 'settings', 'id',
        'Akun, notifikasi, privasi, dan bantuan', 190, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.subtitle', 'settings.subtitle', 'settings', 'en',
        'Account, notifications, privacy, and help', 190, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.menu', 'settings.menu', 'settings', 'id', 'Semua pengaturan', 191, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.menu', 'settings.menu', 'settings', 'en', 'All settings', 191, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.edit_profile_subtitle', 'settings.edit_profile_subtitle', 'settings', 'id',
        'Ubah nama, bio, dan data tubuh', 192, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.edit_profile_subtitle', 'settings.edit_profile_subtitle', 'settings', 'en',
        'Change name, bio, and body data', 192, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.notify_workout', 'settings.notify_workout', 'settings', 'id', 'Pengingat latihan', 193,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.notify_workout', 'settings.notify_workout', 'settings', 'en', 'Workout reminders', 193,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.notify_workout_subtitle', 'settings.notify_workout_subtitle', 'settings', 'id',
        'Ingatkan sesi latihan dan istirahat.', 194, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.notify_workout_subtitle', 'settings.notify_workout_subtitle', 'settings', 'en',
        'Remind you about sessions and rest.', 194, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.notify_health', 'settings.notify_health', 'settings', 'id', 'Peringatan kesehatan', 195,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.notify_health', 'settings.notify_health', 'settings', 'en', 'Health alerts', 195,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.notify_health_subtitle', 'settings.notify_health_subtitle', 'settings', 'id',
        'Hasil pengukuran dan tanda yang perlu ditinjau.', 196, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.notify_health_subtitle', 'settings.notify_health_subtitle', 'settings', 'en',
        'Measurement results and signs worth reviewing.', 196, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.notify_insights', 'settings.notify_insights', 'settings', 'id', 'Insight mingguan', 197,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.notify_insights', 'settings.notify_insights', 'settings', 'en', 'Weekly insights', 197,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.notify_insights_subtitle', 'settings.notify_insights_subtitle', 'settings', 'id',
        'Ringkasan progres setiap minggu.', 198, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.notify_insights_subtitle', 'settings.notify_insights_subtitle', 'settings', 'en',
        'A weekly progress summary.', 198, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.notify_marketing', 'settings.notify_marketing', 'settings', 'id', 'Promosi dan produk',
        199, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.notify_marketing', 'settings.notify_marketing', 'settings', 'en',
        'Promotions and product news', 199, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.notify_marketing_subtitle', 'settings.notify_marketing_subtitle', 'settings', 'id',
        'Tips dan informasi fitur baru.', 200, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.notify_marketing_subtitle', 'settings.notify_marketing_subtitle', 'settings', 'en',
        'Tips and new feature updates.', 200, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.location', 'settings.location', 'settings', 'id', 'Izin lokasi', 201, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.location', 'settings.location', 'settings', 'en', 'Location permissions', 201,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.location_subtitle', 'settings.location_subtitle', 'settings', 'id',
        'Kelola akses GPS untuk pelacakan aktivitas.', 202, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.location_subtitle', 'settings.location_subtitle', 'settings', 'en',
        'Manage GPS access for activity tracking.', 202, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.privacy_policy', 'settings.privacy_policy', 'settings', 'id', 'Kebijakan privasi', 203,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.privacy_policy', 'settings.privacy_policy', 'settings', 'en', 'Privacy policy', 203,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.privacy_body', 'settings.privacy_body', 'settings', 'id',
        'FitSense menyimpan data kesehatan hanya untuk akun Anda. Data dikirim melalui koneksi terenkripsi, disimpan untuk menjalankan fitur, dan dapat diekspor atau dihapus. Hasil kesehatan bersifat skrining, bukan diagnosis medis.',
        204, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.privacy_body', 'settings.privacy_body', 'settings', 'en',
        'FitSense stores health data only for your account. Data travels over encrypted connections, is kept to run the features, and can be exported or deleted. Health results are screening, not a medical diagnosis.',
        204, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.terms', 'settings.terms', 'settings', 'id', 'Syarat & ketentuan', 205, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.terms', 'settings.terms', 'settings', 'en', 'Terms of service', 205, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.terms_body', 'settings.terms_body', 'settings', 'id',
        'FitSense adalah alat bantu kebugaran dan skrining edukatif. Aplikasi tidak menggantikan tenaga kesehatan profesional. Gunakan sesuai kemampuan Anda dan hentikan aktivitas bila merasa nyeri atau sakit.',
        206, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.terms_body', 'settings.terms_body', 'settings', 'en',
        'FitSense is a fitness and educational screening aid. It does not replace professional healthcare. Use it within your ability and stop exercising if you feel pain or unwell.',
        206, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.export_data', 'settings.export_data', 'settings', 'id', 'Ekspor data', 207, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.export_data', 'settings.export_data', 'settings', 'en', 'Export data', 207, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.export_data_subtitle', 'settings.export_data_subtitle', 'settings', 'id',
        'Minta salinan data akun Anda.', 208, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.export_data_subtitle', 'settings.export_data_subtitle', 'settings', 'en',
        'Request a copy of your account data.', 208, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.export_data_body', 'settings.export_data_body', 'settings', 'id',
        'Permintaan ekspor akan diproses lewat dukungan. Hubungi support@fitsense.app dari email akun Anda.', 209,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.export_data_body', 'settings.export_data_body', 'settings', 'en',
        'Export requests are handled through support. Contact support@fitsense.app from your account email.', 209,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.delete_account', 'settings.delete_account', 'settings', 'id', 'Hapus akun', 210,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.delete_account', 'settings.delete_account', 'settings', 'en', 'Delete account', 210,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.delete_account_subtitle', 'settings.delete_account_subtitle', 'settings', 'id',
        'Hapus akun dan data terkait secara permanen.', 211, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.delete_account_subtitle', 'settings.delete_account_subtitle', 'settings', 'en',
        'Permanently remove your account and related data.', 211, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.delete_account_confirm', 'settings.delete_account_confirm', 'settings', 'id',
        'Hapus akun ini permanen? Tindakan ini tidak bisa dibatalkan.', 212, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.delete_account_confirm', 'settings.delete_account_confirm', 'settings', 'en',
        'Delete this account permanently? This cannot be undone.', 212, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.delete_account_failed', 'settings.delete_account_failed', 'settings', 'id',
        'Akun belum bisa dihapus. Periksa koneksi atau hubungi dukungan jika masalah berlanjut.', 213, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.delete_account_failed', 'settings.delete_account_failed', 'settings', 'en',
        'The account could not be deleted. Check your connection or contact support if the problem continues.', 213,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.delete_account_reauth_required', 'settings.delete_account_reauth_required', 'settings',
        'id',
        'Sesi keamanan sudah kedaluwarsa. Masuk kembali untuk mengonfirmasi identitas, lalu coba hapus akun lagi.', 214,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.delete_account_reauth_required', 'settings.delete_account_reauth_required', 'settings',
        'en', 'For security, sign in again to confirm your identity, then try deleting the account again.', 214,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.delete_account_success', 'settings.delete_account_success', 'settings', 'id',
        'Akun berhasil dihapus.', 215, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.delete_account_success', 'settings.delete_account_success', 'settings', 'en',
        'Account deleted.', 215, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.support_and_about', 'settings.support_and_about', 'settings', 'id', 'Bantuan & tentang',
        216, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.support_and_about', 'settings.support_and_about', 'settings', 'en', 'Support & about',
        216, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.help_center_body', 'settings.help_center_body', 'settings', 'id',
        'Butuh bantuan? Kirim pertanyaan ke support@fitsense.app dan kami akan membantu.', 217, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.help_center_body', 'settings.help_center_body', 'settings', 'en',
        'Need help? Email support@fitsense.app and we will help.', 217, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.licenses', 'settings.licenses', 'settings', 'id', 'Lisensi open source', 218,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.licenses', 'settings.licenses', 'settings', 'en', 'Open source licenses', 218,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.version', 'settings.version', 'settings', 'id', 'Versi aplikasi', 219, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.version', 'settings.version', 'settings', 'en', 'App version', 219, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.about_body', 'settings.about_body', 'settings', 'id',
        'FitSense membantu Anda berolahraga, memantau tanda vital, dan memahami data tubuh dengan penjelasan yang jelas.',
        220, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.about_body', 'settings.about_body', 'settings', 'en',
        'FitSense helps you exercise, track vital signs, and understand your body data with clear explanations.', 220,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-settings.notification_preference', 'settings.notification_preference', 'settings', 'id',
        'Preferensi notifikasi disimpan di perangkat ini.', 221, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-settings.notification_preference', 'settings.notification_preference', 'settings', 'en',
        'Notification preferences are saved on this device.', 221, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.summary', 'health.summary', 'health', 'id', 'Ringkasan kesehatan', 222, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.summary', 'health.summary', 'health', 'en', 'Health summary', 222, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.resting_heart_rate', 'health.resting_heart_rate', 'health', 'id', 'Denyut nadi istirahat',
        223, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.resting_heart_rate', 'health.resting_heart_rate', 'health', 'en', 'Resting heart rate', 223,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.last_measured', 'health.last_measured', 'health', 'id', 'Terakhir diukur', 224,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.last_measured', 'health.last_measured', 'health', 'en', 'Last measured', 224, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.source', 'health.source', 'health', 'id', 'Sumber data', 225, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.source', 'health.source', 'health', 'en', 'Data source', 225, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.readings_count', 'health.readings_count', 'health', 'id', 'Jumlah pengukuran', 226,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.readings_count', 'health.readings_count', 'health', 'en', 'Readings', 226, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.no_health_data', 'health.no_health_data', 'health', 'id', 'Belum ada data kesehatan', 227,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.no_health_data', 'health.no_health_data', 'health', 'en', 'No health data yet', 227,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.no_health_data_message', 'health.no_health_data_message', 'health', 'id',
        'Catat pengukuran pertama untuk melihat tren jantungmu.', 228, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.no_health_data_message', 'health.no_health_data_message', 'health', 'en',
        'Log your first measurement to see your heart trends.', 228, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.add_measurement', 'health.add_measurement', 'health', 'id', 'Catat pengukuran', 229,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.add_measurement', 'health.add_measurement', 'health', 'en', 'Log measurement', 229,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.save_measurement', 'health.save_measurement', 'health', 'id', 'Simpan pengukuran', 230,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.save_measurement', 'health.save_measurement', 'health', 'en', 'Save measurement', 230,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.measurement_saved', 'health.measurement_saved', 'health', 'id', 'Pengukuran tersimpan', 231,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.measurement_saved', 'health.measurement_saved', 'health', 'en', 'Measurement saved', 231,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.alerts', 'health.alerts', 'health', 'id', 'Peringatan kesehatan', 232, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.alerts', 'health.alerts', 'health', 'en', 'Health alerts', 232, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.no_health_alerts', 'health.no_health_alerts', 'health', 'id', 'Tidak ada peringatan aktif',
        233, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.no_health_alerts', 'health.no_health_alerts', 'health', 'en', 'No active alerts', 233,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.no_health_alerts_message', 'health.no_health_alerts_message', 'health', 'id',
        'Backend belum menemukan pola yang perlu perhatian.', 234, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.no_health_alerts_message', 'health.no_health_alerts_message', 'health', 'en',
        'No patterns need attention yet.', 234, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.sleep_minutes_label', 'health.sleep_minutes_label', 'health', 'id', 'Tidur (menit)', 235,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.sleep_minutes_label', 'health.sleep_minutes_label', 'health', 'en', 'Sleep (minutes)', 235,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.and_heart', 'health.and_heart', 'health', 'id', 'Kesehatan & jantung', 236, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.and_heart', 'health.and_heart', 'health', 'en', 'Health & heart', 236, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.heart_rate_detail', 'health.heart_rate_detail', 'health', 'id', 'Detail denyut nadi', 237,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.heart_rate_detail', 'health.heart_rate_detail', 'health', 'en', 'Heart rate detail', 237,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.stale_health_data', 'health.stale_health_data', 'health', 'id',
        'Data mungkin tidak terbaru', 238, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.stale_health_data', 'health.stale_health_data', 'health', 'en', 'Data may be stale', 238,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.offline_cached_data', 'health.offline_cached_data', 'health', 'id',
        'Menampilkan data tersimpan. Periksa koneksi internetmu.', 239, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.offline_cached_data', 'health.offline_cached_data', 'health', 'en',
        'Showing saved data. Check your connection.', 239, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.pending_sync_writes.one', 'health.pending_sync_writes.one', 'health', 'id',
        '{count} perubahan menunggu sinkronisasi.', 240, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.pending_sync_writes.one', 'health.pending_sync_writes.one', 'health', 'en',
        '{count} change waiting to sync.', 240, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.pending_sync_writes.other', 'health.pending_sync_writes.other', 'health', 'id',
        '{count} perubahan menunggu sinkronisasi.', 241, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.pending_sync_writes.other', 'health.pending_sync_writes.other', 'health', 'en',
        '{count} changes waiting to sync.', 241, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.measurement_queued', 'health.measurement_queued', 'health', 'id',
        'Pengukuran disimpan dan akan dikirim saat online.', 242, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.measurement_queued', 'health.measurement_queued', 'health', 'en',
        'Measurement saved and will sync when you are online.', 242, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.changes_queued', 'health.changes_queued', 'health', 'id',
        'Perubahan disimpan dan akan dikirim saat online.', 243, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.changes_queued', 'health.changes_queued', 'health', 'en',
        'Changes saved and will sync when you are online.', 243, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.view_heart_rate', 'health.view_heart_rate', 'health', 'id', 'Lihat denyut nadi', 244,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.view_heart_rate', 'health.view_heart_rate', 'health', 'en', 'View heart rate', 244,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.min_heart_rate_label', 'health.min_heart_rate_label', 'health', 'id', 'Denyut minimum', 245,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.min_heart_rate_label', 'health.min_heart_rate_label', 'health', 'en', 'Minimum heart rate',
        245, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.max_heart_rate_label', 'health.max_heart_rate_label', 'health', 'id', 'Denyut maksimum',
        246, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.max_heart_rate_label', 'health.max_heart_rate_label', 'health', 'en', 'Maximum heart rate',
        246, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.heart_rate_detail_value', 'health.heart_rate_detail_value', 'health', 'id',
        'istirahat {resting} bpm · maks {max}', 247, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.heart_rate_detail_value', 'health.heart_rate_detail_value', 'health', 'en',
        'resting {resting} bpm · max {max}', 247, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.source_manual', 'health.source_manual', 'health', 'id', 'Input manual', 248, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.source_manual', 'health.source_manual', 'health', 'en', 'Manual entry', 248, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.source_sensor', 'health.source_sensor', 'health', 'id', 'Sensor', 249, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.source_sensor', 'health.source_sensor', 'health', 'en', 'Sensor', 249, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.source_wearable', 'health.source_wearable', 'health', 'id', 'Wearable', 250, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.source_wearable', 'health.source_wearable', 'health', 'en', 'Wearable', 250, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.source_gps', 'health.source_gps', 'health', 'id', 'GPS', 251, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.source_gps', 'health.source_gps', 'health', 'en', 'GPS', 251, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.source_activity_sync', 'health.source_activity_sync', 'health', 'id',
        'Sinkronisasi aktivitas', 252, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.source_activity_sync', 'health.source_activity_sync', 'health', 'en', 'Activity sync', 252,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.source_glucometer', 'health.source_glucometer', 'health', 'id', 'Glukometer', 253,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.source_glucometer', 'health.source_glucometer', 'health', 'en', 'Glucometer', 253,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.source_ecg', 'health.source_ecg', 'health', 'id', 'ECG', 254, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.source_ecg', 'health.source_ecg', 'health', 'en', 'ECG', 254, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.source_lab', 'health.source_lab', 'health', 'id', 'Hasil lab', 255, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.source_lab', 'health.source_lab', 'health', 'en', 'Lab result', 255, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.source_integration', 'health.source_integration', 'health', 'id', 'Integrasi', 256,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.source_integration', 'health.source_integration', 'health', 'en', 'Integration', 256,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.source_body_metrics', 'health.source_body_metrics', 'health', 'id', 'Data tubuh', 257,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.source_body_metrics', 'health.source_body_metrics', 'health', 'en', 'Body metrics', 257,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health.source_activity', 'health.source_activity', 'health', 'id', 'Aktivitas', 258, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health.source_activity', 'health.source_activity', 'health', 'en', 'Activity', 258, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-states.home_load_failed_title', 'states.home_load_failed_title', 'states', 'id',
        'Gagal memuat beranda', 259, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-states.home_load_failed_title', 'states.home_load_failed_title', 'states', 'en',
        'Could not load home', 259, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-states.load_failed_title', 'states.load_failed_title', 'states', 'id', 'Gagal memuat data', 260,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-states.load_failed_title', 'states.load_failed_title', 'states', 'en', 'Could not load data', 260,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-states.load_failed_message', 'states.load_failed_message', 'states', 'id',
        'Periksa koneksi internetmu, lalu coba lagi.', 261, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-states.load_failed_message', 'states.load_failed_message', 'states', 'en',
        'Check your connection and try again.', 261, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-states.retry', 'states.retry', 'states', 'id', 'Coba lagi', 262, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-states.retry', 'states.retry', 'states', 'en', 'Retry', 262, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-states.invalid_number', 'states.invalid_number', 'states', 'id', 'Masukkan angka yang valid', 263,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-states.invalid_number', 'states.invalid_number', 'states', 'en', 'Enter a valid number', 263,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-states.invalid_number_input', 'states.invalid_number_input', 'states', 'id', 'Angka tidak valid',
        264, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-states.invalid_number_input', 'states.invalid_number_input', 'states', 'en',
        'Enter a valid number', 264, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.title', 'health_intelligence.title', 'health_intelligence', 'id',
        'Kecerdasan kesehatan', 265, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.title', 'health_intelligence.title', 'health_intelligence', 'en',
        'Health intelligence', 265, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.assessment', 'health_intelligence.assessment', 'health_intelligence', 'id',
        'Penilaian kesehatan', 266, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.assessment', 'health_intelligence.assessment', 'health_intelligence', 'en',
        'Health assessment', 266, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.assessment_subtitle', 'health_intelligence.assessment_subtitle',
        'health_intelligence', 'id', 'Prediksi risiko, organ, dan tanda vital dari data tubuhmu.', 267, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.assessment_subtitle', 'health_intelligence.assessment_subtitle',
        'health_intelligence', 'en', 'Risk, organ, and vital-sign screening from your body data.', 267, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.symptom_checker', 'health_intelligence.symptom_checker', 'health_intelligence',
        'id', 'Pemeriksa gejala', 268, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.symptom_checker', 'health_intelligence.symptom_checker', 'health_intelligence',
        'en', 'Symptom checker', 268, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.symptom_checker_subtitle', 'health_intelligence.symptom_checker_subtitle',
        'health_intelligence', 'id', 'Pilih gejala untuk melihat kemungkinan kondisi dan organ terkait.', 269,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.symptom_checker_subtitle', 'health_intelligence.symptom_checker_subtitle',
        'health_intelligence', 'en', 'Pick symptoms to see possible conditions and affected organs.', 269,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.symptoms_count.one', 'health_intelligence.symptoms_count.one',
        'health_intelligence', 'id', '{count} gejala', 270, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.symptoms_count.one', 'health_intelligence.symptoms_count.one',
        'health_intelligence', 'en', '{count} symptom', 270, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.symptoms_count.other', 'health_intelligence.symptoms_count.other',
        'health_intelligence', 'id', '{count} gejala', 271, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.symptoms_count.other', 'health_intelligence.symptoms_count.other',
        'health_intelligence', 'en', '{count} symptoms', 271, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.body_composition', 'health_intelligence.body_composition',
        'health_intelligence', 'id', 'Komposisi tubuh', 272, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.body_composition', 'health_intelligence.body_composition',
        'health_intelligence', 'en', 'Body composition', 272, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.body_metrics', 'health_intelligence.body_metrics', 'health_intelligence', 'id',
        'Data tubuh', 273, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.body_metrics', 'health_intelligence.body_metrics', 'health_intelligence', 'en',
        'Body metrics', 273, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.body_metrics_subtitle', 'health_intelligence.body_metrics_subtitle',
        'health_intelligence', 'id', 'Berat, lemak tubuh, massa otot, dan lingkar pinggang.', 274, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.body_metrics_subtitle', 'health_intelligence.body_metrics_subtitle',
        'health_intelligence', 'en', 'Weight, body fat, muscle mass, and waist.', 274, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.activity_sync_subtitle', 'health_intelligence.activity_sync_subtitle',
        'health_intelligence', 'id', 'Hubungkan dan sinkronkan aktivitas.', 275, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.activity_sync_subtitle', 'health_intelligence.activity_sync_subtitle',
        'health_intelligence', 'en', 'Connect and sync activities.', 275, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.training_and_health', 'health_intelligence.training_and_health',
        'health_intelligence', 'id', 'Latihan & kesehatan', 276, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.training_and_health', 'health_intelligence.training_and_health',
        'health_intelligence', 'en', 'Training & health', 276, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.bmi_label', 'health_intelligence.bmi_label', 'health_intelligence', 'id',
        'BMI', 277, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.bmi_label', 'health_intelligence.bmi_label', 'health_intelligence', 'en',
        'BMI', 277, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.ideal_weight_label', 'health_intelligence.ideal_weight_label',
        'health_intelligence', 'id', 'Berat ideal', 278, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.ideal_weight_label', 'health_intelligence.ideal_weight_label',
        'health_intelligence', 'en', 'Ideal weight', 278, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.heart_rate_label', 'health_intelligence.heart_rate_label',
        'health_intelligence', 'id', 'Detak jantung & nadi', 279, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.heart_rate_label', 'health_intelligence.heart_rate_label',
        'health_intelligence', 'en', 'Heart rate & pulse', 279, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.band_high', 'health_vitals.band_high', 'health_vitals', 'id', 'Tinggi', 366,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.blood_pressure_label', 'health_intelligence.blood_pressure_label',
        'health_intelligence', 'id', 'Tekanan darah', 280, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.blood_pressure_label', 'health_intelligence.blood_pressure_label',
        'health_intelligence', 'en', 'Blood pressure', 280, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.blood_glucose_label', 'health_intelligence.blood_glucose_label',
        'health_intelligence', 'id', 'Gula darah', 281, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.blood_glucose_label', 'health_intelligence.blood_glucose_label',
        'health_intelligence', 'en', 'Blood glucose', 281, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.oxygen_saturation_label', 'health_intelligence.oxygen_saturation_label',
        'health_intelligence', 'id', 'Saturasi oksigen', 282, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.oxygen_saturation_label', 'health_intelligence.oxygen_saturation_label',
        'health_intelligence', 'en', 'Oxygen saturation', 282, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.body_temperature_label', 'health_intelligence.body_temperature_label',
        'health_intelligence', 'id', 'Suhu tubuh', 283, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.body_temperature_label', 'health_intelligence.body_temperature_label',
        'health_intelligence', 'en', 'Body temperature', 283, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.percent_value', 'health_intelligence.percent_value', 'health_intelligence',
        'id', '{value}%', 284, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.percent_value', 'health_intelligence.percent_value', 'health_intelligence',
        'en', '{value}%', 284, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.use_activity_for_sports', 'health_intelligence.use_activity_for_sports',
        'health_intelligence', 'id', 'Gunakan fitur Aktivitas untuk olahraga.', 285, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.use_activity_for_sports', 'health_intelligence.use_activity_for_sports',
        'health_intelligence', 'en', 'Use the Activity feature for sports tracking.', 285, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.body_system_signals', 'health_intelligence.body_system_signals',
        'health_intelligence', 'id', 'Sinyal sistem tubuh', 286, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.body_system_signals', 'health_intelligence.body_system_signals',
        'health_intelligence', 'en', 'Body-system signals', 286, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.risk_prediction', 'health_intelligence.risk_prediction', 'health_intelligence',
        'id', 'Prediksi risiko', 287, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.risk_prediction', 'health_intelligence.risk_prediction', 'health_intelligence',
        'en', 'Risk prediction', 287, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.cardiovascular_risk', 'health_intelligence.cardiovascular_risk',
        'health_intelligence', 'id', 'Risiko kardiovaskular', 288, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.cardiovascular_risk', 'health_intelligence.cardiovascular_risk',
        'health_intelligence', 'en', 'Cardiovascular risk', 288, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.diabetes_risk', 'health_intelligence.diabetes_risk', 'health_intelligence',
        'id', 'Risiko diabetes', 289, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.diabetes_risk', 'health_intelligence.diabetes_risk', 'health_intelligence',
        'en', 'Diabetes risk', 289, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.organ_systems', 'health_intelligence.organ_systems', 'health_intelligence',
        'id', 'Sistem organ', 290, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.organ_systems', 'health_intelligence.organ_systems', 'health_intelligence',
        'en', 'Organ systems', 290, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.recommendations', 'health_intelligence.recommendations', 'health_intelligence',
        'id', 'Rekomendasi', 291, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.recommendations', 'health_intelligence.recommendations', 'health_intelligence',
        'en', 'Recommendations', 291, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.contributing_factors', 'health_intelligence.contributing_factors',
        'health_intelligence', 'id', 'Faktor yang memengaruhi', 292, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.contributing_factors', 'health_intelligence.contributing_factors',
        'health_intelligence', 'en', 'Contributing factors', 292, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.not_measured_yet', 'health_intelligence.not_measured_yet',
        'health_intelligence', 'id', 'Belum diukur', 293, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.not_measured_yet', 'health_intelligence.not_measured_yet',
        'health_intelligence', 'en', 'Not measured yet', 293, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.risk_low', 'health_intelligence.risk_low', 'health_intelligence', 'id',
        'Rendah', 294, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.risk_low', 'health_intelligence.risk_low', 'health_intelligence', 'en', 'Low',
        294, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.risk_moderate', 'health_intelligence.risk_moderate', 'health_intelligence',
        'id', 'Sedang', 295, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.risk_moderate', 'health_intelligence.risk_moderate', 'health_intelligence',
        'en', 'Moderate', 295, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.risk_high', 'health_intelligence.risk_high', 'health_intelligence', 'id',
        'Tinggi', 296, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.risk_high', 'health_intelligence.risk_high', 'health_intelligence', 'en',
        'High', 296, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.risk_very_high', 'health_intelligence.risk_very_high', 'health_intelligence',
        'id', 'Sangat tinggi', 297, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.risk_very_high', 'health_intelligence.risk_very_high', 'health_intelligence',
        'en', 'Very high', 297, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.status_good', 'health_intelligence.status_good', 'health_intelligence', 'id',
        'Baik', 298, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.status_good', 'health_intelligence.status_good', 'health_intelligence', 'en',
        'Good', 298, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.status_attention', 'health_intelligence.status_attention',
        'health_intelligence', 'id', 'Perlu perhatian', 299, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.status_attention', 'health_intelligence.status_attention',
        'health_intelligence', 'en', 'Needs attention', 299, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.status_warning', 'health_intelligence.status_warning', 'health_intelligence',
        'id', 'Peringatan', 300, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.status_warning', 'health_intelligence.status_warning', 'health_intelligence',
        'en', 'Warning', 300, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.select_symptoms', 'health_intelligence.select_symptoms', 'health_intelligence',
        'id', 'Pilih gejala yang kamu rasakan', 301, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.select_symptoms', 'health_intelligence.select_symptoms', 'health_intelligence',
        'en', 'Select the symptoms you feel', 301, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.severity', 'health_intelligence.severity', 'health_intelligence', 'id',
        'Tingkat keparahan', 302, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.severity', 'health_intelligence.severity', 'health_intelligence', 'en',
        'Severity', 302, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.severity_mild', 'health_intelligence.severity_mild', 'health_intelligence',
        'id', 'Ringan', 303, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.severity_mild', 'health_intelligence.severity_mild', 'health_intelligence',
        'en', 'Mild', 303, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.severity_moderate', 'health_intelligence.severity_moderate',
        'health_intelligence', 'id', 'Sedang', 304, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.severity_moderate', 'health_intelligence.severity_moderate',
        'health_intelligence', 'en', 'Moderate', 304, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.severity_severe', 'health_intelligence.severity_severe', 'health_intelligence',
        'id', 'Berat', 305, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.severity_severe', 'health_intelligence.severity_severe', 'health_intelligence',
        'en', 'Severe', 305, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.duration_days', 'health_intelligence.duration_days', 'health_intelligence',
        'id', 'Sudah berapa hari?', 306, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.duration_days', 'health_intelligence.duration_days', 'health_intelligence',
        'en', 'How many days?', 306, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.analyze_symptoms', 'health_intelligence.analyze_symptoms',
        'health_intelligence', 'id', 'Analisis gejala', 307, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.analyze_symptoms', 'health_intelligence.analyze_symptoms',
        'health_intelligence', 'en', 'Analyze symptoms', 307, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.possible_conditions', 'health_intelligence.possible_conditions',
        'health_intelligence', 'id', 'Kemungkinan kondisi', 308, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.possible_conditions', 'health_intelligence.possible_conditions',
        'health_intelligence', 'en', 'Possible conditions', 308, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.red_flags', 'health_intelligence.red_flags', 'health_intelligence', 'id',
        'Tanda bahaya', 309, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.red_flags', 'health_intelligence.red_flags', 'health_intelligence', 'en',
        'Red flags', 309, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.affected_body_systems', 'health_intelligence.affected_body_systems',
        'health_intelligence', 'id', 'Bagian tubuh terkait', 310, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.affected_body_systems', 'health_intelligence.affected_body_systems',
        'health_intelligence', 'en', 'Affected body systems', 310, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.urgency_emergency', 'health_intelligence.urgency_emergency',
        'health_intelligence', 'id', 'Segera cari bantuan darurat', 311, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.urgency_emergency', 'health_intelligence.urgency_emergency',
        'health_intelligence', 'en', 'Seek emergency help now', 311, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.urgency_urgent', 'health_intelligence.urgency_urgent', 'health_intelligence',
        'id', 'Periksa ke dokter hari ini', 312, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.urgency_urgent', 'health_intelligence.urgency_urgent', 'health_intelligence',
        'en', 'See a doctor today', 312, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.urgency_consult', 'health_intelligence.urgency_consult', 'health_intelligence',
        'id', 'Jadwalkan konsultasi dokter', 313, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.urgency_consult', 'health_intelligence.urgency_consult', 'health_intelligence',
        'en', 'Schedule a doctor visit', 313, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.urgency_self_care', 'health_intelligence.urgency_self_care',
        'health_intelligence', 'id', 'Istirahat & pantau di rumah', 314, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.urgency_self_care', 'health_intelligence.urgency_self_care',
        'health_intelligence', 'en', 'Rest and monitor at home', 314, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.select_at_least_one_symptom',
        'health_intelligence.select_at_least_one_symptom', 'health_intelligence', 'id', 'Pilih minimal satu gejala.',
        315, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.select_at_least_one_symptom',
        'health_intelligence.select_at_least_one_symptom', 'health_intelligence', 'en', 'Select at least one symptom.',
        315, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.matching_percent', 'health_intelligence.matching_percent',
        'health_intelligence', 'id', 'Kecocokan', 316, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.matching_percent', 'health_intelligence.matching_percent',
        'health_intelligence', 'en', 'Match', 316, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.medical_disclaimer', 'health_intelligence.medical_disclaimer',
        'health_intelligence', 'id', 'Bukan diagnosis medis. Selalu konsultasikan dengan tenaga kesehatan profesional.',
        317, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.medical_disclaimer', 'health_intelligence.medical_disclaimer',
        'health_intelligence', 'en', 'Not a medical diagnosis. Always consult a healthcare professional.', 317,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.data_quality', 'health_intelligence.data_quality', 'health_intelligence', 'id',
        'Kualitas data', 318, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.data_quality', 'health_intelligence.data_quality', 'health_intelligence', 'en',
        'Data quality', 318, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.confidence', 'health_intelligence.confidence', 'health_intelligence', 'id',
        'Tingkat keyakinan', 319, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.confidence', 'health_intelligence.confidence', 'health_intelligence', 'en',
        'Confidence', 319, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.source', 'health_intelligence.source', 'health_intelligence', 'id',
        'Sumber pengukuran', 320, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.source', 'health_intelligence.source', 'health_intelligence', 'en',
        'Measurement source', 320, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.limitations', 'health_intelligence.limitations', 'health_intelligence', 'id',
        'Batasan hasil', 321, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.limitations', 'health_intelligence.limitations', 'health_intelligence', 'en',
        'Result limitations', 321, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.insufficient_data', 'health_intelligence.insufficient_data',
        'health_intelligence', 'id', 'Data belum cukup untuk menghasilkan analisis yang andal.', 322, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.insufficient_data', 'health_intelligence.insufficient_data',
        'health_intelligence', 'en', 'There is not enough data for a reliable analysis.', 322, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.stale_data', 'health_intelligence.stale_data', 'health_intelligence', 'id',
        'Data sudah lama dan mungkin tidak mewakili kondisi saat ini.', 323, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.stale_data', 'health_intelligence.stale_data', 'health_intelligence', 'en',
        'The data is stale and may not represent the current condition.', 323, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.fitness', 'health_intelligence.fitness', 'health_intelligence', 'id',
        'Fitness', 324, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.fitness', 'health_intelligence.fitness', 'health_intelligence', 'en',
        'Fitness', 324, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.gym', 'health_intelligence.gym', 'health_intelligence', 'id', 'Gym', 325,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.gym', 'health_intelligence.gym', 'health_intelligence', 'en', 'Gym', 325,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.home_workout', 'health_intelligence.home_workout', 'health_intelligence', 'id',
        'Latihan Fisik di rumah', 326, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.home_workout', 'health_intelligence.home_workout', 'health_intelligence', 'en',
        'Home workout', 326, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.status_ok', 'health_intelligence.status_ok', 'health_intelligence', 'id',
        'Berhasil dianalisis', 327, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.status_ok', 'health_intelligence.status_ok', 'health_intelligence', 'en',
        'Analyzed', 327, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.status_insufficient', 'health_intelligence.status_insufficient',
        'health_intelligence', 'id', 'Data belum cukup', 328, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.status_insufficient', 'health_intelligence.status_insufficient',
        'health_intelligence', 'en', 'Insufficient data', 328, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.status_stale', 'health_intelligence.status_stale', 'health_intelligence', 'id',
        'Data lama', 329, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.status_stale', 'health_intelligence.status_stale', 'health_intelligence', 'en',
        'Stale data', 329, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.status_invalid', 'health_intelligence.status_invalid', 'health_intelligence',
        'id', 'Data tidak valid', 330, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.status_invalid', 'health_intelligence.status_invalid', 'health_intelligence',
        'en', 'Invalid data', 330, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.status_error', 'health_intelligence.status_error', 'health_intelligence', 'id',
        'Terjadi kesalahan', 331, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.status_error', 'health_intelligence.status_error', 'health_intelligence', 'en',
        'Something went wrong', 331, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.quality_high', 'health_intelligence.quality_high', 'health_intelligence', 'id',
        'Tinggi', 332, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.quality_high', 'health_intelligence.quality_high', 'health_intelligence', 'en',
        'High', 332, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.quality_medium', 'health_intelligence.quality_medium', 'health_intelligence',
        'id', 'Sedang', 333, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.quality_medium', 'health_intelligence.quality_medium', 'health_intelligence',
        'en', 'Medium', 333, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.quality_low', 'health_intelligence.quality_low', 'health_intelligence', 'id',
        'Rendah', 334, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.quality_low', 'health_intelligence.quality_low', 'health_intelligence', 'en',
        'Low', 334, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.quality_insufficient', 'health_intelligence.quality_insufficient',
        'health_intelligence', 'id', 'Tidak cukup', 335, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.quality_insufficient', 'health_intelligence.quality_insufficient',
        'health_intelligence', 'en', 'Insufficient', 335, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.symptom_risk_emergency', 'health_intelligence.symptom_risk_emergency',
        'health_intelligence', 'id', 'Darurat', 336, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.symptom_risk_emergency', 'health_intelligence.symptom_risk_emergency',
        'health_intelligence', 'en', 'Emergency', 336, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.symptom_risk_urgent', 'health_intelligence.symptom_risk_urgent',
        'health_intelligence', 'id', 'Perlu segera', 337, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.symptom_risk_urgent', 'health_intelligence.symptom_risk_urgent',
        'health_intelligence', 'en', 'Urgent', 337, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.symptom_risk_elevated', 'health_intelligence.symptom_risk_elevated',
        'health_intelligence', 'id', 'Perlu perhatian', 338, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.symptom_risk_elevated', 'health_intelligence.symptom_risk_elevated',
        'health_intelligence', 'en', 'Needs attention', 338, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.symptom_risk_low', 'health_intelligence.symptom_risk_low',
        'health_intelligence', 'id', 'Rendah', 339, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.symptom_risk_low', 'health_intelligence.symptom_risk_low',
        'health_intelligence', 'en', 'Low', 339, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.symptom_risk_unknown', 'health_intelligence.symptom_risk_unknown',
        'health_intelligence', 'id', 'Belum diketahui', 340, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.symptom_risk_unknown', 'health_intelligence.symptom_risk_unknown',
        'health_intelligence', 'en', 'Unknown', 340, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.system_cardiovascular', 'health_intelligence.system_cardiovascular',
        'health_intelligence', 'id', 'Kardiovaskular', 341, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.system_cardiovascular', 'health_intelligence.system_cardiovascular',
        'health_intelligence', 'en', 'Cardiovascular', 341, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.system_respiratory', 'health_intelligence.system_respiratory',
        'health_intelligence', 'id', 'Pernapasan', 342, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.system_respiratory', 'health_intelligence.system_respiratory',
        'health_intelligence', 'en', 'Respiratory', 342, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.system_nervous', 'health_intelligence.system_nervous', 'health_intelligence',
        'id', 'Saraf', 343, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.system_nervous', 'health_intelligence.system_nervous', 'health_intelligence',
        'en', 'Nervous', 343, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.system_digestive', 'health_intelligence.system_digestive',
        'health_intelligence', 'id', 'Pencernaan', 344, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.system_digestive', 'health_intelligence.system_digestive',
        'health_intelligence', 'en', 'Digestive', 344, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.system_musculoskeletal', 'health_intelligence.system_musculoskeletal',
        'health_intelligence', 'id', 'Muskuloskeletal', 345, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.system_musculoskeletal', 'health_intelligence.system_musculoskeletal',
        'health_intelligence', 'en', 'Musculoskeletal', 345, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.system_skin', 'health_intelligence.system_skin', 'health_intelligence', 'id',
        'Kulit', 346, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.system_skin', 'health_intelligence.system_skin', 'health_intelligence', 'en',
        'Skin', 346, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.system_urinary', 'health_intelligence.system_urinary', 'health_intelligence',
        'id', 'Urinaria', 347, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.system_urinary', 'health_intelligence.system_urinary', 'health_intelligence',
        'en', 'Urinary', 347, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.system_endocrine', 'health_intelligence.system_endocrine',
        'health_intelligence', 'id', 'Endokrin', 348, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.system_endocrine', 'health_intelligence.system_endocrine',
        'health_intelligence', 'en', 'Endocrine', 348, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.system_immune', 'health_intelligence.system_immune', 'health_intelligence',
        'id', 'Imun', 349, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.system_immune', 'health_intelligence.system_immune', 'health_intelligence',
        'en', 'Immune', 349, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.system_mental', 'health_intelligence.system_mental', 'health_intelligence',
        'id', 'Kesehatan mental', 350, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.system_mental', 'health_intelligence.system_mental', 'health_intelligence',
        'en', 'Mental health', 350, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.system_eyes_ears', 'health_intelligence.system_eyes_ears',
        'health_intelligence', 'id', 'Mata & telinga', 351, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.system_eyes_ears', 'health_intelligence.system_eyes_ears',
        'health_intelligence', 'en', 'Eyes & ears', 351, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_intelligence.system_reproductive', 'health_intelligence.system_reproductive',
        'health_intelligence', 'id', 'Reproduksi', 352, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_intelligence.system_reproductive', 'health_intelligence.system_reproductive',
        'health_intelligence', 'en', 'Reproductive', 352, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.vital_heart_rate', 'health_vitals.vital_heart_rate', 'health_vitals', 'id',
        'Denyut jantung', 353, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.vital_heart_rate', 'health_vitals.vital_heart_rate', 'health_vitals', 'en',
        'Heart rate', 353, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.vital_resting_heart_rate', 'health_vitals.vital_resting_heart_rate', 'health_vitals',
        'id', 'Denyut istirahat', 354, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.vital_resting_heart_rate', 'health_vitals.vital_resting_heart_rate', 'health_vitals',
        'en', 'Resting heart rate', 354, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.vital_pulse_rate', 'health_vitals.vital_pulse_rate', 'health_vitals', 'id',
        'Denyut nadi', 355, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.vital_pulse_rate', 'health_vitals.vital_pulse_rate', 'health_vitals', 'en',
        'Pulse rate', 355, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.vital_blood_pressure', 'health_vitals.vital_blood_pressure', 'health_vitals', 'id',
        'Tekanan darah', 356, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.vital_blood_pressure', 'health_vitals.vital_blood_pressure', 'health_vitals', 'en',
        'Blood pressure', 356, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.vital_oxygen_saturation', 'health_vitals.vital_oxygen_saturation', 'health_vitals',
        'id', 'Saturasi oksigen', 357, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.vital_oxygen_saturation', 'health_vitals.vital_oxygen_saturation', 'health_vitals',
        'en', 'Oxygen saturation', 357, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.vital_body_temperature', 'health_vitals.vital_body_temperature', 'health_vitals',
        'id', 'Suhu tubuh', 358, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.vital_body_temperature', 'health_vitals.vital_body_temperature', 'health_vitals',
        'en', 'Body temperature', 358, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.vital_fasting_glucose', 'health_vitals.vital_fasting_glucose', 'health_vitals', 'id',
        'Gula darah puasa', 359, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.vital_fasting_glucose', 'health_vitals.vital_fasting_glucose', 'health_vitals', 'en',
        'Fasting glucose', 359, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.vital_hba1c', 'health_vitals.vital_hba1c', 'health_vitals', 'id', 'HbA1c', 360,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.vital_hba1c', 'health_vitals.vital_hba1c', 'health_vitals', 'en', 'HbA1c', 360,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.vital_total_cholesterol', 'health_vitals.vital_total_cholesterol', 'health_vitals',
        'id', 'Kolesterol total', 361, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.vital_total_cholesterol', 'health_vitals.vital_total_cholesterol', 'health_vitals',
        'en', 'Total cholesterol', 361, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.vital_hemoglobin', 'health_vitals.vital_hemoglobin', 'health_vitals', 'id',
        'Hemoglobin', 362, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.vital_hemoglobin', 'health_vitals.vital_hemoglobin', 'health_vitals', 'en',
        'Hemoglobin', 362, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.band_low', 'health_vitals.band_low', 'health_vitals', 'id', 'Rendah', 363,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.band_low', 'health_vitals.band_low', 'health_vitals', 'en', 'Low', 363,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.band_normal', 'health_vitals.band_normal', 'health_vitals', 'id', 'Normal', 364,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.band_normal', 'health_vitals.band_normal', 'health_vitals', 'en', 'Normal', 364,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.band_elevated', 'health_vitals.band_elevated', 'health_vitals', 'id', 'Meningkat',
        365, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.band_elevated', 'health_vitals.band_elevated', 'health_vitals', 'en', 'Elevated',
        365, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.band_high', 'health_vitals.band_high', 'health_vitals', 'en', 'High', 366,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.band_critical', 'health_vitals.band_critical', 'health_vitals', 'id', 'Kritis', 367,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.band_critical', 'health_vitals.band_critical', 'health_vitals', 'en', 'Critical',
        367, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.band_borderline', 'health_vitals.band_borderline', 'health_vitals', 'id',
        'Batas bawah', 368, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.band_borderline', 'health_vitals.band_borderline', 'health_vitals', 'en',
        'Borderline', 368, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.band_fever', 'health_vitals.band_fever', 'health_vitals', 'id', 'Demam', 369,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.band_fever', 'health_vitals.band_fever', 'health_vitals', 'en', 'Fever', 369,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.band_high_fever', 'health_vitals.band_high_fever', 'health_vitals', 'id',
        'Demam tinggi', 370, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.band_high_fever', 'health_vitals.band_high_fever', 'health_vitals', 'en',
        'High fever', 370, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.band_prediabetes', 'health_vitals.band_prediabetes', 'health_vitals', 'id',
        'Prediabetes', 371, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.band_prediabetes', 'health_vitals.band_prediabetes', 'health_vitals', 'en',
        'Prediabetes', 371, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.band_very_high', 'health_vitals.band_very_high', 'health_vitals', 'id',
        'Sangat tinggi', 372, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.band_very_high', 'health_vitals.band_very_high', 'health_vitals', 'en', 'Very high',
        372, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.band_hypotension', 'health_vitals.band_hypotension', 'health_vitals', 'id',
        'Tekanan darah rendah', 373, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.band_hypotension', 'health_vitals.band_hypotension', 'health_vitals', 'en',
        'Low blood pressure', 373, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.band_stage1', 'health_vitals.band_stage1', 'health_vitals', 'id',
        'Hipertensi tahap 1', 374, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.band_stage1', 'health_vitals.band_stage1', 'health_vitals', 'en',
        'Hypertension stage 1', 374, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.band_stage2', 'health_vitals.band_stage2', 'health_vitals', 'id',
        'Hipertensi tahap 2', 375, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.band_stage2', 'health_vitals.band_stage2', 'health_vitals', 'en',
        'Hypertension stage 2', 375, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.band_crisis', 'health_vitals.band_crisis', 'health_vitals', 'id',
        'Krisis hipertensi', 376, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.band_crisis', 'health_vitals.band_crisis', 'health_vitals', 'en',
        'Hypertensive crisis', 376, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.bmi_underweight', 'health_vitals.bmi_underweight', 'health_vitals', 'id',
        'Berat badan kurang', 377, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.bmi_underweight', 'health_vitals.bmi_underweight', 'health_vitals', 'en',
        'Underweight', 377, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.bmi_ideal', 'health_vitals.bmi_ideal', 'health_vitals', 'id', 'Berat badan ideal',
        378, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.bmi_ideal', 'health_vitals.bmi_ideal', 'health_vitals', 'en', 'Healthy weight', 378,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.bmi_overweight', 'health_vitals.bmi_overweight', 'health_vitals', 'id',
        'Berat badan berlebih', 379, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.bmi_overweight', 'health_vitals.bmi_overweight', 'health_vitals', 'en', 'Overweight',
        379, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-health_vitals.bmi_obese', 'health_vitals.bmi_obese', 'health_vitals', 'id', 'Obesitas', 380,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-health_vitals.bmi_obese', 'health_vitals.bmi_obese', 'health_vitals', 'en', 'Obese', 380,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-safety.safety_emergency', 'safety.safety_emergency', 'safety', 'id',
        'Ada tanda bahaya. Segera cari bantuan darurat.', 381, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-safety.safety_emergency', 'safety.safety_emergency', 'safety', 'en',
        'A danger sign is present. Seek emergency help now.', 381, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-safety.safety_urgent_consult', 'safety.safety_urgent_consult', 'safety', 'id',
        'Disarankan segera konsultasi dengan tenaga kesehatan.', 382, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-safety.safety_urgent_consult', 'safety.safety_urgent_consult', 'safety', 'en',
        'Prompt consultation with a healthcare professional is advised.', 382, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-safety.safety_mental_health', 'safety.safety_mental_health', 'safety', 'id',
        'Pertimbangkan dukungan kesehatan mental profesional.', 383, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-safety.safety_mental_health', 'safety.safety_mental_health', 'safety', 'en',
        'Consider professional mental-health support.', 383, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-safety.limitation_not_diagnosis', 'safety.limitation_not_diagnosis', 'safety', 'id',
        'Hasil ini skrining, bukan diagnosis medis.', 384, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-safety.limitation_not_diagnosis', 'safety.limitation_not_diagnosis', 'safety', 'en',
        'This is screening, not a medical diagnosis.', 384, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-safety.limitation_organ_inferred', 'safety.limitation_organ_inferred', 'safety', 'id',
        'Sistem organ disimpulkan dari data yang Anda berikan, bukan pemeriksaan langsung.', 385, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-safety.limitation_organ_inferred', 'safety.limitation_organ_inferred', 'safety', 'en',
        'Organ systems are inferred from the data you provided, not directly examined.', 385, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-safety.limitation_user_data', 'safety.limitation_user_data', 'safety', 'id',
        'Kualitas hasil bergantung pada data yang dimasukkan.', 386, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-safety.limitation_user_data', 'safety.limitation_user_data', 'safety', 'en',
        'Result quality depends on the data entered.', 386, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-safety.limitation_ml_not_validated', 'safety.limitation_ml_not_validated', 'safety', 'id',
        'Model ML medis belum divalidasi secara independen.', 387, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-safety.limitation_ml_not_validated', 'safety.limitation_ml_not_validated', 'safety', 'en',
        'Medical ML models have not been independently validated.', 387, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-nutrition.title', 'nutrition.title', 'nutrition', 'id', 'Nutrisi & kalori', 388, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-nutrition.title', 'nutrition.title', 'nutrition', 'en', 'Nutrition & calories', 388, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-nutrition.log_meal', 'nutrition.log_meal', 'nutrition', 'id', 'Catat makanan', 389, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-nutrition.log_meal', 'nutrition.log_meal', 'nutrition', 'en', 'Log meal', 389, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-nutrition.meal_name', 'nutrition.meal_name', 'nutrition', 'id', 'Nama makanan', 390, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-nutrition.meal_name', 'nutrition.meal_name', 'nutrition', 'en', 'Food name', 390, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-nutrition.calories_kcal', 'nutrition.calories_kcal', 'nutrition', 'id', 'Kalori', 391,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-nutrition.calories_kcal', 'nutrition.calories_kcal', 'nutrition', 'en', 'Calories', 391,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-nutrition.meal_type', 'nutrition.meal_type', 'nutrition', 'id', 'Waktu makan', 392, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-nutrition.meal_type', 'nutrition.meal_type', 'nutrition', 'en', 'Meal type', 392, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-nutrition.breakfast', 'nutrition.breakfast', 'nutrition', 'id', 'Sarapan', 393, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-nutrition.breakfast', 'nutrition.breakfast', 'nutrition', 'en', 'Breakfast', 393, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-nutrition.lunch', 'nutrition.lunch', 'nutrition', 'id', 'Makan siang', 394, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-nutrition.lunch', 'nutrition.lunch', 'nutrition', 'en', 'Lunch', 394, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-nutrition.dinner', 'nutrition.dinner', 'nutrition', 'id', 'Makan malam', 395, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-nutrition.dinner', 'nutrition.dinner', 'nutrition', 'en', 'Dinner', 395, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-nutrition.snack', 'nutrition.snack', 'nutrition', 'id', 'Camilan', 396, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-nutrition.snack', 'nutrition.snack', 'nutrition', 'en', 'Snack', 396, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-nutrition.protein_grams', 'nutrition.protein_grams', 'nutrition', 'id', 'Protein (g)', 397,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-nutrition.protein_grams', 'nutrition.protein_grams', 'nutrition', 'en', 'Protein (g)', 397,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-nutrition.carbs_grams', 'nutrition.carbs_grams', 'nutrition', 'id', 'Karbo (g)', 398,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-nutrition.carbs_grams', 'nutrition.carbs_grams', 'nutrition', 'en', 'Carbs (g)', 398,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-nutrition.fat_grams', 'nutrition.fat_grams', 'nutrition', 'id', 'Lemak (g)', 399, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-nutrition.fat_grams', 'nutrition.fat_grams', 'nutrition', 'en', 'Fat (g)', 399, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-nutrition.today_totals', 'nutrition.today_totals', 'nutrition', 'id', 'Total hari ini', 400,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-nutrition.today_totals', 'nutrition.today_totals', 'nutrition', 'en', 'Today’s totals', 400,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-nutrition.no_meals_yet', 'nutrition.no_meals_yet', 'nutrition', 'id', 'Belum ada makanan', 401,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-nutrition.no_meals_yet', 'nutrition.no_meals_yet', 'nutrition', 'en', 'No meals yet', 401,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-nutrition.no_meals_message', 'nutrition.no_meals_message', 'nutrition', 'id',
        'Catat makanan pertama untuk melihat total kalori dan makro hari ini.', 402, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-nutrition.no_meals_message', 'nutrition.no_meals_message', 'nutrition', 'en',
        'Log your first meal to see today’s calories and macros.', 402, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-nutrition.meal_saved', 'nutrition.meal_saved', 'nutrition', 'id', 'Makanan dicatat.', 403,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-nutrition.meal_saved', 'nutrition.meal_saved', 'nutrition', 'en', 'Meal logged.', 403,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-nutrition.name_required', 'nutrition.name_required', 'nutrition', 'id', 'Nama wajib diisi', 404,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-nutrition.name_required', 'nutrition.name_required', 'nutrition', 'en', 'Name is required', 404,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-nutrition.activity_calories_unit', 'nutrition.activity_calories_unit', 'nutrition', 'id', 'Kalori',
        405, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-nutrition.activity_calories_unit', 'nutrition.activity_calories_unit', 'nutrition', 'en',
        'Calories', 405, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-nutrition.kcal_unit', 'nutrition.kcal_unit', 'nutrition', 'id', 'kalori', 406, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-nutrition.kcal_unit', 'nutrition.kcal_unit', 'nutrition', 'en', 'calories', 406, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-body_metrics.no_body_metrics', 'body_metrics.no_body_metrics', 'body_metrics', 'id',
        'Belum ada data tubuh', 407, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-body_metrics.no_body_metrics', 'body_metrics.no_body_metrics', 'body_metrics', 'en',
        'No body data yet', 407, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-body_metrics.no_body_metrics_message', 'body_metrics.no_body_metrics_message', 'body_metrics',
        'id', 'Catat berat, lemak tubuh, massa otot, atau lingkar pinggang.', 408, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-body_metrics.no_body_metrics_message', 'body_metrics.no_body_metrics_message', 'body_metrics',
        'en', 'Log weight, body fat, muscle mass, or waist.', 408, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-body_metrics.log_body_metric', 'body_metrics.log_body_metric', 'body_metrics', 'id',
        'Catat data tubuh', 409, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-body_metrics.log_body_metric', 'body_metrics.log_body_metric', 'body_metrics', 'en',
        'Log body metric', 409, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-body_metrics.weight_kg', 'body_metrics.weight_kg', 'body_metrics', 'id', 'Berat (kg)', 410,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-body_metrics.weight_kg', 'body_metrics.weight_kg', 'body_metrics', 'en', 'Weight (kg)', 410,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-body_metrics.body_fat_percent', 'body_metrics.body_fat_percent', 'body_metrics', 'id',
        'Lemak tubuh (%)', 411, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-body_metrics.body_fat_percent', 'body_metrics.body_fat_percent', 'body_metrics', 'en',
        'Body fat (%)', 411, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-body_metrics.muscle_mass_kg', 'body_metrics.muscle_mass_kg', 'body_metrics', 'id',
        'Massa otot (kg)', 412, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-body_metrics.muscle_mass_kg', 'body_metrics.muscle_mass_kg', 'body_metrics', 'en',
        'Muscle mass (kg)', 412, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-body_metrics.waist_cm', 'body_metrics.waist_cm', 'body_metrics', 'id', 'Lingkar pinggang (cm)',
        413, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-body_metrics.waist_cm', 'body_metrics.waist_cm', 'body_metrics', 'en', 'Waist (cm)', 413,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity_sync.connected', 'activity_sync.connected', 'activity_sync', 'id',
        'Sinkronisasi aktivitas terhubung', 414, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity_sync.connected', 'activity_sync.connected', 'activity_sync', 'en',
        'Activity sync connected', 414, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity_sync.not_connected', 'activity_sync.not_connected', 'activity_sync', 'id',
        'Sinkronisasi aktivitas belum terhubung', 415, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity_sync.not_connected', 'activity_sync.not_connected', 'activity_sync', 'en',
        'Activity sync not connected', 415, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity_sync.configured_message', 'activity_sync.configured_message', 'activity_sync', 'id',
        'Sinkronkan aktivitas dari layanan pelacakanmu.', 416, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity_sync.configured_message', 'activity_sync.configured_message', 'activity_sync', 'en',
        'Sync activities from your tracking service.', 416, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity_sync.not_configured_message', 'activity_sync.not_configured_message', 'activity_sync',
        'id', 'Server belum dikonfigurasi untuk sinkronisasi aktivitas.', 417, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity_sync.not_configured_message', 'activity_sync.not_configured_message', 'activity_sync',
        'en', 'The server is not configured for activity sync.', 417, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity_sync.connect', 'activity_sync.connect', 'activity_sync', 'id', 'Hubungkan', 418,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity_sync.connect', 'activity_sync.connect', 'activity_sync', 'en', 'Connect', 418,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity_sync.sync_activities', 'activity_sync.sync_activities', 'activity_sync', 'id',
        'Sinkronkan aktivitas', 419, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity_sync.sync_activities', 'activity_sync.sync_activities', 'activity_sync', 'en',
        'Sync activities', 419, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity_sync.disconnect', 'activity_sync.disconnect', 'activity_sync', 'id', 'Putuskan koneksi',
        420, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity_sync.disconnect', 'activity_sync.disconnect', 'activity_sync', 'en', 'Disconnect', 420,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity_sync.last_synced', 'activity_sync.last_synced', 'activity_sync', 'id', 'Sinkron terakhir',
        421, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity_sync.last_synced', 'activity_sync.last_synced', 'activity_sync', 'en', 'Last synced', 421,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity_sync.connect_instructions', 'activity_sync.connect_instructions', 'activity_sync', 'id',
        'Buka URL berikut di browser, izinkan akses, lalu tempel kode otorisasi yang diterima.', 422, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity_sync.connect_instructions', 'activity_sync.connect_instructions', 'activity_sync', 'en',
        'Open this URL in a browser, allow access, then paste the authorization code you receive.', 422, 'app-text-v1',
        true, '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity_sync.authorization_code', 'activity_sync.authorization_code', 'activity_sync', 'id',
        'Kode otorisasi', 423, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity_sync.authorization_code', 'activity_sync.authorization_code', 'activity_sync', 'en',
        'Authorization code', 423, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-goals.title', 'goals.title', 'goals', 'id', 'Target & tujuan', 424, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-goals.title', 'goals.title', 'goals', 'en', 'Goals & targets', 424, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-goals.subtitle', 'goals.subtitle', 'goals', 'id', 'Atur target harian dan mingguanmu.', 425,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-goals.subtitle', 'goals.subtitle', 'goals', 'en', 'Set your daily and weekly targets.', 425,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-goals.daily_calorie_target', 'goals.daily_calorie_target', 'goals', 'id', 'Target kalori harian',
        426, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-goals.daily_calorie_target', 'goals.daily_calorie_target', 'goals', 'en', 'Daily calorie target',
        426, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-goals.daily_active_minutes', 'goals.daily_active_minutes', 'goals', 'id', 'Menit aktif harian',
        427, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-goals.daily_active_minutes', 'goals.daily_active_minutes', 'goals', 'en', 'Daily active minutes',
        427, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-goals.daily_step_target', 'goals.daily_step_target', 'goals', 'id', 'Target langkah harian', 428,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-goals.daily_step_target', 'goals.daily_step_target', 'goals', 'en', 'Daily step target', 428,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-goals.weekly_workout_target', 'goals.weekly_workout_target', 'goals', 'id',
        'Target latihan fisik mingguan', 429, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-goals.weekly_workout_target', 'goals.weekly_workout_target', 'goals', 'en',
        'Weekly workout target', 429, 'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-goals.target_weight_label', 'goals.target_weight_label', 'goals', 'id', 'Berat target (kg)', 430,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-goals.target_weight_label', 'goals.target_weight_label', 'goals', 'en', 'Target weight (kg)', 430,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-goals.save_goals', 'goals.save_goals', 'goals', 'id', 'Simpan target', 431, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-goals.save_goals', 'goals.save_goals', 'goals', 'en', 'Save goals', 431, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-goals.saved', 'goals.saved', 'goals', 'id', 'Target berhasil disimpan.', 432, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-goals.saved', 'goals.saved', 'goals', 'en', 'Goals saved.', 432, 'app-text-v1', true,
        '2026-12-14 01:45:35.384411+07', '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-goals.save_failed', 'goals.save_failed', 'goals', 'id', 'Gagal menyimpan target.', 433,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-goals.save_failed', 'goals.save_failed', 'goals', 'en', 'Could not save goals.', 433,
        'app-text-v1', true, '2026-12-14 01:45:35.384411+07',
        '2026-12-14 01:45:35.384411+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-home.workouts_title', 'home.workouts_title', 'home', 'id', 'Latihan Fisik', 200, 'app-text-v1', true,
        '2026-12-20 09:00:00+07', '2026-12-20 09:00:00+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-home.workouts_title', 'home.workouts_title', 'home', 'en', 'Workouts', 200, 'app-text-v1', true,
        '2026-12-20 09:00:00+07', '2026-12-20 09:00:00+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-home.search_hint', 'home.search_hint', 'home', 'id', 'Cari fitur atau insight…', 201, 'app-text-v1', true,
        '2026-12-20 09:00:00+07', '2026-12-20 09:00:00+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-home.search_hint', 'home.search_hint', 'home', 'en', 'Search features or insights…', 201, 'app-text-v1', true,
        '2026-12-20 09:00:00+07', '2026-12-20 09:00:00+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-home.search_features', 'home.search_features', 'home', 'id', 'Fitur', 202, 'app-text-v1', true,
        '2026-12-20 09:00:00+07', '2026-12-20 09:00:00+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-home.search_features', 'home.search_features', 'home', 'en', 'Features', 202, 'app-text-v1', true,
        '2026-12-20 09:00:00+07', '2026-12-20 09:00:00+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-home.search_no_results', 'home.search_no_results', 'home', 'id', 'Tidak ada hasil untuk "{query}".', 203, 'app-text-v1', true,
        '2026-12-20 09:00:00+07', '2026-12-20 09:00:00+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-home.search_no_results', 'home.search_no_results', 'home', 'en', 'No results for "{query}".', 203, 'app-text-v1', true,
        '2026-12-20 09:00:00+07', '2026-12-20 09:00:00+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.outdoor_walking', 'activity.outdoor_walking', 'activity', 'id', 'Jalan luar ruang', 204, 'app-text-v1', true,
        '2026-12-20 09:00:00+07', '2026-12-20 09:00:00+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.outdoor_walking', 'activity.outdoor_walking', 'activity', 'en', 'Outdoor walk', 204, 'app-text-v1', true,
        '2026-12-20 09:00:00+07', '2026-12-20 09:00:00+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-id-activity.outdoor_running', 'activity.outdoor_running', 'activity', 'id', 'Lari luar ruang', 205, 'app-text-v1', true,
        '2026-12-20 09:00:00+07', '2026-12-20 09:00:00+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;
INSERT INTO public.app_text (id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at)
VALUES ('app-text-en-activity.outdoor_running', 'activity.outdoor_running', 'activity', 'en', 'Outdoor run', 205, 'app-text-v1', true,
        '2026-12-20 09:00:00+07', '2026-12-20 09:00:00+07') ON CONFLICT (text_key, locale) DO
UPDATE
    SET page = EXCLUDED.page, value = EXCLUDED.value, sort_order = EXCLUDED.sort_order, version = EXCLUDED.version, is_active = EXCLUDED.is_active, updated_at = EXCLUDED.updated_at;


--
-- PostgreSQL database dump complete
--
