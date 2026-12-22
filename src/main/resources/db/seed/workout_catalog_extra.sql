--
-- Rich workout catalog generated from one bilingual exercise library.
-- Upserts only: safe to replay on every seed run.
--

UPDATE workout_plans SET category = 'workout', focus = 'Seluruh tubuh pemula', focus_en = 'Beginner full body' WHERE id = 'plan-beginner-full-body';
UPDATE workout_plans SET category = 'cardio', focus = 'Kardiovaskular ringan', focus_en = 'Light cardiovascular' WHERE id = 'plan-cardio-light';
UPDATE workout_plans SET category = 'core', focus = 'Kekuatan inti tubuh', focus_en = 'Core strength' WHERE id = 'plan-core-strength';
UPDATE workout_plans SET category = 'gym', focus = 'Dada, punggung, bahu, lengan', focus_en = 'Chest, back, shoulders, arms' WHERE id = 'plan-gym-upper-body';
UPDATE workout_plans SET category = 'gym', focus = 'Paha, bokong, betis', focus_en = 'Thighs, glutes, calves' WHERE id = 'plan-gym-lower-body';
UPDATE workout_plans SET category = 'fitness', focus = 'Kekuatan dan kardio', focus_en = 'Strength and cardio' WHERE id = 'plan-fitness-hiit';
UPDATE workout_plans SET category = 'workout', focus = 'Kekuatan tanpa alat', focus_en = 'Equipment-free strength' WHERE id = 'plan-home-workout';

UPDATE workout_exercises AS e SET
    category = v.category,
    primary_muscles = v.muscles,
    primary_muscles_en = v.muscles_en,
    equipment = v.equipment,
    equipment_en = v.equipment_en,
    difficulty = v.difficulty,
    tips = v.tips,
    tips_en = v.tips_en,
    met_value = v.met,
    steps = v.steps,
    steps_en = v.steps_en
FROM (VALUES
    ('ex-beginner-squat', 'strength', 'Paha depan, bokong', 'Quads, glutes', 'Berat badan', 'Bodyweight', 'beginner', 'Lutut mengikuti arah ujung kaki.', 'Knees follow the toes.', 5.0, '1. Berdiri selebar bahu, duduk ke bawah lalu berdiri dengan dada tegak.
2. Lutut mengikuti arah ujung kaki.', '1. Stand shoulder-width, sit down and stand up with your chest up.
2. Knees follow the toes.'),
    ('ex-beginner-pushup', 'strength', 'Dada, trisep', 'Chest, triceps', 'Berat badan', 'Bodyweight', 'beginner', 'Lutut boleh menyentuh lantai bila belum kuat.', 'Knees may touch the floor if needed.', 8.0, '1. Tangan selebar bahu, tubuh lurus, turunkan dada lalu dorong kembali.
2. Lutut boleh menyentuh lantai bila belum kuat.', '1. Hands shoulder-width, body straight, lower the chest then press back up.
2. Knees may touch the floor if needed.'),
    ('ex-beginner-plank', 'core', 'Inti tubuh', 'Core', 'Berat badan', 'Bodyweight', 'beginner', 'Kencangkan perut dan jangan menurunkan pinggul.', 'Brace the abs and do not let the hips sag.', 3.8, '1. Topang siku dan ujung kaki, tubuh lurus, tahan posisi.
2. Kencangkan perut dan jangan menurunkan pinggul.', '1. Support on the elbows and toes, body straight, and hold.
2. Brace the abs and do not let the hips sag.'),
    ('ex-cardio-jog', 'cardio', 'Kardiovaskular', 'Cardiovascular', 'Berat badan', 'Bodyweight', 'beginner', 'Lengan ikut bergerak santai.', 'Let the arms swing naturally.', 6.0, '1. Jogging ringan di tempat dengan ritme stabil dan napas teratur.
2. Lengan ikut bergerak santai.', '1. Jog lightly in place with a steady rhythm and steady breathing.
2. Let the arms swing naturally.'),
    ('ex-cardio-jack', 'cardio', 'Kardiovaskular', 'Cardiovascular', 'Berat badan', 'Bodyweight', 'beginner', 'Gerakan ringan dan mendarat di ujung kaki.', 'Stay light and land on the balls of your feet.', 8.0, '1. Lompat sambil membuka kaki dan mengangkat tangan, lalu kembali.
2. Gerakan ringan dan mendarat di ujung kaki.', '1. Jump the feet out while raising the arms, then return.
2. Stay light and land on the balls of your feet.'),
    ('ex-core-crunch', 'core', 'Perut', 'Abs', 'Berat badan', 'Bodyweight', 'beginner', 'Jangan menarik leher dengan tangan.', 'Do not pull your neck with your hands.', 4.0, '1. Berbaring, angkat bahu perlahan, punggung bawah tetap menempel.
2. Jangan menarik leher dengan tangan.', '1. Lie down, lift the shoulders slowly, keep the lower back down.
2. Do not pull your neck with your hands.'),
    ('ex-core-bridge', 'strength', 'Bokong', 'Glutes', 'Berat badan', 'Bodyweight', 'beginner', 'Dorong lewat tumit dan jangan melengkungkan punggung.', 'Drive through the heels and avoid arching the back.', 4.0, '1. Berbaring, tekuk lutut, angkat pinggul dan tahan sebentar di atas.
2. Dorong lewat tumit dan jangan melengkungkan punggung.', '1. Lie down, bend the knees, lift the hips and hold briefly at the top.
2. Drive through the heels and avoid arching the back.'),
    ('ex-core-bird-dog', 'core', 'Inti tubuh', 'Core', 'Berat badan', 'Bodyweight', 'beginner', 'Gerakkan lambat dan jaga pinggul tetap rata.', 'Move slowly and keep the hips level.', 3.5, '1. Rentangkan tangan dan kaki berlawanan secara bergantian dengan punggung stabil.
2. Gerakkan lambat dan jaga pinggul tetap rata.', '1. Extend the opposite arm and leg alternately with a stable back.
2. Move slowly and keep the hips level.'),
    ('ex-gym-bench-press', 'strength', 'Dada', 'Chest', 'Barbel', 'Barbell', 'intermediate', 'Jaga siku sekitar 45 derajat dan jangan angkat pinggul dari bench.', 'Keep elbows around 45 degrees and do not lift your hips off the bench.', 6.0, '1. Berbaring di bench, pegang barbel selebar bahu, turunkan ke dada lalu dorong ke atas.
2. Jaga siku sekitar 45 derajat dan jangan angkat pinggul dari bench.', '1. Lie on the bench, grip the bar shoulder-width, lower it to your chest, then press up.
2. Keep elbows around 45 degrees and do not lift your hips off the bench.'),
    ('ex-gym-barbell-row', 'strength', 'Punggung', 'Back', 'Barbel', 'Barbell', 'intermediate', 'Jangan mengayun badan; gerakan berasal dari punggung.', 'Do not swing the torso; drive the movement with your back.', 5.5, '1. Bungkukkan badan dengan punggung netral, tarik barbel ke arah perut, lalu turunkan.
2. Jangan mengayun badan; gerakan berasal dari punggung.', '1. Hinge with a neutral back, pull the bar to your abdomen, then lower it.
2. Do not swing the torso; drive the movement with your back.'),
    ('ex-gym-shoulder-press', 'strength', 'Bahu', 'Shoulders', 'Dumbbell', 'Dumbbell', 'intermediate', 'Rentangkan dada dan hindari mengayun punggung.', 'Open the chest and avoid arching your back.', 5.0, '1. Duduk tegak, dorong beban ke atas sampai lengan hampir lurus, turunkan perlahan.
2. Rentangkan dada dan hindari mengayun punggung.', '1. Sit tall, press the weight overhead until the arms are nearly straight, then lower slowly.
2. Open the chest and avoid arching your back.'),
    ('ex-gym-bicep-curl', 'strength', 'Bisep', 'Biceps', 'Dumbbell', 'Dumbbell', 'beginner', 'Siku tetap di samping dan gerakan lambat.', 'Keep elbows at your sides and move slowly.', 4.0, '1. Pegang dumbbell, tekuk siku mengangkat beban, lalu turunkan tanpa mengayun.
2. Siku tetap di samping dan gerakan lambat.', '1. Hold dumbbells, curl at the elbow, then lower without swinging.
2. Keep elbows at your sides and move slowly.'),
    ('ex-gym-triceps-dip', 'strength', 'Trisep', 'Triceps', 'Berat badan', 'Bodyweight', 'intermediate', 'Jangan turun terlalu dalam bila bahu terasa nyeri.', 'Do not go too deep if the shoulders hurt.', 5.0, '1. Pegang bangku, turunkan badan dengan siku ke belakang, lalu dorong naik.
2. Jangan turun terlalu dalam bila bahu terasa nyeri.', '1. Grip a bench, lower your body with elbows pointing back, then press up.
2. Do not go too deep if the shoulders hurt.'),
    ('ex-gym-back-squat', 'strength', 'Paha depan, bokong', 'Quads, glutes', 'Barbel', 'Barbell', 'intermediate', 'Dada tegak dan lutut searah ujung kaki.', 'Keep the chest up and knees tracking over the toes.', 6.5, '1. Pegang barbel di punggung atas, turunkan pinggul sampai paha sejajar, lalu berdiri.
2. Dada tegak dan lutut searah ujung kaki.', '1. Rest the bar on your upper back, lower the hips until thighs are parallel, then stand.
2. Keep the chest up and knees tracking over the toes.'),
    ('ex-gym-deadlift', 'strength', 'Hamstring, bokong', 'Hamstrings, glutes', 'Dumbbell', 'Dumbbell', 'beginner', 'Berat lewat tumit dan punggung tetap lurus.', 'Drive through the heels and keep the back straight.', 5.5, '1. Pegang dumbbell di depan paha, dorong pinggul ke belakang, lalu berdiri tegak.
2. Berat lewat tumit dan punggung tetap lurus.', '1. Hold dumbbells in front of the thighs, hinge the hips back, then stand tall.
2. Drive through the heels and keep the back straight.'),
    ('ex-gym-leg-press', 'strength', 'Paha depan', 'Quads', 'Mesin', 'Machine', 'beginner', 'Jangan sampai punggung bawah terangkat dari pad.', 'Keep your lower back on the pad.', 5.5, '1. Dorong platform dengan kaki selebar bahu, turunkan terkontrol tanpa mengunci lutut.
2. Jangan sampai punggung bawah terangkat dari pad.', '1. Press the platform with shoulder-width feet, lower with control without locking knees.
2. Keep your lower back on the pad.'),
    ('ex-gym-lunge', 'strength', 'Paha depan, bokong', 'Quads, glutes', 'Berat badan', 'Bodyweight', 'beginner', 'Jaga badan tegak dan lutut depan tetap stabil.', 'Stay upright and keep the front knee stable.', 5.0, '1. Melangkah ke depan, turunkan lutut belakang mendekati lantai, lalu bergantian.
2. Jaga badan tegak dan lutut depan tetap stabil.', '1. Step forward, lower the back knee toward the floor, then alternate.
2. Stay upright and keep the front knee stable.'),
    ('ex-gym-calf-raise', 'strength', 'Betis', 'Calves', 'Berat badan', 'Bodyweight', 'beginner', 'Gerakan penuh dari bawah sampai atas.', 'Use the full range from bottom to top.', 4.0, '1. Angkat tumit setinggi mungkin, tahan sebentar, lalu turunkan perlahan.
2. Gerakan penuh dari bawah sampai atas.', '1. Raise the heels as high as possible, hold briefly, then lower slowly.
2. Use the full range from bottom to top.'),
    ('ex-hiit-burpee', 'hiit', 'Seluruh tubuh', 'Full body', 'Berat badan', 'Bodyweight', 'intermediate', 'Utamakan formasi aman daripada kecepatan.', 'Prioritize safe form over speed.', 10.0, '1. Jongkok, lompat ke plank, push up, lompat kembali, lalu lompat ke atas.
2. Utamakan formasi aman daripada kecepatan.', '1. Squat, jump to a plank, push up, jump back in, then jump up.
2. Prioritize safe form over speed.'),
    ('ex-hiit-mountain-climber', 'hiit', 'Inti tubuh, kardiovaskular', 'Core, cardiovascular', 'Berat badan', 'Bodyweight', 'intermediate', 'Punggung rata dan pinggul rendah.', 'Keep the back flat and hips low.', 8.0, '1. Posisi plank, tarik lutut bergantian ke dada dengan cepat.
2. Punggung rata dan pinggul rendah.', '1. From a plank, drive the knees to the chest alternately and quickly.
2. Keep the back flat and hips low.'),
    ('ex-hiit-high-knees', 'cardio', 'Kardiovaskular', 'Cardiovascular', 'Berat badan', 'Bodyweight', 'beginner', 'Jaga tubuh tegak dan ritme cepat.', 'Stay tall and keep a fast rhythm.', 8.0, '1. Berlari di tempat sambil mengangkat lutut setinggi pinggul.
2. Jaga tubuh tegak dan ritme cepat.', '1. Run in place while raising the knees to hip height.
2. Stay tall and keep a fast rhythm.'),
    ('ex-hiit-squat-jump', 'hiit', 'Paha depan, bokong', 'Quads, glutes', 'Berat badan', 'Bodyweight', 'intermediate', 'Mendarat dengan lutut sedikit menekuk.', 'Land with softly bent knees.', 8.0, '1. Squat lalu lompat ke atas, mendarat lembut dengan lutut menekuk.
2. Mendarat dengan lutut sedikit menekuk.', '1. Squat, jump up, and land softly with bent knees.
2. Land with softly bent knees.'),
    ('ex-home-lunge', 'strength', 'Paha depan, bokong', 'Quads, glutes', 'Berat badan', 'Bodyweight', 'beginner', 'Jaga badan tegak dan lutut depan tetap stabil.', 'Stay upright and keep the front knee stable.', 5.0, '1. Melangkah ke depan, turunkan lutut belakang mendekati lantai, lalu bergantian.
2. Jaga badan tegak dan lutut depan tetap stabil.', '1. Step forward, lower the back knee toward the floor, then alternate.
2. Stay upright and keep the front knee stable.'),
    ('ex-home-glute-bridge', 'strength', 'Bokong', 'Glutes', 'Berat badan', 'Bodyweight', 'beginner', 'Dorong lewat tumit dan jangan melengkungkan punggung.', 'Drive through the heels and avoid arching the back.', 4.0, '1. Berbaring, tekuk lutut, angkat pinggul dan tahan sebentar di atas.
2. Dorong lewat tumit dan jangan melengkungkan punggung.', '1. Lie down, bend the knees, lift the hips and hold briefly at the top.
2. Drive through the heels and avoid arching the back.'),
    ('ex-home-superman', 'strength', 'Punggung bawah', 'Lower back', 'Berat badan', 'Bodyweight', 'beginner', 'Fokus pada punggung bawah, jangan mendongak terlalu jauh.', 'Focus on the lower back; do not crane the neck.', 3.5, '1. Berbaring tengkurap, angkat tangan dan kaki dari lantai, tahan lalu turunkan.
2. Fokus pada punggung bawah, jangan mendongak terlalu jauh.', '1. Lie face down, lift the arms and legs off the floor, hold, then lower.
2. Focus on the lower back; do not crane the neck.'),
    ('ex-home-plank', 'core', 'Inti tubuh', 'Core', 'Berat badan', 'Bodyweight', 'beginner', 'Kencangkan perut dan jangan menurunkan pinggul.', 'Brace the abs and do not let the hips sag.', 3.8, '1. Topang siku dan ujung kaki, tubuh lurus, tahan posisi.
2. Kencangkan perut dan jangan menurunkan pinggul.', '1. Support on the elbows and toes, body straight, and hold.
2. Brace the abs and do not let the hips sag.')
) AS v(id, category, muscles, muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met, steps, steps_en)
WHERE e.id = v.id;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-gym-push', 'Gym - Hari Dorong', 'Dada, bahu, dan trisep dengan beban.', 50, 'intermediate', TRUE, NOW(), 'Gym - Push Day', 'Chest, shoulders, and triceps with weights.', 'gym', 'Dada, bahu, trisep', 'Chest, shoulders, triceps')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-push-bench-press', 'plan-gym-push', 'Bench Press', 'Berbaring di bench, pegang barbel selebar bahu, turunkan ke dada lalu dorong ke atas.', 4, 8, NULL, 120, 1, 'Bench Press', 'Lie on the bench, grip the bar shoulder-width, lower it to your chest, then press up.', 'strength', 'Dada', 'Chest', 'Barbel', 'Barbell', 'intermediate', 'Jaga siku sekitar 45 derajat dan jangan angkat pinggul dari bench.', 'Keep elbows around 45 degrees and do not lift your hips off the bench.', 6.0, '1. Berbaring di bench, pegang barbel selebar bahu, turunkan ke dada lalu dorong ke atas.
2. Jaga siku sekitar 45 derajat dan jangan angkat pinggul dari bench.', '1. Lie on the bench, grip the bar shoulder-width, lower it to your chest, then press up.
2. Keep elbows around 45 degrees and do not lift your hips off the bench.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-push-incline-db-press', 'plan-gym-push', 'Incline Dumbbell Press', 'Atur bench 30-45 derajat, dorong dumbbell dari dada atas ke atas secara terkontrol.', 3, 10, NULL, 90, 2, 'Incline Dumbbell Press', 'Set the bench to 30-45 degrees and press the dumbbells from the upper chest with control.', 'strength', 'Dada atas', 'Upper chest', 'Dumbbell', 'Dumbbell', 'intermediate', 'Jangan sentuhkan dumbbell di atas; berhenti sebelum siku terkunci.', 'Do not bang the dumbbells together; stop before the elbows lock.', 6.0, '1. Atur bench 30-45 derajat, dorong dumbbell dari dada atas ke atas secara terkontrol.
2. Jangan sentuhkan dumbbell di atas; berhenti sebelum siku terkunci.', '1. Set the bench to 30-45 degrees and press the dumbbells from the upper chest with control.
2. Do not bang the dumbbells together; stop before the elbows lock.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-push-shoulder-press', 'plan-gym-push', 'Shoulder Press', 'Duduk tegak, dorong beban ke atas sampai lengan hampir lurus, turunkan perlahan.', 3, 10, NULL, 90, 3, 'Shoulder Press', 'Sit tall, press the weight overhead until the arms are nearly straight, then lower slowly.', 'strength', 'Bahu', 'Shoulders', 'Dumbbell', 'Dumbbell', 'intermediate', 'Rentangkan dada dan hindari mengayun punggung.', 'Open the chest and avoid arching your back.', 5.0, '1. Duduk tegak, dorong beban ke atas sampai lengan hampir lurus, turunkan perlahan.
2. Rentangkan dada dan hindari mengayun punggung.', '1. Sit tall, press the weight overhead until the arms are nearly straight, then lower slowly.
2. Open the chest and avoid arching your back.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-push-lateral-raise', 'plan-gym-push', 'Lateral Raise', 'Angkat dumbbell ke samping sampai setinggi bahu, turunkan dengan lambat.', 3, 15, NULL, 60, 4, 'Lateral Raise', 'Raise the dumbbells to shoulder height at the sides, then lower slowly.', 'strength', 'Bahu samping', 'Side delts', 'Dumbbell', 'Dumbbell', 'beginner', 'Pakai beban ringan dan hindari mengangkat bahu.', 'Use light weight and avoid shrugging.', 4.0, '1. Angkat dumbbell ke samping sampai setinggi bahu, turunkan dengan lambat.
2. Pakai beban ringan dan hindari mengangkat bahu.', '1. Raise the dumbbells to shoulder height at the sides, then lower slowly.
2. Use light weight and avoid shrugging.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-push-triceps-pushdown', 'plan-gym-push', 'Triceps Pushdown', 'Pegang handle kabel, dorong ke bawah sampai lengan lurus, kembali perlahan.', 3, 12, NULL, 60, 5, 'Triceps Pushdown', 'Hold the cable handle, push down until the arms are straight, then return slowly.', 'strength', 'Trisep', 'Triceps', 'Kabel', 'Cable', 'beginner', 'Siku menempel di samping tubuh dan tidak bergerak.', 'Keep the elbows pinned to your sides.', 4.5, '1. Pegang handle kabel, dorong ke bawah sampai lengan lurus, kembali perlahan.
2. Siku menempel di samping tubuh dan tidak bergerak.', '1. Hold the cable handle, push down until the arms are straight, then return slowly.
2. Keep the elbows pinned to your sides.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-gym-pull', 'Gym - Hari Tarik', 'Punggung dan bisep untuk postur dan kekuatan tarik.', 50, 'intermediate', FALSE, NOW(), 'Gym - Pull Day', 'Back and biceps for posture and pulling strength.', 'gym', 'Punggung, bisep', 'Back, biceps')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-pull-lat-pulldown', 'plan-gym-pull', 'Lat Pulldown', 'Tarik bar ke dada atas, siku mengarah ke bawah, lalu kembali terkontrol.', 4, 10, NULL, 90, 1, 'Lat Pulldown', 'Pull the bar to your upper chest with elbows driving down, then return with control.', 'strength', 'Punggung', 'Back', 'Kabel', 'Cable', 'beginner', 'Jangan menarik bar ke belakang leher.', 'Do not pull the bar behind your neck.', 5.0, '1. Tarik bar ke dada atas, siku mengarah ke bawah, lalu kembali terkontrol.
2. Jangan menarik bar ke belakang leher.', '1. Pull the bar to your upper chest with elbows driving down, then return with control.
2. Do not pull the bar behind your neck.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-pull-barbell-row', 'plan-gym-pull', 'Barbell Row', 'Bungkukkan badan dengan punggung netral, tarik barbel ke arah perut, lalu turunkan.', 4, 8, NULL, 120, 2, 'Barbell Row', 'Hinge with a neutral back, pull the bar to your abdomen, then lower it.', 'strength', 'Punggung', 'Back', 'Barbel', 'Barbell', 'intermediate', 'Jangan mengayun badan; gerakan berasal dari punggung.', 'Do not swing the torso; drive the movement with your back.', 5.5, '1. Bungkukkan badan dengan punggung netral, tarik barbel ke arah perut, lalu turunkan.
2. Jangan mengayun badan; gerakan berasal dari punggung.', '1. Hinge with a neutral back, pull the bar to your abdomen, then lower it.
2. Do not swing the torso; drive the movement with your back.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-pull-seated-cable-row', 'plan-gym-pull', 'Seated Cable Row', 'Duduk tegak, tarik handle ke perut sambil merapatkan tulang belikat.', 3, 12, NULL, 90, 3, 'Seated Cable Row', 'Sit tall and row the handle to your abdomen while squeezing the shoulder blades.', 'strength', 'Punggung tengah', 'Mid back', 'Kabel', 'Cable', 'beginner', 'Hindari mencondongkan badan terlalu jauh ke belakang.', 'Avoid leaning too far back.', 5.0, '1. Duduk tegak, tarik handle ke perut sambil merapatkan tulang belikat.
2. Hindari mencondongkan badan terlalu jauh ke belakang.', '1. Sit tall and row the handle to your abdomen while squeezing the shoulder blades.
2. Avoid leaning too far back.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-pull-face-pull', 'plan-gym-pull', 'Face Pull', 'Tarik tali ke arah wajah dengan siku tinggi, tahan sejenak lalu lepas.', 3, 15, NULL, 60, 4, 'Face Pull', 'Pull the rope toward your face with high elbows, hold briefly, then release.', 'strength', 'Bahu belakang', 'Rear delts', 'Kabel', 'Cable', 'beginner', 'Berat ringan, fokus pada bahu belakang.', 'Go light and focus on the rear shoulders.', 4.0, '1. Tarik tali ke arah wajah dengan siku tinggi, tahan sejenak lalu lepas.
2. Berat ringan, fokus pada bahu belakang.', '1. Pull the rope toward your face with high elbows, hold briefly, then release.
2. Go light and focus on the rear shoulders.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-pull-bicep-curl', 'plan-gym-pull', 'Bicep Curl', 'Pegang dumbbell, tekuk siku mengangkat beban, lalu turunkan tanpa mengayun.', 3, 12, NULL, 60, 5, 'Bicep Curl', 'Hold dumbbells, curl at the elbow, then lower without swinging.', 'strength', 'Bisep', 'Biceps', 'Dumbbell', 'Dumbbell', 'beginner', 'Siku tetap di samping dan gerakan lambat.', 'Keep elbows at your sides and move slowly.', 4.0, '1. Pegang dumbbell, tekuk siku mengangkat beban, lalu turunkan tanpa mengayun.
2. Siku tetap di samping dan gerakan lambat.', '1. Hold dumbbells, curl at the elbow, then lower without swinging.
2. Keep elbows at your sides and move slowly.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-gym-legs', 'Gym - Hari Kaki', 'Kekuatan dan massa untuk seluruh kaki.', 55, 'intermediate', FALSE, NOW(), 'Gym - Leg Day', 'Strength and size for the whole lower body.', 'gym', 'Paha, bokong, betis', 'Quads, glutes, calves')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-legs-back-squat', 'plan-gym-legs', 'Back Squat', 'Pegang barbel di punggung atas, turunkan pinggul sampai paha sejajar, lalu berdiri.', 4, 8, NULL, 120, 1, 'Back Squat', 'Rest the bar on your upper back, lower the hips until thighs are parallel, then stand.', 'strength', 'Paha depan, bokong', 'Quads, glutes', 'Barbel', 'Barbell', 'intermediate', 'Dada tegak dan lutut searah ujung kaki.', 'Keep the chest up and knees tracking over the toes.', 6.5, '1. Pegang barbel di punggung atas, turunkan pinggul sampai paha sejajar, lalu berdiri.
2. Dada tegak dan lutut searah ujung kaki.', '1. Rest the bar on your upper back, lower the hips until thighs are parallel, then stand.
2. Keep the chest up and knees tracking over the toes.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-legs-romanian-deadlift', 'plan-gym-legs', 'Romanian Deadlift', 'Pegang barbel, dorong pinggul ke belakang sambil menurunkan beban, lalu berdiri.', 3, 10, NULL, 90, 2, 'Romanian Deadlift', 'Hold the bar, hinge the hips back as you lower it, then stand tall.', 'strength', 'Hamstring, bokong', 'Hamstrings, glutes', 'Barbel', 'Barbell', 'intermediate', 'Punggung netral dan rasakan tarikan di hamstring.', 'Keep a neutral back and feel the hamstring stretch.', 6.0, '1. Pegang barbel, dorong pinggul ke belakang sambil menurunkan beban, lalu berdiri.
2. Punggung netral dan rasakan tarikan di hamstring.', '1. Hold the bar, hinge the hips back as you lower it, then stand tall.
2. Keep a neutral back and feel the hamstring stretch.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-legs-leg-press', 'plan-gym-legs', 'Leg Press', 'Dorong platform dengan kaki selebar bahu, turunkan terkontrol tanpa mengunci lutut.', 3, 12, NULL, 90, 3, 'Leg Press', 'Press the platform with shoulder-width feet, lower with control without locking knees.', 'strength', 'Paha depan', 'Quads', 'Mesin', 'Machine', 'beginner', 'Jangan sampai punggung bawah terangkat dari pad.', 'Keep your lower back on the pad.', 5.5, '1. Dorong platform dengan kaki selebar bahu, turunkan terkontrol tanpa mengunci lutut.
2. Jangan sampai punggung bawah terangkat dari pad.', '1. Press the platform with shoulder-width feet, lower with control without locking knees.
2. Keep your lower back on the pad.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-legs-walking-lunge', 'plan-gym-legs', 'Walking Lunge', 'Melangkah ke depan, turunkan lutut belakang mendekati lantai, lalu bergantian.', 3, 10, NULL, 60, 4, 'Walking Lunge', 'Step forward, lower the back knee toward the floor, then alternate.', 'strength', 'Paha depan, bokong', 'Quads, glutes', 'Berat badan', 'Bodyweight', 'beginner', 'Jaga badan tegak dan lutut depan tetap stabil.', 'Stay upright and keep the front knee stable.', 5.0, '1. Melangkah ke depan, turunkan lutut belakang mendekati lantai, lalu bergantian.
2. Jaga badan tegak dan lutut depan tetap stabil.', '1. Step forward, lower the back knee toward the floor, then alternate.
2. Stay upright and keep the front knee stable.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-legs-calf-raise', 'plan-gym-legs', 'Calf Raise', 'Angkat tumit setinggi mungkin, tahan sebentar, lalu turunkan perlahan.', 4, 15, NULL, 45, 5, 'Calf Raise', 'Raise the heels as high as possible, hold briefly, then lower slowly.', 'strength', 'Betis', 'Calves', 'Berat badan', 'Bodyweight', 'beginner', 'Gerakan penuh dari bawah sampai atas.', 'Use the full range from bottom to top.', 4.0, '1. Angkat tumit setinggi mungkin, tahan sebentar, lalu turunkan perlahan.
2. Gerakan penuh dari bawah sampai atas.', '1. Raise the heels as high as possible, hold briefly, then lower slowly.
2. Use the full range from bottom to top.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-gym-full-body', 'Gym - Seluruh Tubuh', 'Satu sesi untuk seluruh tubuh, cocok 2-3 kali seminggu.', 45, 'beginner', FALSE, NOW(), 'Gym - Full Body', 'One session for the whole body, good 2-3 times a week.', 'gym', 'Seluruh tubuh', 'Full body')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-full-body-goblet-squat', 'plan-gym-full-body', 'Goblet Squat', 'Pegang dumbbell di depan dada, duduk ke bawah sampai paha sejajar, lalu berdiri.', 3, 12, NULL, 60, 1, 'Goblet Squat', 'Hold a dumbbell at your chest, sit down until thighs are parallel, then stand.', 'strength', 'Paha depan, bokong', 'Quads, glutes', 'Dumbbell', 'Dumbbell', 'beginner', 'Sikut di dalam lutut saat posisi bawah.', 'Let the elbows track inside the knees at the bottom.', 5.5, '1. Pegang dumbbell di depan dada, duduk ke bawah sampai paha sejajar, lalu berdiri.
2. Sikut di dalam lutut saat posisi bawah.', '1. Hold a dumbbell at your chest, sit down until thighs are parallel, then stand.
2. Let the elbows track inside the knees at the bottom.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-full-body-db-bench-press', 'plan-gym-full-body', 'Dumbbell Bench Press', 'Berbaring, dorong dumbbell ke atas dari dada, turunkan terkontrol.', 3, 10, NULL, 90, 2, 'Dumbbell Bench Press', 'Lie down, press the dumbbells from your chest, and lower with control.', 'strength', 'Dada', 'Chest', 'Dumbbell', 'Dumbbell', 'beginner', 'Jaga pergelangan stabil dan siku tidak terlalu melebar.', 'Keep wrists stable and elbows from flaring too wide.', 5.5, '1. Berbaring, dorong dumbbell ke atas dari dada, turunkan terkontrol.
2. Jaga pergelangan stabil dan siku tidak terlalu melebar.', '1. Lie down, press the dumbbells from your chest, and lower with control.
2. Keep wrists stable and elbows from flaring too wide.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-full-body-cable-row', 'plan-gym-full-body', 'Cable Row', 'Tarik handle kabel ke perut dengan punggung tegak, lalu kembali perlahan.', 3, 12, NULL, 60, 3, 'Cable Row', 'Row the cable handle to your abdomen with an upright back, then return slowly.', 'strength', 'Punggung', 'Back', 'Kabel', 'Cable', 'beginner', 'Tahan tulang belikat merapat di akhir tarikan.', 'Squeeze the shoulder blades at the end of the pull.', 5.0, '1. Tarik handle kabel ke perut dengan punggung tegak, lalu kembali perlahan.
2. Tahan tulang belikat merapat di akhir tarikan.', '1. Row the cable handle to your abdomen with an upright back, then return slowly.
2. Squeeze the shoulder blades at the end of the pull.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-full-body-db-deadlift', 'plan-gym-full-body', 'Dumbbell Deadlift', 'Pegang dumbbell di depan paha, dorong pinggul ke belakang, lalu berdiri tegak.', 3, 10, NULL, 90, 4, 'Dumbbell Deadlift', 'Hold dumbbells in front of the thighs, hinge the hips back, then stand tall.', 'strength', 'Hamstring, bokong', 'Hamstrings, glutes', 'Dumbbell', 'Dumbbell', 'beginner', 'Berat lewat tumit dan punggung tetap lurus.', 'Drive through the heels and keep the back straight.', 5.5, '1. Pegang dumbbell di depan paha, dorong pinggul ke belakang, lalu berdiri tegak.
2. Berat lewat tumit dan punggung tetap lurus.', '1. Hold dumbbells in front of the thighs, hinge the hips back, then stand tall.
2. Drive through the heels and keep the back straight.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-full-body-plank', 'plan-gym-full-body', 'Plank', 'Topang siku dan ujung kaki, tubuh lurus, tahan posisi.', 3, 1, 30, 45, 5, 'Plank', 'Support on the elbows and toes, body straight, and hold.', 'core', 'Inti tubuh', 'Core', 'Berat badan', 'Bodyweight', 'beginner', 'Kencangkan perut dan jangan menurunkan pinggul.', 'Brace the abs and do not let the hips sag.', 3.8, '1. Topang siku dan ujung kaki, tubuh lurus, tahan posisi.
2. Kencangkan perut dan jangan menurunkan pinggul.', '1. Support on the elbows and toes, body straight, and hold.
2. Brace the abs and do not let the hips sag.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-fitness-tabata', 'Fitness - Tabata', '8 putaran 20 detik kerja, 10 detik istirahat.', 20, 'intermediate', FALSE, NOW(), 'Fitness - Tabata', '8 rounds of 20 seconds work, 10 seconds rest.', 'fitness', 'Kekuatan dan kardio', 'Strength and cardio')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-tabata-air-squat', 'plan-fitness-tabata', 'Squat Berat Badan', 'Berdiri selebar bahu, duduk ke bawah lalu berdiri dengan dada tegak.', 8, 1, 20, 10, 1, 'Air Squat', 'Stand shoulder-width, sit down and stand up with your chest up.', 'strength', 'Paha depan, bokong', 'Quads, glutes', 'Berat badan', 'Bodyweight', 'beginner', 'Lutut mengikuti arah ujung kaki.', 'Knees follow the toes.', 5.0, '1. Berdiri selebar bahu, duduk ke bawah lalu berdiri dengan dada tegak.
2. Lutut mengikuti arah ujung kaki.', '1. Stand shoulder-width, sit down and stand up with your chest up.
2. Knees follow the toes.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-tabata-pushup', 'plan-fitness-tabata', 'Push Up', 'Tangan selebar bahu, tubuh lurus, turunkan dada lalu dorong kembali.', 8, 1, 20, 10, 2, 'Push Up', 'Hands shoulder-width, body straight, lower the chest then press back up.', 'strength', 'Dada, trisep', 'Chest, triceps', 'Berat badan', 'Bodyweight', 'beginner', 'Lutut boleh menyentuh lantai bila belum kuat.', 'Knees may touch the floor if needed.', 8.0, '1. Tangan selebar bahu, tubuh lurus, turunkan dada lalu dorong kembali.
2. Lutut boleh menyentuh lantai bila belum kuat.', '1. Hands shoulder-width, body straight, lower the chest then press back up.
2. Knees may touch the floor if needed.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-tabata-plank-shoulder-tap', 'plan-fitness-tabata', 'Plank Shoulder Tap', 'Posisi plank tinggi, ketuk bahu kiri dan kanan bergantian.', 8, 1, 20, 10, 3, 'Plank Shoulder Tap', 'High plank position; tap the opposite shoulder alternately.', 'core', 'Inti tubuh', 'Core', 'Berat badan', 'Bodyweight', 'intermediate', 'Minimalkan goyangan pinggul.', 'Minimize hip sway.', 5.0, '1. Posisi plank tinggi, ketuk bahu kiri dan kanan bergantian.
2. Minimalkan goyangan pinggul.', '1. High plank position; tap the opposite shoulder alternately.
2. Minimize hip sway.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-tabata-burpee', 'plan-fitness-tabata', 'Burpee', 'Jongkok, lompat ke plank, push up, lompat kembali, lalu lompat ke atas.', 8, 1, 20, 10, 4, 'Burpee', 'Squat, jump to a plank, push up, jump back in, then jump up.', 'hiit', 'Seluruh tubuh', 'Full body', 'Berat badan', 'Bodyweight', 'intermediate', 'Utamakan formasi aman daripada kecepatan.', 'Prioritize safe form over speed.', 10.0, '1. Jongkok, lompat ke plank, push up, lompat kembali, lalu lompat ke atas.
2. Utamakan formasi aman daripada kecepatan.', '1. Squat, jump to a plank, push up, jump back in, then jump up.
2. Prioritize safe form over speed.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-fitness-fat-burn', 'Fitness - Bakar Lemak', 'Kardio campuran untuk membakar kalori.', 30, 'beginner', FALSE, NOW(), 'Fitness - Fat Burn', 'Mixed cardio to burn calories.', 'fitness', 'Kardiovaskular', 'Cardiovascular')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-fat-burn-jumping-jack', 'plan-fitness-fat-burn', 'Jumping Jack', 'Lompat sambil membuka kaki dan mengangkat tangan, lalu kembali.', 3, 1, 45, 15, 1, 'Jumping Jack', 'Jump the feet out while raising the arms, then return.', 'cardio', 'Kardiovaskular', 'Cardiovascular', 'Berat badan', 'Bodyweight', 'beginner', 'Gerakan ringan dan mendarat di ujung kaki.', 'Stay light and land on the balls of your feet.', 8.0, '1. Lompat sambil membuka kaki dan mengangkat tangan, lalu kembali.
2. Gerakan ringan dan mendarat di ujung kaki.', '1. Jump the feet out while raising the arms, then return.
2. Stay light and land on the balls of your feet.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-fat-burn-skater', 'plan-fitness-fat-burn', 'Skater', 'Lompat ke samping bergantian seperti pemain skate, mendarat satu kaki.', 3, 30, NULL, 20, 2, 'Skater', 'Hop side to side like a skater, landing on one foot.', 'cardio', 'Kaki, kardiovaskular', 'Legs, cardiovascular', 'Berat badan', 'Bodyweight', 'intermediate', 'Tahan keseimbangan sebentar setiap pendaratan.', 'Hold balance briefly on each landing.', 8.0, '1. Lompat ke samping bergantian seperti pemain skate, mendarat satu kaki.
2. Tahan keseimbangan sebentar setiap pendaratan.', '1. Hop side to side like a skater, landing on one foot.
2. Hold balance briefly on each landing.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-fat-burn-jump-squat', 'plan-fitness-fat-burn', 'Squat Jump', 'Squat lalu lompat ke atas, mendarat lembut dengan lutut menekuk.', 3, 12, NULL, 30, 3, 'Squat Jump', 'Squat, jump up, and land softly with bent knees.', 'hiit', 'Paha depan, bokong', 'Quads, glutes', 'Berat badan', 'Bodyweight', 'intermediate', 'Mendarat dengan lutut sedikit menekuk.', 'Land with softly bent knees.', 8.0, '1. Squat lalu lompat ke atas, mendarat lembut dengan lutut menekuk.
2. Mendarat dengan lutut sedikit menekuk.', '1. Squat, jump up, and land softly with bent knees.
2. Land with softly bent knees.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-fat-burn-mountain-climber', 'plan-fitness-fat-burn', 'Mountain Climber', 'Posisi plank, tarik lutut bergantian ke dada dengan cepat.', 3, 1, 40, 20, 4, 'Mountain Climber', 'From a plank, drive the knees to the chest alternately and quickly.', 'hiit', 'Inti tubuh, kardiovaskular', 'Core, cardiovascular', 'Berat badan', 'Bodyweight', 'intermediate', 'Punggung rata dan pinggul rendah.', 'Keep the back flat and hips low.', 8.0, '1. Posisi plank, tarik lutut bergantian ke dada dengan cepat.
2. Punggung rata dan pinggul rendah.', '1. From a plank, drive the knees to the chest alternately and quickly.
2. Keep the back flat and hips low.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-fat-burn-cool-walk', 'plan-fitness-fat-burn', 'Pendinginan Berjalan', 'Berjalan santai untuk menurunkan detak jantung setelah sesi.', 1, 1, 300, 0, 5, 'Cool-down Walk', 'Walk easily to bring the heart rate down after the session.', 'cardio', 'Kardiovaskular', 'Cardiovascular', 'Berat badan', 'Bodyweight', 'beginner', 'Napas dalam dan rileks.', 'Breathe deeply and relax.', 3.0, '1. Berjalan santai untuk menurunkan detak jantung setelah sesi.
2. Napas dalam dan rileks.', '1. Walk easily to bring the heart rate down after the session.
2. Breathe deeply and relax.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-fitness-mobility', 'Fitness - Mobilitas', 'Peregangan dan mobilitas untuk pemulihan.', 15, 'beginner', FALSE, NOW(), 'Fitness - Mobility', 'Stretching and mobility for recovery.', 'fitness', 'Mobilitas dan pemulihan', 'Mobility and recovery')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-mobility-cat-cow', 'plan-fitness-mobility', 'Cat Cow', 'Merangkak, lengkungkan punggung bergantian naik dan turun dengan napas.', 2, 10, NULL, 15, 1, 'Cat Cow', 'On all fours, alternate rounding and arching the back with your breath.', 'mobility', 'Punggung', 'Spine', 'Matras', 'Mat', 'beginner', 'Gerakan mengikuti napas perlahan.', 'Move slowly with your breath.', 2.5, '1. Merangkak, lengkungkan punggung bergantian naik dan turun dengan napas.
2. Gerakan mengikuti napas perlahan.', '1. On all fours, alternate rounding and arching the back with your breath.
2. Move slowly with your breath.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-mobility-hip-opener', 'plan-fitness-mobility', 'Pembuka Pinggul', 'Lunge rendah, dorong pinggul ke depan, tahan posisi.', 2, 1, 30, 15, 2, 'Hip Opener', 'Low lunge, push the hips forward, and hold.', 'mobility', 'Pinggul', 'Hips', 'Matras', 'Mat', 'beginner', 'Jangan sampai lutut belakang nyeri.', 'Stop if the back knee hurts.', 2.5, '1. Lunge rendah, dorong pinggul ke depan, tahan posisi.
2. Jangan sampai lutut belakang nyeri.', '1. Low lunge, push the hips forward, and hold.
2. Stop if the back knee hurts.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-mobility-hamstring-stretch', 'plan-fitness-mobility', 'Peregangan Hamstring', 'Duduk dengan satu kaki lurus, raih ujung kaki dengan punggung tegak.', 2, 1, 30, 15, 3, 'Hamstring Stretch', 'Sit with one leg straight and reach toward the foot with a flat back.', 'mobility', 'Hamstring', 'Hamstrings', 'Matras', 'Mat', 'beginner', 'Tahan 20-30 detik tanpa memantul.', 'Hold 20-30 seconds without bouncing.', 2.5, '1. Duduk dengan satu kaki lurus, raih ujung kaki dengan punggung tegak.
2. Tahan 20-30 detik tanpa memantul.', '1. Sit with one leg straight and reach toward the foot with a flat back.
2. Hold 20-30 seconds without bouncing.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-mobility-shoulder-mobility', 'plan-fitness-mobility', 'Mobilitas Bahu', 'Putar lengan besar perlahan ke depan dan belakang, jaga bahu rileks.', 2, 10, NULL, 15, 4, 'Shoulder Mobility', 'Circle the arms slowly forward and back with relaxed shoulders.', 'mobility', 'Bahu', 'Shoulders', 'Berat badan', 'Bodyweight', 'beginner', 'Lingkaran kecil dulu, lalu makin besar.', 'Start with small circles, then grow them.', 2.5, '1. Putar lengan besar perlahan ke depan dan belakang, jaga bahu rileks.
2. Lingkaran kecil dulu, lalu makin besar.', '1. Circle the arms slowly forward and back with relaxed shoulders.
2. Start with small circles, then grow them.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-mobility-box-breathing', 'plan-fitness-mobility', 'Napas Kotak', 'Tarik napas 4 detik, tahan 4, buang 4, tahan 4. Ulangi.', 2, 1, 60, 15, 5, 'Box Breathing', 'Inhale 4 seconds, hold 4, exhale 4, hold 4. Repeat.', 'mobility', 'Pernapasan', 'Breathing', 'Berat badan', 'Bodyweight', 'beginner', 'Duduk nyaman dan lepaskan bahu.', 'Sit comfortably and relax the shoulders.', 1.5, '1. Tarik napas 4 detik, tahan 4, buang 4, tahan 4.
2. Ulangi.
3. Duduk nyaman dan lepaskan bahu.', '1. Inhale 4 seconds, hold 4, exhale 4, hold 4.
2. Repeat.
3. Sit comfortably and relax the shoulders.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-home-core-abs', 'Core & Perut', 'Latihan inti tubuh tanpa alat.', 15, 'beginner', FALSE, NOW(), 'Core & Abs', 'Core training without equipment.', 'workout', 'Perut dan inti tubuh', 'Abs and core')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-home-core-abs-crunch', 'plan-home-core-abs', 'Crunch', 'Berbaring, angkat bahu perlahan, punggung bawah tetap menempel.', 3, 15, NULL, 30, 1, 'Crunch', 'Lie down, lift the shoulders slowly, keep the lower back down.', 'core', 'Perut', 'Abs', 'Berat badan', 'Bodyweight', 'beginner', 'Jangan menarik leher dengan tangan.', 'Do not pull your neck with your hands.', 4.0, '1. Berbaring, angkat bahu perlahan, punggung bawah tetap menempel.
2. Jangan menarik leher dengan tangan.', '1. Lie down, lift the shoulders slowly, keep the lower back down.
2. Do not pull your neck with your hands.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-home-core-abs-leg-raise', 'plan-home-core-abs', 'Leg Raise', 'Berbaring, angkat kaki lurus ke atas, turunkan perlahan tanpa menyentuh lantai.', 3, 12, NULL, 30, 2, 'Leg Raise', 'Lie down, lift straight legs, lower slowly without touching the floor.', 'core', 'Perut bawah', 'Lower abs', 'Berat badan', 'Bodyweight', 'intermediate', 'Tekan punggung bawah ke lantai.', 'Press the lower back into the floor.', 4.0, '1. Berbaring, angkat kaki lurus ke atas, turunkan perlahan tanpa menyentuh lantai.
2. Tekan punggung bawah ke lantai.', '1. Lie down, lift straight legs, lower slowly without touching the floor.
2. Press the lower back into the floor.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-home-core-abs-russian-twist', 'plan-home-core-abs', 'Russian Twist', 'Duduk miring, putar badan ke kiri dan kanan dengan kontrol.', 3, 20, NULL, 30, 3, 'Russian Twist', 'Sit leaned back and rotate the torso left and right with control.', 'core', 'Otot samping', 'Obliques', 'Berat badan', 'Bodyweight', 'intermediate', 'Putar dari badan, bukan hanya tangan.', 'Rotate from the torso, not just the arms.', 4.5, '1. Duduk miring, putar badan ke kiri dan kanan dengan kontrol.
2. Putar dari badan, bukan hanya tangan.', '1. Sit leaned back and rotate the torso left and right with control.
2. Rotate from the torso, not just the arms.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-home-core-abs-plank', 'plan-home-core-abs', 'Plank', 'Topang siku dan ujung kaki, tubuh lurus, tahan posisi.', 3, 1, 30, 30, 4, 'Plank', 'Support on the elbows and toes, body straight, and hold.', 'core', 'Inti tubuh', 'Core', 'Berat badan', 'Bodyweight', 'beginner', 'Kencangkan perut dan jangan menurunkan pinggul.', 'Brace the abs and do not let the hips sag.', 3.8, '1. Topang siku dan ujung kaki, tubuh lurus, tahan posisi.
2. Kencangkan perut dan jangan menurunkan pinggul.', '1. Support on the elbows and toes, body straight, and hold.
2. Brace the abs and do not let the hips sag.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-home-core-abs-mountain-climber', 'plan-home-core-abs', 'Mountain Climber', 'Posisi plank, tarik lutut bergantian ke dada dengan cepat.', 3, 1, 30, 30, 5, 'Mountain Climber', 'From a plank, drive the knees to the chest alternately and quickly.', 'hiit', 'Inti tubuh, kardiovaskular', 'Core, cardiovascular', 'Berat badan', 'Bodyweight', 'intermediate', 'Punggung rata dan pinggul rendah.', 'Keep the back flat and hips low.', 8.0, '1. Posisi plank, tarik lutut bergantian ke dada dengan cepat.
2. Punggung rata dan pinggul rendah.', '1. From a plank, drive the knees to the chest alternately and quickly.
2. Keep the back flat and hips low.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-home-beginner', 'Pemula Tanpa Alat', 'Empat gerakan dasar untuk mulai bergerak.', 20, 'beginner', FALSE, NOW(), 'Beginner Bodyweight', 'Four basic movements to get started.', 'workout', 'Seluruh tubuh pemula', 'Beginner full body')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-home-beginner-air-squat', 'plan-home-beginner', 'Squat Berat Badan', 'Berdiri selebar bahu, duduk ke bawah lalu berdiri dengan dada tegak.', 3, 12, NULL, 45, 1, 'Air Squat', 'Stand shoulder-width, sit down and stand up with your chest up.', 'strength', 'Paha depan, bokong', 'Quads, glutes', 'Berat badan', 'Bodyweight', 'beginner', 'Lutut mengikuti arah ujung kaki.', 'Knees follow the toes.', 5.0, '1. Berdiri selebar bahu, duduk ke bawah lalu berdiri dengan dada tegak.
2. Lutut mengikuti arah ujung kaki.', '1. Stand shoulder-width, sit down and stand up with your chest up.
2. Knees follow the toes.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-home-beginner-pushup', 'plan-home-beginner', 'Push Up', 'Tangan selebar bahu, tubuh lurus, turunkan dada lalu dorong kembali.', 3, 10, NULL, 45, 2, 'Push Up', 'Hands shoulder-width, body straight, lower the chest then press back up.', 'strength', 'Dada, trisep', 'Chest, triceps', 'Berat badan', 'Bodyweight', 'beginner', 'Lutut boleh menyentuh lantai bila belum kuat.', 'Knees may touch the floor if needed.', 8.0, '1. Tangan selebar bahu, tubuh lurus, turunkan dada lalu dorong kembali.
2. Lutut boleh menyentuh lantai bila belum kuat.', '1. Hands shoulder-width, body straight, lower the chest then press back up.
2. Knees may touch the floor if needed.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-home-beginner-glute-bridge', 'plan-home-beginner', 'Jembatan Pinggul', 'Berbaring, tekuk lutut, angkat pinggul dan tahan sebentar di atas.', 3, 12, NULL, 45, 3, 'Glute Bridge', 'Lie down, bend the knees, lift the hips and hold briefly at the top.', 'strength', 'Bokong', 'Glutes', 'Berat badan', 'Bodyweight', 'beginner', 'Dorong lewat tumit dan jangan melengkungkan punggung.', 'Drive through the heels and avoid arching the back.', 4.0, '1. Berbaring, tekuk lutut, angkat pinggul dan tahan sebentar di atas.
2. Dorong lewat tumit dan jangan melengkungkan punggung.', '1. Lie down, bend the knees, lift the hips and hold briefly at the top.
2. Drive through the heels and avoid arching the back.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-home-beginner-bird-dog', 'plan-home-beginner', 'Bird Dog', 'Rentangkan tangan dan kaki berlawanan secara bergantian dengan punggung stabil.', 3, 10, NULL, 30, 4, 'Bird Dog', 'Extend the opposite arm and leg alternately with a stable back.', 'core', 'Inti tubuh', 'Core', 'Berat badan', 'Bodyweight', 'beginner', 'Gerakkan lambat dan jaga pinggul tetap rata.', 'Move slowly and keep the hips level.', 3.5, '1. Rentangkan tangan dan kaki berlawanan secara bergantian dengan punggung stabil.
2. Gerakkan lambat dan jaga pinggul tetap rata.', '1. Extend the opposite arm and leg alternately with a stable back.
2. Move slowly and keep the hips level.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-gym-arms', 'Gym - Lengan', 'Bisep, trisep, dan dada atas untuk lengan yang kuat.', 35, 'intermediate', FALSE, NOW(), 'Gym - Arms', 'Biceps, triceps, and upper chest for stronger arms.', 'gym', 'Bisep, trisep', 'Biceps, triceps')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-arms-bicep-curl', 'plan-gym-arms', 'Bicep Curl', 'Pegang dumbbell, tekuk siku mengangkat beban, lalu turunkan tanpa mengayun.', 4, 12, NULL, 60, 1, 'Bicep Curl', 'Hold dumbbells, curl at the elbow, then lower without swinging.', 'strength', 'Bisep', 'Biceps', 'Dumbbell', 'Dumbbell', 'beginner', 'Siku tetap di samping dan gerakan lambat.', 'Keep elbows at your sides and move slowly.', 4.0, '1. Pegang dumbbell, tekuk siku mengangkat beban, lalu turunkan tanpa mengayun.
2. Siku tetap di samping dan gerakan lambat.', '1. Hold dumbbells, curl at the elbow, then lower without swinging.
2. Keep elbows at your sides and move slowly.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-arms-triceps-pushdown', 'plan-gym-arms', 'Triceps Pushdown', 'Pegang handle kabel, dorong ke bawah sampai lengan lurus, kembali perlahan.', 4, 12, NULL, 60, 2, 'Triceps Pushdown', 'Hold the cable handle, push down until the arms are straight, then return slowly.', 'strength', 'Trisep', 'Triceps', 'Kabel', 'Cable', 'beginner', 'Siku menempel di samping tubuh dan tidak bergerak.', 'Keep the elbows pinned to your sides.', 4.5, '1. Pegang handle kabel, dorong ke bawah sampai lengan lurus, kembali perlahan.
2. Siku menempel di samping tubuh dan tidak bergerak.', '1. Hold the cable handle, push down until the arms are straight, then return slowly.
2. Keep the elbows pinned to your sides.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-arms-triceps-dip', 'plan-gym-arms', 'Triceps Dip', 'Pegang bangku, turunkan badan dengan siku ke belakang, lalu dorong naik.', 3, 10, NULL, 60, 3, 'Triceps Dip', 'Grip a bench, lower your body with elbows pointing back, then press up.', 'strength', 'Trisep', 'Triceps', 'Berat badan', 'Bodyweight', 'intermediate', 'Jangan turun terlalu dalam bila bahu terasa nyeri.', 'Do not go too deep if the shoulders hurt.', 5.0, '1. Pegang bangku, turunkan badan dengan siku ke belakang, lalu dorong naik.
2. Jangan turun terlalu dalam bila bahu terasa nyeri.', '1. Grip a bench, lower your body with elbows pointing back, then press up.
2. Do not go too deep if the shoulders hurt.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-arms-pushup', 'plan-gym-arms', 'Push Up', 'Tangan selebar bahu, tubuh lurus, turunkan dada lalu dorong kembali.', 3, 12, NULL, 45, 4, 'Push Up', 'Hands shoulder-width, body straight, lower the chest then press back up.', 'strength', 'Dada, trisep', 'Chest, triceps', 'Berat badan', 'Bodyweight', 'beginner', 'Lutut boleh menyentuh lantai bila belum kuat.', 'Knees may touch the floor if needed.', 8.0, '1. Tangan selebar bahu, tubuh lurus, turunkan dada lalu dorong kembali.
2. Lutut boleh menyentuh lantai bila belum kuat.', '1. Hands shoulder-width, body straight, lower the chest then press back up.
2. Knees may touch the floor if needed.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-fitness-circuit', 'Fitness - Sirkuit', 'Sirkuit kekuatan dan kardio tanpa alat.', 25, 'intermediate', FALSE, NOW(), 'Fitness - Circuit', 'A strength and cardio circuit without equipment.', 'fitness', 'Kekuatan dan kardio', 'Strength and cardio')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-circuit-pushup', 'plan-fitness-circuit', 'Push Up', 'Tangan selebar bahu, tubuh lurus, turunkan dada lalu dorong kembali.', 3, 12, NULL, 30, 1, 'Push Up', 'Hands shoulder-width, body straight, lower the chest then press back up.', 'strength', 'Dada, trisep', 'Chest, triceps', 'Berat badan', 'Bodyweight', 'beginner', 'Lutut boleh menyentuh lantai bila belum kuat.', 'Knees may touch the floor if needed.', 8.0, '1. Tangan selebar bahu, tubuh lurus, turunkan dada lalu dorong kembali.
2. Lutut boleh menyentuh lantai bila belum kuat.', '1. Hands shoulder-width, body straight, lower the chest then press back up.
2. Knees may touch the floor if needed.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-circuit-air-squat', 'plan-fitness-circuit', 'Squat Berat Badan', 'Berdiri selebar bahu, duduk ke bawah lalu berdiri dengan dada tegak.', 3, 15, NULL, 30, 2, 'Air Squat', 'Stand shoulder-width, sit down and stand up with your chest up.', 'strength', 'Paha depan, bokong', 'Quads, glutes', 'Berat badan', 'Bodyweight', 'beginner', 'Lutut mengikuti arah ujung kaki.', 'Knees follow the toes.', 5.0, '1. Berdiri selebar bahu, duduk ke bawah lalu berdiri dengan dada tegak.
2. Lutut mengikuti arah ujung kaki.', '1. Stand shoulder-width, sit down and stand up with your chest up.
2. Knees follow the toes.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-circuit-plank', 'plan-fitness-circuit', 'Plank', 'Topang siku dan ujung kaki, tubuh lurus, tahan posisi.', 3, 1, 30, 30, 3, 'Plank', 'Support on the elbows and toes, body straight, and hold.', 'core', 'Inti tubuh', 'Core', 'Berat badan', 'Bodyweight', 'beginner', 'Kencangkan perut dan jangan menurunkan pinggul.', 'Brace the abs and do not let the hips sag.', 3.8, '1. Topang siku dan ujung kaki, tubuh lurus, tahan posisi.
2. Kencangkan perut dan jangan menurunkan pinggul.', '1. Support on the elbows and toes, body straight, and hold.
2. Brace the abs and do not let the hips sag.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-circuit-mountain-climber', 'plan-fitness-circuit', 'Mountain Climber', 'Posisi plank, tarik lutut bergantian ke dada dengan cepat.', 3, 1, 30, 30, 4, 'Mountain Climber', 'From a plank, drive the knees to the chest alternately and quickly.', 'hiit', 'Inti tubuh, kardiovaskular', 'Core, cardiovascular', 'Berat badan', 'Bodyweight', 'intermediate', 'Punggung rata dan pinggul rendah.', 'Keep the back flat and hips low.', 8.0, '1. Posisi plank, tarik lutut bergantian ke dada dengan cepat.
2. Punggung rata dan pinggul rendah.', '1. From a plank, drive the knees to the chest alternately and quickly.
2. Keep the back flat and hips low.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-workout-morning', 'Latihan Fisik - Pagi', 'Sesi ringan untuk membangunkan tubuh.', 15, 'beginner', FALSE, NOW(), 'Workout - Morning', 'A light session to wake the body up.', 'workout', 'Seluruh tubuh', 'Full body')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-morning-jumping-jack', 'plan-workout-morning', 'Jumping Jack', 'Lompat sambil membuka kaki dan mengangkat tangan, lalu kembali.', 3, 1, 30, 20, 1, 'Jumping Jack', 'Jump the feet out while raising the arms, then return.', 'cardio', 'Kardiovaskular', 'Cardiovascular', 'Berat badan', 'Bodyweight', 'beginner', 'Gerakan ringan dan mendarat di ujung kaki.', 'Stay light and land on the balls of your feet.', 8.0, '1. Lompat sambil membuka kaki dan mengangkat tangan, lalu kembali.
2. Gerakan ringan dan mendarat di ujung kaki.', '1. Jump the feet out while raising the arms, then return.
2. Stay light and land on the balls of your feet.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-morning-air-squat', 'plan-workout-morning', 'Squat Berat Badan', 'Berdiri selebar bahu, duduk ke bawah lalu berdiri dengan dada tegak.', 3, 15, NULL, 30, 2, 'Air Squat', 'Stand shoulder-width, sit down and stand up with your chest up.', 'strength', 'Paha depan, bokong', 'Quads, glutes', 'Berat badan', 'Bodyweight', 'beginner', 'Lutut mengikuti arah ujung kaki.', 'Knees follow the toes.', 5.0, '1. Berdiri selebar bahu, duduk ke bawah lalu berdiri dengan dada tegak.
2. Lutut mengikuti arah ujung kaki.', '1. Stand shoulder-width, sit down and stand up with your chest up.
2. Knees follow the toes.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-morning-pushup', 'plan-workout-morning', 'Push Up', 'Tangan selebar bahu, tubuh lurus, turunkan dada lalu dorong kembali.', 3, 10, NULL, 30, 3, 'Push Up', 'Hands shoulder-width, body straight, lower the chest then press back up.', 'strength', 'Dada, trisep', 'Chest, triceps', 'Berat badan', 'Bodyweight', 'beginner', 'Lutut boleh menyentuh lantai bila belum kuat.', 'Knees may touch the floor if needed.', 8.0, '1. Tangan selebar bahu, tubuh lurus, turunkan dada lalu dorong kembali.
2. Lutut boleh menyentuh lantai bila belum kuat.', '1. Hands shoulder-width, body straight, lower the chest then press back up.
2. Knees may touch the floor if needed.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-morning-plank', 'plan-workout-morning', 'Plank', 'Topang siku dan ujung kaki, tubuh lurus, tahan posisi.', 3, 1, 30, 30, 4, 'Plank', 'Support on the elbows and toes, body straight, and hold.', 'core', 'Inti tubuh', 'Core', 'Berat badan', 'Bodyweight', 'beginner', 'Kencangkan perut dan jangan menurunkan pinggul.', 'Brace the abs and do not let the hips sag.', 3.8, '1. Topang siku dan ujung kaki, tubuh lurus, tahan posisi.
2. Kencangkan perut dan jangan menurunkan pinggul.', '1. Support on the elbows and toes, body straight, and hold.
2. Brace the abs and do not let the hips sag.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-gym-back', 'Gym - Punggung', 'Latihan tarik untuk punggung lebar dan kuat.', 45, 'intermediate', FALSE, NOW(), 'Gym - Back', 'Pulling work for a wide, strong back.', 'gym', 'Punggung, bisep', 'Back, biceps')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-back-lat-pulldown', 'plan-gym-back', 'Lat Pulldown', 'Tarik bar ke dada atas, siku mengarah ke bawah, lalu kembali terkontrol.', 4, 10, NULL, 90, 1, 'Lat Pulldown', 'Pull the bar to your upper chest with elbows driving down, then return with control.', 'strength', 'Punggung', 'Back', 'Kabel', 'Cable', 'beginner', 'Jangan menarik bar ke belakang leher.', 'Do not pull the bar behind your neck.', 5.0, '1. Tarik bar ke dada atas, siku mengarah ke bawah, lalu kembali terkontrol.
2. Jangan menarik bar ke belakang leher.', '1. Pull the bar to your upper chest with elbows driving down, then return with control.
2. Do not pull the bar behind your neck.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-back-barbell-row', 'plan-gym-back', 'Barbell Row', 'Bungkukkan badan dengan punggung netral, tarik barbel ke arah perut, lalu turunkan.', 4, 8, NULL, 120, 2, 'Barbell Row', 'Hinge with a neutral back, pull the bar to your abdomen, then lower it.', 'strength', 'Punggung', 'Back', 'Barbel', 'Barbell', 'intermediate', 'Jangan mengayun badan; gerakan berasal dari punggung.', 'Do not swing the torso; drive the movement with your back.', 5.5, '1. Bungkukkan badan dengan punggung netral, tarik barbel ke arah perut, lalu turunkan.
2. Jangan mengayun badan; gerakan berasal dari punggung.', '1. Hinge with a neutral back, pull the bar to your abdomen, then lower it.
2. Do not swing the torso; drive the movement with your back.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-back-seated-cable-row', 'plan-gym-back', 'Seated Cable Row', 'Duduk tegak, tarik handle ke perut sambil merapatkan tulang belikat.', 3, 12, NULL, 90, 3, 'Seated Cable Row', 'Sit tall and row the handle to your abdomen while squeezing the shoulder blades.', 'strength', 'Punggung tengah', 'Mid back', 'Kabel', 'Cable', 'beginner', 'Hindari mencondongkan badan terlalu jauh ke belakang.', 'Avoid leaning too far back.', 5.0, '1. Duduk tegak, tarik handle ke perut sambil merapatkan tulang belikat.
2. Hindari mencondongkan badan terlalu jauh ke belakang.', '1. Sit tall and row the handle to your abdomen while squeezing the shoulder blades.
2. Avoid leaning too far back.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-back-pull-up', 'plan-gym-back', 'Pull Up', 'Bergantung di bar, tarik badan sampai dagu melewati bar, lalu turun terkontrol.', 3, 8, NULL, 90, 4, 'Pull Up', 'Hang from the bar, pull until the chin clears it, then lower with control.', 'strength', 'Punggung, bisep', 'Back, biceps', 'Berat badan', 'Bodyweight', 'intermediate', 'Jangan mengayun; pakai band bila belum kuat.', 'Do not swing; use a band if needed.', 8.0, '1. Bergantung di bar, tarik badan sampai dagu melewati bar, lalu turun terkontrol.
2. Jangan mengayun; pakai band bila belum kuat.', '1. Hang from the bar, pull until the chin clears it, then lower with control.
2. Do not swing; use a band if needed.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-back-face-pull', 'plan-gym-back', 'Face Pull', 'Tarik tali ke arah wajah dengan siku tinggi, tahan sejenak lalu lepas.', 3, 15, NULL, 60, 5, 'Face Pull', 'Pull the rope toward your face with high elbows, hold briefly, then release.', 'strength', 'Bahu belakang', 'Rear delts', 'Kabel', 'Cable', 'beginner', 'Berat ringan, fokus pada bahu belakang.', 'Go light and focus on the rear shoulders.', 4.0, '1. Tarik tali ke arah wajah dengan siku tinggi, tahan sejenak lalu lepas.
2. Berat ringan, fokus pada bahu belakang.', '1. Pull the rope toward your face with high elbows, hold briefly, then release.
2. Go light and focus on the rear shoulders.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-gym-chest', 'Gym - Dada', 'Dorongan berat untuk dada dan trisep.', 45, 'intermediate', FALSE, NOW(), 'Gym - Chest', 'Heavy pressing for chest and triceps.', 'gym', 'Dada, trisep', 'Chest, triceps')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-chest-bench-press', 'plan-gym-chest', 'Bench Press', 'Berbaring di bench, pegang barbel selebar bahu, turunkan ke dada lalu dorong ke atas.', 4, 8, NULL, 120, 1, 'Bench Press', 'Lie on the bench, grip the bar shoulder-width, lower it to your chest, then press up.', 'strength', 'Dada', 'Chest', 'Barbel', 'Barbell', 'intermediate', 'Jaga siku sekitar 45 derajat dan jangan angkat pinggul dari bench.', 'Keep elbows around 45 degrees and do not lift your hips off the bench.', 6.0, '1. Berbaring di bench, pegang barbel selebar bahu, turunkan ke dada lalu dorong ke atas.
2. Jaga siku sekitar 45 derajat dan jangan angkat pinggul dari bench.', '1. Lie on the bench, grip the bar shoulder-width, lower it to your chest, then press up.
2. Keep elbows around 45 degrees and do not lift your hips off the bench.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-chest-incline-db-press', 'plan-gym-chest', 'Incline Dumbbell Press', 'Atur bench 30-45 derajat, dorong dumbbell dari dada atas ke atas secara terkontrol.', 3, 10, NULL, 90, 2, 'Incline Dumbbell Press', 'Set the bench to 30-45 degrees and press the dumbbells from the upper chest with control.', 'strength', 'Dada atas', 'Upper chest', 'Dumbbell', 'Dumbbell', 'intermediate', 'Jangan sentuhkan dumbbell di atas; berhenti sebelum siku terkunci.', 'Do not bang the dumbbells together; stop before the elbows lock.', 6.0, '1. Atur bench 30-45 derajat, dorong dumbbell dari dada atas ke atas secara terkontrol.
2. Jangan sentuhkan dumbbell di atas; berhenti sebelum siku terkunci.', '1. Set the bench to 30-45 degrees and press the dumbbells from the upper chest with control.
2. Do not bang the dumbbells together; stop before the elbows lock.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-chest-chest-fly', 'plan-gym-chest', 'Chest Fly', 'Buka lengan lebar dengan siku sedikit menekuk, rapatkan kembali di depan dada.', 3, 12, NULL, 60, 3, 'Chest Fly', 'Open the arms wide with a slight elbow bend, then bring them together.', 'strength', 'Dada', 'Chest', 'Kabel', 'Cable', 'intermediate', 'Fokus pada otot dada, jangan kunci siku.', 'Focus on the chest and do not lock the elbows.', 5.0, '1. Buka lengan lebar dengan siku sedikit menekuk, rapatkan kembali di depan dada.
2. Fokus pada otot dada, jangan kunci siku.', '1. Open the arms wide with a slight elbow bend, then bring them together.
2. Focus on the chest and do not lock the elbows.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-chest-pushup', 'plan-gym-chest', 'Push Up', 'Tangan selebar bahu, tubuh lurus, turunkan dada lalu dorong kembali.', 3, 12, NULL, 60, 4, 'Push Up', 'Hands shoulder-width, body straight, lower the chest then press back up.', 'strength', 'Dada, trisep', 'Chest, triceps', 'Berat badan', 'Bodyweight', 'beginner', 'Lutut boleh menyentuh lantai bila belum kuat.', 'Knees may touch the floor if needed.', 8.0, '1. Tangan selebar bahu, tubuh lurus, turunkan dada lalu dorong kembali.
2. Lutut boleh menyentuh lantai bila belum kuat.', '1. Hands shoulder-width, body straight, lower the chest then press back up.
2. Knees may touch the floor if needed.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-chest-triceps-dip', 'plan-gym-chest', 'Triceps Dip', 'Pegang bangku, turunkan badan dengan siku ke belakang, lalu dorong naik.', 3, 10, NULL, 60, 5, 'Triceps Dip', 'Grip a bench, lower your body with elbows pointing back, then press up.', 'strength', 'Trisep', 'Triceps', 'Berat badan', 'Bodyweight', 'intermediate', 'Jangan turun terlalu dalam bila bahu terasa nyeri.', 'Do not go too deep if the shoulders hurt.', 5.0, '1. Pegang bangku, turunkan badan dengan siku ke belakang, lalu dorong naik.
2. Jangan turun terlalu dalam bila bahu terasa nyeri.', '1. Grip a bench, lower your body with elbows pointing back, then press up.
2. Do not go too deep if the shoulders hurt.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-gym-glutes', 'Gym - Bokong & Hamstring', 'Fokus pinggul dan kaki belakang.', 45, 'intermediate', FALSE, NOW(), 'Gym - Glutes & Hamstrings', 'Focused on hips and the posterior chain.', 'gym', 'Bokong, hamstring', 'Glutes, hamstrings')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-glutes-hip-thrust', 'plan-gym-glutes', 'Hip Thrust', 'Sandarkan punggung di bench, dorong pinggul ke atas dengan beban, tahan lalu turun.', 4, 10, NULL, 90, 1, 'Hip Thrust', 'Rest your back on a bench, drive the hips up with weight, hold, then lower.', 'strength', 'Bokong', 'Glutes', 'Barbel', 'Barbell', 'intermediate', 'Tekan tumit dan kencangkan bokong di atas.', 'Drive through the heels and squeeze the glutes at the top.', 6.0, '1. Sandarkan punggung di bench, dorong pinggul ke atas dengan beban, tahan lalu turun.
2. Tekan tumit dan kencangkan bokong di atas.', '1. Rest your back on a bench, drive the hips up with weight, hold, then lower.
2. Drive through the heels and squeeze the glutes at the top.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-glutes-romanian-deadlift', 'plan-gym-glutes', 'Romanian Deadlift', 'Pegang barbel, dorong pinggul ke belakang sambil menurunkan beban, lalu berdiri.', 3, 10, NULL, 90, 2, 'Romanian Deadlift', 'Hold the bar, hinge the hips back as you lower it, then stand tall.', 'strength', 'Hamstring, bokong', 'Hamstrings, glutes', 'Barbel', 'Barbell', 'intermediate', 'Punggung netral dan rasakan tarikan di hamstring.', 'Keep a neutral back and feel the hamstring stretch.', 6.0, '1. Pegang barbel, dorong pinggul ke belakang sambil menurunkan beban, lalu berdiri.
2. Punggung netral dan rasakan tarikan di hamstring.', '1. Hold the bar, hinge the hips back as you lower it, then stand tall.
2. Keep a neutral back and feel the hamstring stretch.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-glutes-walking-lunge', 'plan-gym-glutes', 'Walking Lunge', 'Melangkah ke depan, turunkan lutut belakang mendekati lantai, lalu bergantian.', 3, 10, NULL, 60, 3, 'Walking Lunge', 'Step forward, lower the back knee toward the floor, then alternate.', 'strength', 'Paha depan, bokong', 'Quads, glutes', 'Berat badan', 'Bodyweight', 'beginner', 'Jaga badan tegak dan lutut depan tetap stabil.', 'Stay upright and keep the front knee stable.', 5.0, '1. Melangkah ke depan, turunkan lutut belakang mendekati lantai, lalu bergantian.
2. Jaga badan tegak dan lutut depan tetap stabil.', '1. Step forward, lower the back knee toward the floor, then alternate.
2. Stay upright and keep the front knee stable.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-glutes-seated-leg-curl', 'plan-gym-glutes', 'Seated Leg Curl', 'Tekuk lutut menarik beban mesin, lalu kembali perlahan.', 3, 12, NULL, 60, 4, 'Seated Leg Curl', 'Curl the machine weight with your legs, then return slowly.', 'strength', 'Hamstring', 'Hamstrings', 'Mesin', 'Machine', 'beginner', 'Jangan mengangkat pinggul dari kursi.', 'Do not lift the hips off the seat.', 4.0, '1. Tekuk lutut menarik beban mesin, lalu kembali perlahan.
2. Jangan mengangkat pinggul dari kursi.', '1. Curl the machine weight with your legs, then return slowly.
2. Do not lift the hips off the seat.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-glutes-calf-raise', 'plan-gym-glutes', 'Calf Raise', 'Angkat tumit setinggi mungkin, tahan sebentar, lalu turunkan perlahan.', 4, 15, NULL, 45, 5, 'Calf Raise', 'Raise the heels as high as possible, hold briefly, then lower slowly.', 'strength', 'Betis', 'Calves', 'Berat badan', 'Bodyweight', 'beginner', 'Gerakan penuh dari bawah sampai atas.', 'Use the full range from bottom to top.', 4.0, '1. Angkat tumit setinggi mungkin, tahan sebentar, lalu turunkan perlahan.
2. Gerakan penuh dari bawah sampai atas.', '1. Raise the heels as high as possible, hold briefly, then lower slowly.
2. Use the full range from bottom to top.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-gym-shoulders', 'Gym - Bahu & Lengan', 'Bahu, bisep, dan trisep dalam satu sesi.', 40, 'intermediate', FALSE, NOW(), 'Gym - Shoulders & Arms', 'Shoulders, biceps, and triceps in one session.', 'gym', 'Bahu, lengan', 'Shoulders, arms')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-shoulders-shoulder-press', 'plan-gym-shoulders', 'Shoulder Press', 'Duduk tegak, dorong beban ke atas sampai lengan hampir lurus, turunkan perlahan.', 3, 10, NULL, 90, 1, 'Shoulder Press', 'Sit tall, press the weight overhead until the arms are nearly straight, then lower slowly.', 'strength', 'Bahu', 'Shoulders', 'Dumbbell', 'Dumbbell', 'intermediate', 'Rentangkan dada dan hindari mengayun punggung.', 'Open the chest and avoid arching your back.', 5.0, '1. Duduk tegak, dorong beban ke atas sampai lengan hampir lurus, turunkan perlahan.
2. Rentangkan dada dan hindari mengayun punggung.', '1. Sit tall, press the weight overhead until the arms are nearly straight, then lower slowly.
2. Open the chest and avoid arching your back.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-shoulders-lateral-raise', 'plan-gym-shoulders', 'Lateral Raise', 'Angkat dumbbell ke samping sampai setinggi bahu, turunkan dengan lambat.', 4, 15, NULL, 60, 2, 'Lateral Raise', 'Raise the dumbbells to shoulder height at the sides, then lower slowly.', 'strength', 'Bahu samping', 'Side delts', 'Dumbbell', 'Dumbbell', 'beginner', 'Pakai beban ringan dan hindari mengangkat bahu.', 'Use light weight and avoid shrugging.', 4.0, '1. Angkat dumbbell ke samping sampai setinggi bahu, turunkan dengan lambat.
2. Pakai beban ringan dan hindari mengangkat bahu.', '1. Raise the dumbbells to shoulder height at the sides, then lower slowly.
2. Use light weight and avoid shrugging.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-shoulders-hammer-curl', 'plan-gym-shoulders', 'Hammer Curl', 'Tekuk siku dengan telapak menghadap dalam, lalu turunkan perlahan.', 3, 12, NULL, 60, 3, 'Hammer Curl', 'Curl with palms facing in, then lower slowly.', 'strength', 'Bisep', 'Biceps', 'Dumbbell', 'Dumbbell', 'beginner', 'Siku diam di samping tubuh.', 'Keep the elbows still at your sides.', 4.0, '1. Tekuk siku dengan telapak menghadap dalam, lalu turunkan perlahan.
2. Siku diam di samping tubuh.', '1. Curl with palms facing in, then lower slowly.
2. Keep the elbows still at your sides.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-shoulders-overhead-triceps', 'plan-gym-shoulders', 'Overhead Triceps Extension', 'Angkat dumbbell di atas kepala, tekuk siku ke belakang, lalu luruskan.', 3, 12, NULL, 60, 4, 'Overhead Triceps Extension', 'Raise the dumbbell overhead, bend the elbows back, then straighten.', 'strength', 'Trisep', 'Triceps', 'Dumbbell', 'Dumbbell', 'beginner', 'Jaga siku dekat telinga.', 'Keep the elbows close to your ears.', 4.0, '1. Angkat dumbbell di atas kepala, tekuk siku ke belakang, lalu luruskan.
2. Jaga siku dekat telinga.', '1. Raise the dumbbell overhead, bend the elbows back, then straighten.
2. Keep the elbows close to your ears.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-gym-shoulders-face-pull', 'plan-gym-shoulders', 'Face Pull', 'Tarik tali ke arah wajah dengan siku tinggi, tahan sejenak lalu lepas.', 3, 15, NULL, 60, 5, 'Face Pull', 'Pull the rope toward your face with high elbows, hold briefly, then release.', 'strength', 'Bahu belakang', 'Rear delts', 'Kabel', 'Cable', 'beginner', 'Berat ringan, fokus pada bahu belakang.', 'Go light and focus on the rear shoulders.', 4.0, '1. Tarik tali ke arah wajah dengan siku tinggi, tahan sejenak lalu lepas.
2. Berat ringan, fokus pada bahu belakang.', '1. Pull the rope toward your face with high elbows, hold briefly, then release.
2. Go light and focus on the rear shoulders.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-fitness-bootcamp', 'Fitness - Bootcamp', 'Kombinasi kekuatan dan kardio ala bootcamp.', 30, 'intermediate', FALSE, NOW(), 'Fitness - Bootcamp', 'A bootcamp mix of strength and cardio.', 'fitness', 'Seluruh tubuh', 'Full body')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-bootcamp-jumping-jack', 'plan-fitness-bootcamp', 'Jumping Jack', 'Lompat sambil membuka kaki dan mengangkat tangan, lalu kembali.', 3, 1, 45, 15, 1, 'Jumping Jack', 'Jump the feet out while raising the arms, then return.', 'cardio', 'Kardiovaskular', 'Cardiovascular', 'Berat badan', 'Bodyweight', 'beginner', 'Gerakan ringan dan mendarat di ujung kaki.', 'Stay light and land on the balls of your feet.', 8.0, '1. Lompat sambil membuka kaki dan mengangkat tangan, lalu kembali.
2. Gerakan ringan dan mendarat di ujung kaki.', '1. Jump the feet out while raising the arms, then return.
2. Stay light and land on the balls of your feet.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-bootcamp-air-squat', 'plan-fitness-bootcamp', 'Squat Berat Badan', 'Berdiri selebar bahu, duduk ke bawah lalu berdiri dengan dada tegak.', 3, 15, NULL, 30, 2, 'Air Squat', 'Stand shoulder-width, sit down and stand up with your chest up.', 'strength', 'Paha depan, bokong', 'Quads, glutes', 'Berat badan', 'Bodyweight', 'beginner', 'Lutut mengikuti arah ujung kaki.', 'Knees follow the toes.', 5.0, '1. Berdiri selebar bahu, duduk ke bawah lalu berdiri dengan dada tegak.
2. Lutut mengikuti arah ujung kaki.', '1. Stand shoulder-width, sit down and stand up with your chest up.
2. Knees follow the toes.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-bootcamp-pushup', 'plan-fitness-bootcamp', 'Push Up', 'Tangan selebar bahu, tubuh lurus, turunkan dada lalu dorong kembali.', 3, 12, NULL, 30, 3, 'Push Up', 'Hands shoulder-width, body straight, lower the chest then press back up.', 'strength', 'Dada, trisep', 'Chest, triceps', 'Berat badan', 'Bodyweight', 'beginner', 'Lutut boleh menyentuh lantai bila belum kuat.', 'Knees may touch the floor if needed.', 8.0, '1. Tangan selebar bahu, tubuh lurus, turunkan dada lalu dorong kembali.
2. Lutut boleh menyentuh lantai bila belum kuat.', '1. Hands shoulder-width, body straight, lower the chest then press back up.
2. Knees may touch the floor if needed.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-bootcamp-mountain-climber', 'plan-fitness-bootcamp', 'Mountain Climber', 'Posisi plank, tarik lutut bergantian ke dada dengan cepat.', 3, 1, 40, 20, 4, 'Mountain Climber', 'From a plank, drive the knees to the chest alternately and quickly.', 'hiit', 'Inti tubuh, kardiovaskular', 'Core, cardiovascular', 'Berat badan', 'Bodyweight', 'intermediate', 'Punggung rata dan pinggul rendah.', 'Keep the back flat and hips low.', 8.0, '1. Posisi plank, tarik lutut bergantian ke dada dengan cepat.
2. Punggung rata dan pinggul rendah.', '1. From a plank, drive the knees to the chest alternately and quickly.
2. Keep the back flat and hips low.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-bootcamp-burpee', 'plan-fitness-bootcamp', 'Burpee', 'Jongkok, lompat ke plank, push up, lompat kembali, lalu lompat ke atas.', 3, 10, NULL, 30, 5, 'Burpee', 'Squat, jump to a plank, push up, jump back in, then jump up.', 'hiit', 'Seluruh tubuh', 'Full body', 'Berat badan', 'Bodyweight', 'intermediate', 'Utamakan formasi aman daripada kecepatan.', 'Prioritize safe form over speed.', 10.0, '1. Jongkok, lompat ke plank, push up, lompat kembali, lalu lompat ke atas.
2. Utamakan formasi aman daripada kecepatan.', '1. Squat, jump to a plank, push up, jump back in, then jump up.
2. Prioritize safe form over speed.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-bootcamp-cool-walk', 'plan-fitness-bootcamp', 'Pendinginan Berjalan', 'Berjalan santai untuk menurunkan detak jantung setelah sesi.', 1, 1, 300, 0, 6, 'Cool-down Walk', 'Walk easily to bring the heart rate down after the session.', 'cardio', 'Kardiovaskular', 'Cardiovascular', 'Berat badan', 'Bodyweight', 'beginner', 'Napas dalam dan rileks.', 'Breathe deeply and relax.', 3.0, '1. Berjalan santai untuk menurunkan detak jantung setelah sesi.
2. Napas dalam dan rileks.', '1. Walk easily to bring the heart rate down after the session.
2. Breathe deeply and relax.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-fitness-endurance', 'Fitness - Daya Tahan', 'Latihan terus-menerus untuk daya tahan jantung.', 30, 'beginner', FALSE, NOW(), 'Fitness - Endurance', 'Steady work for cardiovascular endurance.', 'fitness', 'Kardiovaskular', 'Cardiovascular')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-endurance-jog-in-place', 'plan-fitness-endurance', 'Jogging di Tempat', 'Jogging ringan di tempat dengan ritme stabil dan napas teratur.', 3, 1, 120, 30, 1, 'Jogging in Place', 'Jog lightly in place with a steady rhythm and steady breathing.', 'cardio', 'Kardiovaskular', 'Cardiovascular', 'Berat badan', 'Bodyweight', 'beginner', 'Lengan ikut bergerak santai.', 'Let the arms swing naturally.', 6.0, '1. Jogging ringan di tempat dengan ritme stabil dan napas teratur.
2. Lengan ikut bergerak santai.', '1. Jog lightly in place with a steady rhythm and steady breathing.
2. Let the arms swing naturally.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-endurance-high-knees', 'plan-fitness-endurance', 'High Knees', 'Berlari di tempat sambil mengangkat lutut setinggi pinggul.', 3, 1, 40, 20, 2, 'High Knees', 'Run in place while raising the knees to hip height.', 'cardio', 'Kardiovaskular', 'Cardiovascular', 'Berat badan', 'Bodyweight', 'beginner', 'Jaga tubuh tegak dan ritme cepat.', 'Stay tall and keep a fast rhythm.', 8.0, '1. Berlari di tempat sambil mengangkat lutut setinggi pinggul.
2. Jaga tubuh tegak dan ritme cepat.', '1. Run in place while raising the knees to hip height.
2. Stay tall and keep a fast rhythm.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-endurance-skater', 'plan-fitness-endurance', 'Skater', 'Lompat ke samping bergantian seperti pemain skate, mendarat satu kaki.', 3, 30, NULL, 20, 3, 'Skater', 'Hop side to side like a skater, landing on one foot.', 'cardio', 'Kaki, kardiovaskular', 'Legs, cardiovascular', 'Berat badan', 'Bodyweight', 'intermediate', 'Tahan keseimbangan sebentar setiap pendaratan.', 'Hold balance briefly on each landing.', 8.0, '1. Lompat ke samping bergantian seperti pemain skate, mendarat satu kaki.
2. Tahan keseimbangan sebentar setiap pendaratan.', '1. Hop side to side like a skater, landing on one foot.
2. Hold balance briefly on each landing.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-endurance-jump-squat', 'plan-fitness-endurance', 'Squat Jump', 'Squat lalu lompat ke atas, mendarat lembut dengan lutut menekuk.', 3, 12, NULL, 30, 4, 'Squat Jump', 'Squat, jump up, and land softly with bent knees.', 'hiit', 'Paha depan, bokong', 'Quads, glutes', 'Berat badan', 'Bodyweight', 'intermediate', 'Mendarat dengan lutut sedikit menekuk.', 'Land with softly bent knees.', 8.0, '1. Squat lalu lompat ke atas, mendarat lembut dengan lutut menekuk.
2. Mendarat dengan lutut sedikit menekuk.', '1. Squat, jump up, and land softly with bent knees.
2. Land with softly bent knees.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-endurance-cool-walk', 'plan-fitness-endurance', 'Pendinginan Berjalan', 'Berjalan santai untuk menurunkan detak jantung setelah sesi.', 1, 1, 300, 0, 5, 'Cool-down Walk', 'Walk easily to bring the heart rate down after the session.', 'cardio', 'Kardiovaskular', 'Cardiovascular', 'Berat badan', 'Bodyweight', 'beginner', 'Napas dalam dan rileks.', 'Breathe deeply and relax.', 3.0, '1. Berjalan santai untuk menurunkan detak jantung setelah sesi.
2. Napas dalam dan rileks.', '1. Walk easily to bring the heart rate down after the session.
2. Breathe deeply and relax.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-fitness-core-cardio', 'Fitness - Inti & Kardio', 'Inti tubuh aktif dengan denyut yang tetap naik.', 20, 'intermediate', FALSE, NOW(), 'Fitness - Core & Cardio', 'Active core work that keeps the heart rate up.', 'fitness', 'Inti tubuh, kardio', 'Core, cardio')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-core-cardio-mountain-climber', 'plan-fitness-core-cardio', 'Mountain Climber', 'Posisi plank, tarik lutut bergantian ke dada dengan cepat.', 3, 1, 40, 20, 1, 'Mountain Climber', 'From a plank, drive the knees to the chest alternately and quickly.', 'hiit', 'Inti tubuh, kardiovaskular', 'Core, cardiovascular', 'Berat badan', 'Bodyweight', 'intermediate', 'Punggung rata dan pinggul rendah.', 'Keep the back flat and hips low.', 8.0, '1. Posisi plank, tarik lutut bergantian ke dada dengan cepat.
2. Punggung rata dan pinggul rendah.', '1. From a plank, drive the knees to the chest alternately and quickly.
2. Keep the back flat and hips low.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-core-cardio-plank-jack', 'plan-fitness-core-cardio', 'Plank Jack', 'Dari plank, buka dan tutup kaki seperti jumping jack.', 3, 1, 30, 20, 2, 'Plank Jack', 'From a plank, jump the feet out and in like a jumping jack.', 'core', 'Inti tubuh', 'Core', 'Berat badan', 'Bodyweight', 'intermediate', 'Pinggul stabil, jangan naik-turun.', 'Keep the hips stable, not bouncing.', 6.0, '1. Dari plank, buka dan tutup kaki seperti jumping jack.
2. Pinggul stabil, jangan naik-turun.', '1. From a plank, jump the feet out and in like a jumping jack.
2. Keep the hips stable, not bouncing.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-core-cardio-bicycle-crunch', 'plan-fitness-core-cardio', 'Bicycle Crunch', 'Berbaring, bawa siku ke lutut berlawanan sambil kaki bergerak seperti sepeda.', 3, 20, NULL, 20, 3, 'Bicycle Crunch', 'Lie down, bring the elbow to the opposite knee while the legs cycle.', 'core', 'Perut, otot samping', 'Abs, obliques', 'Berat badan', 'Bodyweight', 'beginner', 'Gerakan lambat lebih efektif daripada cepat.', 'Slow movement beats speed.', 5.0, '1. Berbaring, bawa siku ke lutut berlawanan sambil kaki bergerak seperti sepeda.
2. Gerakan lambat lebih efektif daripada cepat.', '1. Lie down, bring the elbow to the opposite knee while the legs cycle.
2. Slow movement beats speed.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-core-cardio-bear-crawl', 'plan-fitness-core-cardio', 'Bear Crawl', 'Merangkak dengan lutut sedikit terangkat, bergerak maju mundur.', 3, 1, 30, 30, 4, 'Bear Crawl', 'Crawl with the knees slightly off the floor, moving forward and back.', 'hiit', 'Inti tubuh, seluruh tubuh', 'Core, full body', 'Berat badan', 'Bodyweight', 'intermediate', 'Punggung rata dan langkah kecil.', 'Keep a flat back and take small steps.', 7.0, '1. Merangkak dengan lutut sedikit terangkat, bergerak maju mundur.
2. Punggung rata dan langkah kecil.', '1. Crawl with the knees slightly off the floor, moving forward and back.
2. Keep a flat back and take small steps.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-core-cardio-plank-shoulder-tap', 'plan-fitness-core-cardio', 'Plank Shoulder Tap', 'Posisi plank tinggi, ketuk bahu kiri dan kanan bergantian.', 3, 1, 30, 20, 5, 'Plank Shoulder Tap', 'High plank position; tap the opposite shoulder alternately.', 'core', 'Inti tubuh', 'Core', 'Berat badan', 'Bodyweight', 'intermediate', 'Minimalkan goyangan pinggul.', 'Minimize hip sway.', 5.0, '1. Posisi plank tinggi, ketuk bahu kiri dan kanan bergantian.
2. Minimalkan goyangan pinggul.', '1. High plank position; tap the opposite shoulder alternately.
2. Minimize hip sway.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-fitness-power', 'Fitness - Power', 'Latihan ledakan untuk tenaga maksimal.', 20, 'advanced', FALSE, NOW(), 'Fitness - Power', 'Explosive training for maximal power.', 'fitness', 'Ledakan otot', 'Explosive power')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-power-box-jump', 'plan-fitness-power', 'Box Jump', 'Lompat ke atas box dengan dua kaki, mendarat lembut, lalu turun.', 3, 10, NULL, 45, 1, 'Box Jump', 'Jump onto the box with both feet, land softly, then step down.', 'hiit', 'Kaki, kardiovaskular', 'Legs, cardiovascular', 'Box', 'Box', 'intermediate', 'Mulai dengan box rendah.', 'Start with a low box.', 9.0, '1. Lompat ke atas box dengan dua kaki, mendarat lembut, lalu turun.
2. Mulai dengan box rendah.', '1. Jump onto the box with both feet, land softly, then step down.
2. Start with a low box.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-power-jump-squat', 'plan-fitness-power', 'Squat Jump', 'Squat lalu lompat ke atas, mendarat lembut dengan lutut menekuk.', 3, 12, NULL, 30, 2, 'Squat Jump', 'Squat, jump up, and land softly with bent knees.', 'hiit', 'Paha depan, bokong', 'Quads, glutes', 'Berat badan', 'Bodyweight', 'intermediate', 'Mendarat dengan lutut sedikit menekuk.', 'Land with softly bent knees.', 8.0, '1. Squat lalu lompat ke atas, mendarat lembut dengan lutut menekuk.
2. Mendarat dengan lutut sedikit menekuk.', '1. Squat, jump up, and land softly with bent knees.
2. Land with softly bent knees.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-power-burpee', 'plan-fitness-power', 'Burpee', 'Jongkok, lompat ke plank, push up, lompat kembali, lalu lompat ke atas.', 3, 10, NULL, 30, 3, 'Burpee', 'Squat, jump to a plank, push up, jump back in, then jump up.', 'hiit', 'Seluruh tubuh', 'Full body', 'Berat badan', 'Bodyweight', 'intermediate', 'Utamakan formasi aman daripada kecepatan.', 'Prioritize safe form over speed.', 10.0, '1. Jongkok, lompat ke plank, push up, lompat kembali, lalu lompat ke atas.
2. Utamakan formasi aman daripada kecepatan.', '1. Squat, jump to a plank, push up, jump back in, then jump up.
2. Prioritize safe form over speed.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-fitness-power-high-knees', 'plan-fitness-power', 'High Knees', 'Berlari di tempat sambil mengangkat lutut setinggi pinggul.', 3, 1, 40, 20, 4, 'High Knees', 'Run in place while raising the knees to hip height.', 'cardio', 'Kardiovaskular', 'Cardiovascular', 'Berat badan', 'Bodyweight', 'beginner', 'Jaga tubuh tegak dan ritme cepat.', 'Stay tall and keep a fast rhythm.', 8.0, '1. Berlari di tempat sambil mengangkat lutut setinggi pinggul.
2. Jaga tubuh tegak dan ritme cepat.', '1. Run in place while raising the knees to hip height.
2. Stay tall and keep a fast rhythm.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-workout-evening', 'Latihan Fisik - Malam', 'Sesi ringan untuk menutup hari.', 15, 'beginner', FALSE, NOW(), 'Workout - Evening', 'A light session to close the day.', 'workout', 'Pemulihan ringan', 'Light recovery')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-evening-cat-cow', 'plan-workout-evening', 'Cat Cow', 'Merangkak, lengkungkan punggung bergantian naik dan turun dengan napas.', 2, 10, NULL, 15, 1, 'Cat Cow', 'On all fours, alternate rounding and arching the back with your breath.', 'mobility', 'Punggung', 'Spine', 'Matras', 'Mat', 'beginner', 'Gerakan mengikuti napas perlahan.', 'Move slowly with your breath.', 2.5, '1. Merangkak, lengkungkan punggung bergantian naik dan turun dengan napas.
2. Gerakan mengikuti napas perlahan.', '1. On all fours, alternate rounding and arching the back with your breath.
2. Move slowly with your breath.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-evening-air-squat', 'plan-workout-evening', 'Squat Berat Badan', 'Berdiri selebar bahu, duduk ke bawah lalu berdiri dengan dada tegak.', 3, 15, NULL, 30, 2, 'Air Squat', 'Stand shoulder-width, sit down and stand up with your chest up.', 'strength', 'Paha depan, bokong', 'Quads, glutes', 'Berat badan', 'Bodyweight', 'beginner', 'Lutut mengikuti arah ujung kaki.', 'Knees follow the toes.', 5.0, '1. Berdiri selebar bahu, duduk ke bawah lalu berdiri dengan dada tegak.
2. Lutut mengikuti arah ujung kaki.', '1. Stand shoulder-width, sit down and stand up with your chest up.
2. Knees follow the toes.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-evening-pushup', 'plan-workout-evening', 'Push Up', 'Tangan selebar bahu, tubuh lurus, turunkan dada lalu dorong kembali.', 3, 10, NULL, 30, 3, 'Push Up', 'Hands shoulder-width, body straight, lower the chest then press back up.', 'strength', 'Dada, trisep', 'Chest, triceps', 'Berat badan', 'Bodyweight', 'beginner', 'Lutut boleh menyentuh lantai bila belum kuat.', 'Knees may touch the floor if needed.', 8.0, '1. Tangan selebar bahu, tubuh lurus, turunkan dada lalu dorong kembali.
2. Lutut boleh menyentuh lantai bila belum kuat.', '1. Hands shoulder-width, body straight, lower the chest then press back up.
2. Knees may touch the floor if needed.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-evening-plank', 'plan-workout-evening', 'Plank', 'Topang siku dan ujung kaki, tubuh lurus, tahan posisi.', 3, 1, 30, 30, 4, 'Plank', 'Support on the elbows and toes, body straight, and hold.', 'core', 'Inti tubuh', 'Core', 'Berat badan', 'Bodyweight', 'beginner', 'Kencangkan perut dan jangan menurunkan pinggul.', 'Brace the abs and do not let the hips sag.', 3.8, '1. Topang siku dan ujung kaki, tubuh lurus, tahan posisi.
2. Kencangkan perut dan jangan menurunkan pinggul.', '1. Support on the elbows and toes, body straight, and hold.
2. Brace the abs and do not let the hips sag.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-evening-box-breathing', 'plan-workout-evening', 'Napas Kotak', 'Tarik napas 4 detik, tahan 4, buang 4, tahan 4. Ulangi.', 2, 1, 60, 15, 5, 'Box Breathing', 'Inhale 4 seconds, hold 4, exhale 4, hold 4. Repeat.', 'mobility', 'Pernapasan', 'Breathing', 'Berat badan', 'Bodyweight', 'beginner', 'Duduk nyaman dan lepaskan bahu.', 'Sit comfortably and relax the shoulders.', 1.5, '1. Tarik napas 4 detik, tahan 4, buang 4, tahan 4.
2. Ulangi.
3. Duduk nyaman dan lepaskan bahu.', '1. Inhale 4 seconds, hold 4, exhale 4, hold 4.
2. Repeat.
3. Sit comfortably and relax the shoulders.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-workout-strength', 'Latihan Fisik - Kekuatan Tanpa Alat', 'Kekuatan seluruh tubuh dengan berat badan sendiri.', 25, 'intermediate', FALSE, NOW(), 'Workout - Bodyweight Strength', 'Full-body strength using only your body weight.', 'workout', 'Kekuatan seluruh tubuh', 'Full-body strength')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-strength-wall-sit', 'plan-workout-strength', 'Wall Sit', 'Punggung menempel dinding, lutut 90 derajat, tahan posisi.', 3, 1, 30, 30, 1, 'Wall Sit', 'Back against the wall, knees at 90 degrees, and hold.', 'strength', 'Paha depan', 'Quads', 'Berat badan', 'Bodyweight', 'beginner', 'Berat di tumit dan lutut di atas pergelangan kaki.', 'Weight in the heels and knees over the ankles.', 4.0, '1. Punggung menempel dinding, lutut 90 derajat, tahan posisi.
2. Berat di tumit dan lutut di atas pergelangan kaki.', '1. Back against the wall, knees at 90 degrees, and hold.
2. Weight in the heels and knees over the ankles.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-strength-reverse-lunge', 'plan-workout-strength', 'Reverse Lunge', 'Langkah ke belakang, turunkan lutut, lalu kembali ke posisi berdiri.', 3, 12, NULL, 30, 2, 'Reverse Lunge', 'Step back, lower the knee, then return to standing.', 'strength', 'Paha depan, bokong', 'Quads, glutes', 'Berat badan', 'Bodyweight', 'beginner', 'Lutut depan stabil di atas kaki.', 'Keep the front knee stable over the foot.', 5.0, '1. Langkah ke belakang, turunkan lutut, lalu kembali ke posisi berdiri.
2. Lutut depan stabil di atas kaki.', '1. Step back, lower the knee, then return to standing.
2. Keep the front knee stable over the foot.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-strength-pushup', 'plan-workout-strength', 'Push Up', 'Tangan selebar bahu, tubuh lurus, turunkan dada lalu dorong kembali.', 3, 12, NULL, 30, 3, 'Push Up', 'Hands shoulder-width, body straight, lower the chest then press back up.', 'strength', 'Dada, trisep', 'Chest, triceps', 'Berat badan', 'Bodyweight', 'beginner', 'Lutut boleh menyentuh lantai bila belum kuat.', 'Knees may touch the floor if needed.', 8.0, '1. Tangan selebar bahu, tubuh lurus, turunkan dada lalu dorong kembali.
2. Lutut boleh menyentuh lantai bila belum kuat.', '1. Hands shoulder-width, body straight, lower the chest then press back up.
2. Knees may touch the floor if needed.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-strength-side-plank', 'plan-workout-strength', 'Side Plank', 'Berbaring menyamping, angkat pinggul, tahan dengan siku.', 3, 1, 30, 30, 4, 'Side Plank', 'Lie on your side, lift the hips, and hold on the elbow.', 'core', 'Otot samping', 'Obliques', 'Berat badan', 'Bodyweight', 'intermediate', 'Tubuh lurus dari kepala sampai kaki.', 'Keep a straight line from head to feet.', 4.0, '1. Berbaring menyamping, angkat pinggul, tahan dengan siku.
2. Tubuh lurus dari kepala sampai kaki.', '1. Lie on your side, lift the hips, and hold on the elbow.
2. Keep a straight line from head to feet.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-workout-stretch', 'Latihan Fisik - Peregangan', 'Mobilitas dan pernapasan untuk pemulihan.', 15, 'beginner', FALSE, NOW(), 'Workout - Stretch', 'Mobility and breathing for recovery.', 'workout', 'Mobilitas', 'Mobility')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-stretch-cat-cow', 'plan-workout-stretch', 'Cat Cow', 'Merangkak, lengkungkan punggung bergantian naik dan turun dengan napas.', 2, 10, NULL, 15, 1, 'Cat Cow', 'On all fours, alternate rounding and arching the back with your breath.', 'mobility', 'Punggung', 'Spine', 'Matras', 'Mat', 'beginner', 'Gerakan mengikuti napas perlahan.', 'Move slowly with your breath.', 2.5, '1. Merangkak, lengkungkan punggung bergantian naik dan turun dengan napas.
2. Gerakan mengikuti napas perlahan.', '1. On all fours, alternate rounding and arching the back with your breath.
2. Move slowly with your breath.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-stretch-hip-opener', 'plan-workout-stretch', 'Pembuka Pinggul', 'Lunge rendah, dorong pinggul ke depan, tahan posisi.', 2, 1, 30, 15, 2, 'Hip Opener', 'Low lunge, push the hips forward, and hold.', 'mobility', 'Pinggul', 'Hips', 'Matras', 'Mat', 'beginner', 'Jangan sampai lutut belakang nyeri.', 'Stop if the back knee hurts.', 2.5, '1. Lunge rendah, dorong pinggul ke depan, tahan posisi.
2. Jangan sampai lutut belakang nyeri.', '1. Low lunge, push the hips forward, and hold.
2. Stop if the back knee hurts.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-stretch-hamstring-stretch', 'plan-workout-stretch', 'Peregangan Hamstring', 'Duduk dengan satu kaki lurus, raih ujung kaki dengan punggung tegak.', 2, 1, 30, 15, 3, 'Hamstring Stretch', 'Sit with one leg straight and reach toward the foot with a flat back.', 'mobility', 'Hamstring', 'Hamstrings', 'Matras', 'Mat', 'beginner', 'Tahan 20-30 detik tanpa memantul.', 'Hold 20-30 seconds without bouncing.', 2.5, '1. Duduk dengan satu kaki lurus, raih ujung kaki dengan punggung tegak.
2. Tahan 20-30 detik tanpa memantul.', '1. Sit with one leg straight and reach toward the foot with a flat back.
2. Hold 20-30 seconds without bouncing.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-stretch-shoulder-mobility', 'plan-workout-stretch', 'Mobilitas Bahu', 'Putar lengan besar perlahan ke depan dan belakang, jaga bahu rileks.', 2, 10, NULL, 15, 4, 'Shoulder Mobility', 'Circle the arms slowly forward and back with relaxed shoulders.', 'mobility', 'Bahu', 'Shoulders', 'Berat badan', 'Bodyweight', 'beginner', 'Lingkaran kecil dulu, lalu makin besar.', 'Start with small circles, then grow them.', 2.5, '1. Putar lengan besar perlahan ke depan dan belakang, jaga bahu rileks.
2. Lingkaran kecil dulu, lalu makin besar.', '1. Circle the arms slowly forward and back with relaxed shoulders.
2. Start with small circles, then grow them.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-stretch-box-breathing', 'plan-workout-stretch', 'Napas Kotak', 'Tarik napas 4 detik, tahan 4, buang 4, tahan 4. Ulangi.', 2, 1, 60, 15, 5, 'Box Breathing', 'Inhale 4 seconds, hold 4, exhale 4, hold 4. Repeat.', 'mobility', 'Pernapasan', 'Breathing', 'Berat badan', 'Bodyweight', 'beginner', 'Duduk nyaman dan lepaskan bahu.', 'Sit comfortably and relax the shoulders.', 1.5, '1. Tarik napas 4 detik, tahan 4, buang 4, tahan 4.
2. Ulangi.
3. Duduk nyaman dan lepaskan bahu.', '1. Inhale 4 seconds, hold 4, exhale 4, hold 4.
2. Repeat.
3. Sit comfortably and relax the shoulders.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_plans (id, title, description, duration_minutes, level, is_featured, created_at, title_en, description_en, category, focus, focus_en)
VALUES ('plan-workout-full', 'Latihan Fisik - Seluruh Tubuh', 'Lima gerakan untuk seluruh tubuh.', 25, 'beginner', FALSE, NOW(), 'Workout - Full Body', 'Five movements for the whole body.', 'workout', 'Seluruh tubuh', 'Full body')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes, level = EXCLUDED.level,
    is_featured = EXCLUDED.is_featured, title_en = EXCLUDED.title_en,
    description_en = EXCLUDED.description_en, category = EXCLUDED.category,
    focus = EXCLUDED.focus, focus_en = EXCLUDED.focus_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-full-inchworm', 'plan-workout-full', 'Inchworm', 'Bungkukkan badan, jalan tangan ke posisi plank, lalu kembali berdiri.', 3, 8, NULL, 30, 1, 'Inchworm', 'Hinge down, walk the hands to a plank, then walk back up.', 'strength', 'Seluruh tubuh', 'Full body', 'Berat badan', 'Bodyweight', 'beginner', 'Lutut boleh sedikit menekuk.', 'The knees may bend slightly.', 5.0, '1. Bungkukkan badan, jalan tangan ke posisi plank, lalu kembali berdiri.
2. Lutut boleh sedikit menekuk.', '1. Hinge down, walk the hands to a plank, then walk back up.
2. The knees may bend slightly.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-full-air-squat', 'plan-workout-full', 'Squat Berat Badan', 'Berdiri selebar bahu, duduk ke bawah lalu berdiri dengan dada tegak.', 3, 15, NULL, 30, 2, 'Air Squat', 'Stand shoulder-width, sit down and stand up with your chest up.', 'strength', 'Paha depan, bokong', 'Quads, glutes', 'Berat badan', 'Bodyweight', 'beginner', 'Lutut mengikuti arah ujung kaki.', 'Knees follow the toes.', 5.0, '1. Berdiri selebar bahu, duduk ke bawah lalu berdiri dengan dada tegak.
2. Lutut mengikuti arah ujung kaki.', '1. Stand shoulder-width, sit down and stand up with your chest up.
2. Knees follow the toes.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-full-pushup', 'plan-workout-full', 'Push Up', 'Tangan selebar bahu, tubuh lurus, turunkan dada lalu dorong kembali.', 3, 10, NULL, 30, 3, 'Push Up', 'Hands shoulder-width, body straight, lower the chest then press back up.', 'strength', 'Dada, trisep', 'Chest, triceps', 'Berat badan', 'Bodyweight', 'beginner', 'Lutut boleh menyentuh lantai bila belum kuat.', 'Knees may touch the floor if needed.', 8.0, '1. Tangan selebar bahu, tubuh lurus, turunkan dada lalu dorong kembali.
2. Lutut boleh menyentuh lantai bila belum kuat.', '1. Hands shoulder-width, body straight, lower the chest then press back up.
2. Knees may touch the floor if needed.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-full-glute-bridge', 'plan-workout-full', 'Jembatan Pinggul', 'Berbaring, tekuk lutut, angkat pinggul dan tahan sebentar di atas.', 3, 12, NULL, 30, 4, 'Glute Bridge', 'Lie down, bend the knees, lift the hips and hold briefly at the top.', 'strength', 'Bokong', 'Glutes', 'Berat badan', 'Bodyweight', 'beginner', 'Dorong lewat tumit dan jangan melengkungkan punggung.', 'Drive through the heels and avoid arching the back.', 4.0, '1. Berbaring, tekuk lutut, angkat pinggul dan tahan sebentar di atas.
2. Dorong lewat tumit dan jangan melengkungkan punggung.', '1. Lie down, bend the knees, lift the hips and hold briefly at the top.
2. Drive through the heels and avoid arching the back.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;

INSERT INTO public.workout_exercises (id, plan_id, name, instructions, sets, repetitions, duration_seconds, rest_seconds, sort_order, name_en, instructions_en, category, primary_muscles, primary_muscles_en, equipment, equipment_en, difficulty, tips, tips_en, met_value, steps, steps_en)
VALUES ('ex-cat-workout-full-plank', 'plan-workout-full', 'Plank', 'Topang siku dan ujung kaki, tubuh lurus, tahan posisi.', 3, 1, 30, 30, 5, 'Plank', 'Support on the elbows and toes, body straight, and hold.', 'core', 'Inti tubuh', 'Core', 'Berat badan', 'Bodyweight', 'beginner', 'Kencangkan perut dan jangan menurunkan pinggul.', 'Brace the abs and do not let the hips sag.', 3.8, '1. Topang siku dan ujung kaki, tubuh lurus, tahan posisi.
2. Kencangkan perut dan jangan menurunkan pinggul.', '1. Support on the elbows and toes, body straight, and hold.
2. Brace the abs and do not let the hips sag.')
ON CONFLICT (id) DO UPDATE SET
    plan_id = EXCLUDED.plan_id, name = EXCLUDED.name,
    instructions = EXCLUDED.instructions, sets = EXCLUDED.sets,
    repetitions = EXCLUDED.repetitions, duration_seconds = EXCLUDED.duration_seconds,
    rest_seconds = EXCLUDED.rest_seconds, sort_order = EXCLUDED.sort_order,
    name_en = EXCLUDED.name_en, instructions_en = EXCLUDED.instructions_en,
    category = EXCLUDED.category, primary_muscles = EXCLUDED.primary_muscles,
    primary_muscles_en = EXCLUDED.primary_muscles_en, equipment = EXCLUDED.equipment,
    equipment_en = EXCLUDED.equipment_en, difficulty = EXCLUDED.difficulty,
    tips = EXCLUDED.tips, tips_en = EXCLUDED.tips_en, met_value = EXCLUDED.met_value,
    steps = EXCLUDED.steps, steps_en = EXCLUDED.steps_en;
