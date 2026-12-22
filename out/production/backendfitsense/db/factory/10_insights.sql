-- Rule-generated insights for the feed, in both UI languages.
INSERT INTO insights (
    id, uid, category, priority, title, summary, evidence, recommended_actions,
    disclaimer, model_version, generated_at, created_at, locale
) VALUES
    ('factory-in-1', 'factory-budi', 'activity', 'high',
     'Tingkatkan aktivitas mingguan',
     'Anda aktif 20 menit minggu ini dari target 150 menit.',
     '["20 menit aktivitas 7 hari terakhir","3 sesi tercatat"]',
     '["Jalan 20-30 menit hari ini","Tambah satu sesi kardio ringan"]',
     'Bukan diagnosis medis. Gunakan sebagai panduan kebiasaan.', 'rules-v1',
     NOW() - INTERVAL '2 hours', NOW() - INTERVAL '2 hours', 'id'),
    ('factory-in-2', 'factory-budi', 'activity', 'high',
     'Increase weekly activity',
     'You were active 20 minutes this week against a 150-minute target.',
     '["20 minutes over the last 7 days","3 sessions recorded"]',
     '["Walk 20-30 minutes today","Add one light cardio session"]',
     'Not a medical diagnosis. Use this as a habit guide.', 'rules-v1',
     NOW() - INTERVAL '2 hours', NOW() - INTERVAL '2 hours', 'en'),
    ('factory-in-3', 'factory-ayu', 'consistency', 'normal',
     'Ritme mingguan Anda stabil',
     'Anda menyelesaikan 3 sesi minggu ini. Pertahankan.',
     '["3 sesi","2 hari aktif"]',
     '["Jadwalkan sesi pemulihan"]',
     'Bukan diagnosis medis. Gunakan sebagai panduan kebiasaan.', 'rules-v1',
     NOW() - INTERVAL '1 day', NOW() - INTERVAL '1 day', 'id'),
    ('factory-in-4', 'factory-citra', 'health', 'normal',
     'Your recovery looks good',
     'Sleep and resting heart rate are within your usual range.',
     '["7h sleep","resting 62 bpm"]',
     '["Keep the same bedtime","Hydrate after training"]',
     'Not a medical diagnosis. Use this as a habit guide.', 'rules-v1',
     NOW() - INTERVAL '1 day', NOW() - INTERVAL '1 day', 'en')
ON CONFLICT (id) DO NOTHING;
