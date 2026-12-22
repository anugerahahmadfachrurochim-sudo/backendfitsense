-- Completed workout sessions for the history tab.
INSERT INTO workout_sessions (
    id, uid, plan_id, started_at, completed_at, duration_minutes,
    calories_burned, notes
) VALUES
    ('factory-ws-1', 'factory-ayu', 'plan-beginner-full-body',
     NOW() - INTERVAL '2 days 1 hour', NOW() - INTERVAL '2 days', 25, 120,
     'Selesai semua gerakan.'),
    ('factory-ws-2', 'factory-ayu', 'plan-core-strength',
     NOW() - INTERVAL '5 days 40 minutes', NOW() - INTERVAL '5 days', 18, 90,
     'Plank tahan 30 detik.'),
    ('factory-ws-3', 'factory-budi', 'plan-gym-push',
     NOW() - INTERVAL '3 days 1 hour', NOW() - INTERVAL '3 days', 50, 310,
     'Bench press 4x8.'),
    ('factory-ws-4', 'factory-budi', 'plan-cardio-light',
     NOW() - INTERVAL '5 days 30 minutes', NOW() - INTERVAL '5 days', 20, 130,
     NULL),
    ('factory-ws-5', 'factory-citra', 'plan-fitness-hiit',
     NOW() - INTERVAL '3 days 30 minutes', NOW() - INTERVAL '3 days', 20, 210,
     'HIIT penuh.'),
    ('factory-ws-6', 'factory-citra', 'plan-gym-legs',
     NOW() - INTERVAL '7 days 1 hour', NOW() - INTERVAL '7 days', 55, 340,
     'Squat 4x8.')
ON CONFLICT (id) DO NOTHING;
