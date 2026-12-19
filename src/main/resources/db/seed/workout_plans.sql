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
-- Data for Name: workout_plans; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en,
                                  description_en)
VALUES ('plan-beginner-full-body', 'Latihan Seluruh Tubuh Pemula', 'Latihan seluruh tubuh untuk pemula.', 25,
        'beginner', true, '2026-12-14 01:45:35.384411+07', 'Full Body Beginner',
        'Full-body training for beginners.') ON CONFLICT (id) DO
UPDATE
    SET title = EXCLUDED.title, description = EXCLUDED.description, duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level, is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en, description_en = EXCLUDED.description_en;
INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en,
                                  description_en)
VALUES ('plan-cardio-light', 'Kardio Ringan', 'Kardio ringan untuk kebugaran harian.', 20, 'beginner', false,
        '2026-12-14 01:45:35.384411+07', 'Light Cardio', 'Light cardio for everyday fitness.') ON CONFLICT (id) DO
UPDATE
    SET title = EXCLUDED.title, description = EXCLUDED.description, duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level, is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en, description_en = EXCLUDED.description_en;
INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en,
                                  description_en)
VALUES ('plan-core-strength', 'Kekuatan Inti Tubuh', 'Penguatan inti tubuh dengan gerakan sederhana.', 18,
        'intermediate', false, '2026-12-14 01:45:35.384411+07', 'Core Strength',
        'Core strengthening with simple movements.') ON CONFLICT (id) DO
UPDATE
    SET title = EXCLUDED.title, description = EXCLUDED.description, duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level, is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en, description_en = EXCLUDED.description_en;


--
-- PostgreSQL database dump complete
--
