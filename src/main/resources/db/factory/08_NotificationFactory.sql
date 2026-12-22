-- Bilingual notifications, readable in Indonesian or English.
INSERT INTO notifications (
    id, uid, category, title, title_en, body, body_en, route, is_read,
    created_at, read_at
) VALUES
    ('factory-nt-1', 'factory-budi', 'insight',
     'Tingkatkan aktivitas mingguan', 'Increase weekly activity',
     'Anda aktif 2 menit dalam 7 hari terakhir dari target minimal 150 menit.',
     'You were active for 2 minutes in the last 7 days against a minimum of 150.',
     'insights', FALSE, NOW() - INTERVAL '2 hours', NULL),
    ('factory-nt-2', 'factory-budi', 'health',
     'Detak jantung istirahat tinggi', 'High resting heart rate',
     'Ukur ulang setelah beristirahat 5 menit.', 'Measure again after resting 5 minutes.',
     'health', FALSE, NOW() - INTERVAL '1 day', NULL),
    ('factory-nt-3', 'factory-ayu', 'workout',
     'Sesi latihan tersimpan', 'Workout session saved',
     'Latihan seluruh tubuh selesai dalam 25 menit.', 'Full-body workout finished in 25 minutes.',
     'workout', TRUE, NOW() - INTERVAL '2 days', NOW() - INTERVAL '2 days'),
    ('factory-nt-4', 'factory-citra', 'insight',
     'Konsistensi mingguan naik', 'Weekly consistency is up',
     'Anda menyelesaikan 3 sesi minggu ini.', 'You completed 3 sessions this week.',
     'insights', TRUE, NOW() - INTERVAL '3 days', NOW() - INTERVAL '2 days')
ON CONFLICT (id) DO NOTHING;
