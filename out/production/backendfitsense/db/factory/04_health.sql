-- Health measurements and bilingual alerts.
INSERT INTO health_measurements (
    id, uid, metric, value, unit, source, recorded_at
) VALUES
    ('factory-hm-1', 'factory-budi', 'heart_rate', 88, 'bpm', 'manual', NOW() - INTERVAL '1 day'),
    ('factory-hm-2', 'factory-budi', 'resting_heart_rate', 78, 'bpm', 'manual', NOW() - INTERVAL '1 day'),
    ('factory-hm-3', 'factory-budi', 'weight', 82, 'kg', 'manual', NOW() - INTERVAL '2 days'),
    ('factory-hm-4', 'factory-budi', 'systolic_bp', 128, 'mmHg', 'manual', NOW() - INTERVAL '2 days'),
    ('factory-hm-5', 'factory-budi', 'diastolic_bp', 84, 'mmHg', 'manual', NOW() - INTERVAL '2 days'),
    ('factory-hm-6', 'factory-budi', 'spo2_percent', 97, '%', 'manual', NOW() - INTERVAL '2 days'),
    ('factory-hm-7', 'factory-budi', 'fasting_glucose_mg_dl', 104, 'mg/dL', 'manual', NOW() - INTERVAL '3 days'),
    ('factory-hm-8', 'factory-ayu', 'heart_rate', 72, 'bpm', 'manual', NOW() - INTERVAL '1 day'),
    ('factory-hm-9', 'factory-ayu', 'sleep_minutes', 420, 'min', 'manual', NOW() - INTERVAL '1 day'),
    ('factory-hm-10', 'factory-ayu', 'weight', 55, 'kg', 'manual', NOW() - INTERVAL '4 days'),
    ('factory-hm-11', 'factory-citra', 'heart_rate', 80, 'bpm', 'manual', NOW() - INTERVAL '1 day'),
    ('factory-hm-12', 'factory-citra', 'body_temperature_c', 36.6, 'celsius', 'manual', NOW() - INTERVAL '1 day')
ON CONFLICT (id) DO NOTHING;

INSERT INTO health_alerts (
    id, uid, category, severity, title, title_en, message, message_en,
    recommended_action, recommended_action_en, disclaimer, disclaimer_en, detected_at
) VALUES
    ('factory-ha-1', 'factory-budi', 'heart_rate', 'high',
     'Detak jantung istirahat tinggi', 'High resting heart rate',
     'Detak jantung istirahat tercatat 102 bpm, di atas rentang umum.',
     'Resting heart rate was 102 bpm, above the usual range.',
     'Duduk, rileks, lalu ukur ulang.', 'Sit down, relax, then measure again.',
     'Bukan diagnosis medis.', 'Not a medical diagnosis.', NOW() - INTERVAL '1 day'),
    ('factory-ha-2', 'factory-budi', 'glucose', 'high',
     'Gula darah puasa tinggi', 'High fasting glucose',
     'Gula darah puasa 126 mg/dL, perlu ditinjau.',
     'Fasting glucose was 126 mg/dL and needs review.',
     'Kurangi gula dan konsultasikan ke tenaga kesehatan.',
     'Reduce sugar and consult a healthcare professional.',
     'Bukan diagnosis medis.', 'Not a medical diagnosis.', NOW() - INTERVAL '3 days')
ON CONFLICT (id) DO NOTHING;
