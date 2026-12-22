-- Body composition history.
INSERT INTO body_metrics (
    id, uid, weight_kg, body_fat_percent, muscle_mass_kg, waist_cm,
    measured_at, source
) VALUES
    ('factory-bm-1', 'factory-budi', 82, 24.5, 32.1, 92, NOW() - INTERVAL '30 days', 'manual'),
    ('factory-bm-2', 'factory-budi', 81.2, 24.0, 32.3, 91, NOW() - INTERVAL '14 days', 'manual'),
    ('factory-bm-3', 'factory-budi', 80.4, 23.4, 32.6, 90, NOW() - INTERVAL '2 days', 'manual'),
    ('factory-bm-4', 'factory-ayu', 55, 26.0, 20.1, 72, NOW() - INTERVAL '20 days', 'manual'),
    ('factory-bm-5', 'factory-ayu', 54.6, 25.4, 20.3, 71, NOW() - INTERVAL '4 days', 'manual'),
    ('factory-bm-6', 'factory-citra', 49, 21.0, 21.4, 66, NOW() - INTERVAL '15 days', 'manual'),
    ('factory-bm-7', 'factory-citra', 49.5, 20.6, 21.8, 66, NOW() - INTERVAL '1 day', 'manual')
ON CONFLICT (id) DO NOTHING;
