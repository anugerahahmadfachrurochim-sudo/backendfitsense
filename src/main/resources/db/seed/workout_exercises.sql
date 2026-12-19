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
-- Data for Name: workout_exercises; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds,
                                      rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-beginner-squat', 'plan-beginner-full-body', 'Squat Berat Badan', '3 set squat dengan postur tegak.', 3, 12,
        NULL, 60, 1, 'Bodyweight Squat', '3 sets of squats with an upright posture.') ON CONFLICT (id) DO
UPDATE
    SET plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions, sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en;
INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds,
                                      rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-beginner-pushup', 'plan-beginner-full-body', 'Push Up', '3 set push up, lutut boleh menyentuh lantai.', 3,
        10, NULL, 60, 2, 'Push Up', '3 sets of push-ups; knees may touch the floor.') ON CONFLICT (id) DO
UPDATE
    SET plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions, sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en;
INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds,
                                      rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-beginner-plank', 'plan-beginner-full-body', 'Plank', 'Tahan posisi plank.', 3, 1, 30, 45, 3, 'Plank',
        'Hold the plank position.') ON CONFLICT (id) DO
UPDATE
    SET plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions, sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en;
INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds,
                                      rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-cardio-jog', 'plan-cardio-light', 'Jogging di Tempat', 'Jogging ringan dengan ritme stabil.', 1, 1, 600, 60,
        1, 'Jogging in Place', 'Light jogging at a steady rhythm.') ON CONFLICT (id) DO
UPDATE
    SET plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions, sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en;
INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds,
                                      rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-cardio-jack', 'plan-cardio-light', 'Jumping Jack', 'Lakukan jumping jack dengan ritme nyaman.', 3, 20, NULL,
        45, 2, 'Jumping Jack', 'Do jumping jacks at a comfortable rhythm.') ON CONFLICT (id) DO
UPDATE
    SET plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions, sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en;
INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds,
                                      rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-core-crunch', 'plan-core-strength', 'Crunch', 'Angkat bahu perlahan, punggung bawah tetap menempel.', 3, 15,
        NULL, 45, 1, 'Crunch', 'Lift your shoulders slowly, keeping your lower back on the floor.') ON CONFLICT (id) DO
UPDATE
    SET plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions, sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en;
INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds,
                                      rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-core-bridge', 'plan-core-strength', 'Jembatan Pinggul', 'Angkat pinggul, tahan sebentar di atas.', 3, 12,
        NULL, 45, 2, 'Glute Bridge', 'Lift your hips and hold briefly at the top.') ON CONFLICT (id) DO
UPDATE
    SET plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions, sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en;
INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds,
                                      rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-core-bird-dog', 'plan-core-strength', 'Bird Dog',
        'Rentangkan tangan dan kaki berlawanan secara bergantian.', 3, 10, NULL, 40, 3, 'Bird Dog',
        'Extend opposite arm and leg alternately.') ON CONFLICT (id) DO
UPDATE
    SET plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions, sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en;


--
-- PostgreSQL database dump complete
--
