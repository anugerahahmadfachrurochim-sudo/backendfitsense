-- Demo users for local development. Fixed uids keep the file replayable.
INSERT INTO users (
    uid, email, email_verified, first_name, last_name, full_name, username,
    birth_place, birth_date, gender, height_cm, weight_kg, activity_level, goal,
    locale, units, bio, avatar_url, profile_completion, profile_completed_at,
    last_login_at, created_at, updated_at
) VALUES
    ('factory-ayu', 'ayu.pratama@example.com', TRUE, 'Ayu', 'Pratama', 'Ayu Pratama',
     'ayupratama', 'Bandung', '1998-04-12', 'female', 162, 55, 'moderate', 'maintain',
     'id', 'metric', 'Pecinta lari pagi dan yoga.', NULL, 100, NOW(), NOW(), NOW(), NOW()),
    ('factory-budi', 'budi.santoso@example.com', TRUE, 'Budi', 'Santoso', 'Budi Santoso',
     'budisantoso', 'Jakarta', '1995-09-30', 'male', 175, 82, 'light', 'lose_weight',
     'id', 'metric', 'Sedang membangun kebiasaan sehat.', NULL, 100, NOW(), NOW(), NOW(), NOW()),
    ('factory-citra', 'citra.dewi@example.com', TRUE, 'Citra', 'Dewi', 'Citra Dewi',
     'citradewi', 'Surabaya', '2001-01-18', 'female', 168, 49, 'active', 'gain_weight',
     'en', 'metric', 'Rowing and strength training.', NULL, 100, NOW(), NOW(), NOW(), NOW())
ON CONFLICT (uid) DO NOTHING;
