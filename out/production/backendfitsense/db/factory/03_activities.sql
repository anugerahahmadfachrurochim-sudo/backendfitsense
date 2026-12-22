-- Recorded activities across the last week.
INSERT INTO activities (
    id, uid, kind, title, started_at, duration_minutes, calories,
    average_heart_rate, source, external_id, created_at
) VALUES
    ('factory-act-1', 'factory-ayu', 'running', 'Lari pagi', NOW() - INTERVAL '1 day 7 hours',
     32, 280, 152, 'manual', NULL, NOW()),
    ('factory-act-2', 'factory-ayu', 'yoga', 'Yoga pemulihan', NOW() - INTERVAL '2 days',
     25, 90, 88, 'manual', NULL, NOW()),
    ('factory-act-3', 'factory-ayu', 'cycling', 'Bersepeda sore', NOW() - INTERVAL '4 days',
     45, 320, 138, 'manual', NULL, NOW()),
    ('factory-act-4', 'factory-budi', 'walking', 'Jalan santai', NOW() - INTERVAL '1 day',
     20, 80, 96, 'manual', NULL, NOW()),
    ('factory-act-5', 'factory-budi', 'gym', 'Gym hari dorong', NOW() - INTERVAL '3 days',
     50, 310, 128, 'manual', NULL, NOW()),
    ('factory-act-6', 'factory-budi', 'indoor_walking', 'Treadmill', NOW() - INTERVAL '5 days',
     30, 150, 110, 'manual', NULL, NOW()),
    ('factory-act-7', 'factory-citra', 'hiking', 'Mendaki bukit', NOW() - INTERVAL '2 days',
     90, 540, 142, 'manual', NULL, NOW()),
    ('factory-act-8', 'factory-citra', 'fitness', 'HIIT 20 menit', NOW() - INTERVAL '3 days',
     20, 210, 160, 'manual', NULL, NOW()),
    ('factory-act-9', 'factory-citra', 'road_cycling', 'Sepeda jalanan', NOW() - INTERVAL '6 days',
     60, 420, 135, 'manual', NULL, NOW())
ON CONFLICT (id) DO NOTHING;
