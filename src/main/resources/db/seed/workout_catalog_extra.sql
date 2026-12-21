--
-- Extra workout catalog: Gym, Fitness, and Home Workout plans with exercises.
-- Every statement is an upsert, so this file is safe to replay on each seed.
--

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en)
VALUES ('plan-gym-upper-body', 'Gym - Tubuh Atas', 'Latihan beban untuk dada, punggung, bahu, dan lengan.', 45, 'intermediate', false, NOW(), 'Gym - Upper Body', 'Weight training for chest, back, shoulders, and arms.')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en)
VALUES ('plan-gym-lower-body', 'Gym - Tubuh Bawah', 'Latihan beban untuk paha, bokong, dan betis.', 40, 'intermediate', false, NOW(), 'Gym - Lower Body', 'Weight training for thighs, glutes, and calves.')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en)
VALUES ('plan-fitness-hiit', 'Fitness - HIIT', 'Interval intensitas tinggi dengan waktu kerja dan istirahat.', 20, 'intermediate', false, NOW(), 'Fitness - HIIT', 'High-intensity intervals with work and rest periods.')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en)
VALUES ('plan-home-workout', 'Latihan Rumahan', 'Latihan tanpa alat untuk kekuatan dan mobilitas.', 20, 'beginner', false, NOW(), 'Home Workout', 'Equipment-free training for strength and mobility.')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-gym-bench-press', 'plan-gym-upper-body', 'Bench Press', '3 set 10 repetisi, turunkan beban terkontrol.', 3, 10, NULL, 90, 1, 'Bench Press', '3 sets of 10 reps, lower the weight with control.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions,
    sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions,
    duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds,
    sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en,
    instructions_en = EXCLUDED.instructions_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-gym-barbell-row', 'plan-gym-upper-body', 'Barbell Row', 'Tarik beban ke arah perut dengan punggung netral.', 3, 10, NULL, 90, 2, 'Barbell Row', 'Pull the weight toward your abdomen with a neutral back.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions,
    sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions,
    duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds,
    sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en,
    instructions_en = EXCLUDED.instructions_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-gym-shoulder-press', 'plan-gym-upper-body', 'Shoulder Press', 'Dorong beban ke atas tanpa mengayun.', 3, 12, NULL, 75, 3, 'Shoulder Press', 'Press overhead without swinging.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions,
    sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions,
    duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds,
    sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en,
    instructions_en = EXCLUDED.instructions_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-gym-bicep-curl', 'plan-gym-upper-body', 'Bicep Curl', 'Jaga siku diam, angkat perlahan.', 3, 12, NULL, 60, 4, 'Bicep Curl', 'Keep elbows still and lift slowly.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions,
    sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions,
    duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds,
    sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en,
    instructions_en = EXCLUDED.instructions_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-gym-triceps-dip', 'plan-gym-upper-body', 'Triceps Dip', 'Turunkan badan dengan siku mengarah ke belakang.', 3, 10, NULL, 60, 5, 'Triceps Dip', 'Lower your body with elbows pointing back.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions,
    sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions,
    duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds,
    sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en,
    instructions_en = EXCLUDED.instructions_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-gym-back-squat', 'plan-gym-lower-body', 'Back Squat', 'Dada tegak, lutut searah kaki.', 4, 8, NULL, 120, 1, 'Back Squat', 'Chest up, knees tracking over the toes.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions,
    sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions,
    duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds,
    sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en,
    instructions_en = EXCLUDED.instructions_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-gym-deadlift', 'plan-gym-lower-body', 'Deadlift', 'Punggung netral, dorong lewat kaki.', 4, 6, NULL, 120, 2, 'Deadlift', 'Neutral back, drive through your legs.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions,
    sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions,
    duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds,
    sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en,
    instructions_en = EXCLUDED.instructions_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-gym-leg-press', 'plan-gym-lower-body', 'Leg Press', 'Turunkan terkontrol, jangan kunci lutut.', 3, 12, NULL, 90, 3, 'Leg Press', 'Lower with control; do not lock the knees.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions,
    sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions,
    duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds,
    sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en,
    instructions_en = EXCLUDED.instructions_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-gym-lunge', 'plan-gym-lower-body', 'Lunge', 'Langkah ke depan, lutut belakang mendekati lantai.', 3, 10, NULL, 60, 4, 'Lunge', 'Step forward and lower the back knee.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions,
    sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions,
    duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds,
    sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en,
    instructions_en = EXCLUDED.instructions_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-gym-calf-raise', 'plan-gym-lower-body', 'Calf Raise', 'Angkat tumit tinggi lalu turun perlahan.', 3, 15, NULL, 45, 5, 'Calf Raise', 'Raise the heels high, then lower slowly.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions,
    sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions,
    duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds,
    sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en,
    instructions_en = EXCLUDED.instructions_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-hiit-burpee', 'plan-fitness-hiit', 'Burpee', 'Lakukan cepat dengan formasi aman.', 3, 1, 40, 30, 1, 'Burpee', 'Move fast with safe form.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions,
    sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions,
    duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds,
    sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en,
    instructions_en = EXCLUDED.instructions_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-hiit-mountain-climber', 'plan-fitness-hiit', 'Mountain Climber', 'Lutut bergantian cepat, punggung rata.', 3, 1, 40, 30, 2, 'Mountain Climber', 'Alternate knees quickly, keep your back flat.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions,
    sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions,
    duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds,
    sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en,
    instructions_en = EXCLUDED.instructions_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-hiit-high-knees', 'plan-fitness-hiit', 'High Knees', 'Angkat lutut setinggi pinggul.', 3, 1, 40, 30, 3, 'High Knees', 'Raise the knees to hip height.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions,
    sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions,
    duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds,
    sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en,
    instructions_en = EXCLUDED.instructions_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-hiit-squat-jump', 'plan-fitness-hiit', 'Squat Jump', 'Mendarat lembut dengan lutut menekuk.', 3, 12, NULL, 45, 4, 'Squat Jump', 'Land softly with bent knees.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions,
    sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions,
    duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds,
    sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en,
    instructions_en = EXCLUDED.instructions_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-home-lunge', 'plan-home-workout', 'Lunge Rumahan', 'Langkah bergantian tanpa beban.', 3, 12, NULL, 45, 1, 'Home Lunge', 'Alternate steps without weight.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions,
    sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions,
    duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds,
    sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en,
    instructions_en = EXCLUDED.instructions_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-home-glute-bridge', 'plan-home-workout', 'Jembatan Pinggul', 'Angkat pinggul dan tahan sebentar.', 3, 15, NULL, 45, 2, 'Glute Bridge', 'Lift the hips and squeeze briefly.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions,
    sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions,
    duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds,
    sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en,
    instructions_en = EXCLUDED.instructions_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-home-superman', 'plan-home-workout', 'Superman', 'Angkat tangan dan kaki dari lantai.', 3, 12, NULL, 40, 3, 'Superman', 'Lift arms and legs off the floor.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions,
    sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions,
    duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds,
    sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en,
    instructions_en = EXCLUDED.instructions_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en)
VALUES ('ex-home-plank', 'plan-home-workout', 'Plank', 'Tahan posisi dengan perut aktif.', 3, 1, 30, 40, 4, 'Plank', 'Hold with an active core.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name, instructions = EXCLUDED.instructions,
    sets = EXCLUDED.sets, repetitions = EXCLUDED.repetitions,
    duration_seconds = EXCLUDED.duration_seconds, rest_seconds = EXCLUDED.rest_seconds,
    sort_order = EXCLUDED.sort_order, name_en = EXCLUDED.name_en,
    instructions_en = EXCLUDED.instructions_en;
