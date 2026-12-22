-- Saved symptom reports with the assessment envelope the app renders.
INSERT INTO symptom_reports (
    id, uid, symptom_ids, severity, duration_days, urgency, assessment, created_at
) VALUES
    ('factory-sr-1', 'factory-budi', '["fever","cough","fatigue"]', 'moderate', 3,
     'moderate',
     '{"urgency":"moderate","urgencyLabel":"Konsultasikan bila berlanjut","possibleConditions":[{"id":"influenza","name":"Influenza","matchPercent":85,"severity":"moderate","matchedSymptoms":["fever","cough","fatigue"],"note":"Pola gejala mirip flu umum."},{"id":"common_cold","name":"Common cold","matchPercent":70,"severity":"mild","matchedSymptoms":["cough"],"note":"Bisa juga pilek biasa."}],"bodySystems":[{"system":"respiratory","organs":["Paru"],"symptoms":["cough"]}],"redFlags":[],"recommendations":["Istirahat cukup","Minum air","Konsultasi bila demam lebih dari 3 hari"],"modelVersion":"symptom-rules-v1","disclaimer":"Bukan diagnosis medis."}',
     NOW() - INTERVAL '3 days'),
    ('factory-sr-2', 'factory-ayu', '["headache","dizziness"]', 'mild', 1,
     'low',
     '{"urgency":"low","urgencyLabel":"Pantau di rumah","possibleConditions":[{"id":"tension_headache","name":"Tension headache","matchPercent":65,"severity":"mild","matchedSymptoms":["headache","dizziness"],"note":"Sering karena kurang tidur."}],"bodySystems":[{"system":"neurological","organs":["Otak"],"symptoms":["headache","dizziness"]}],"redFlags":[],"recommendations":["Tidur cukup","Kurangi layar","Minum air"],"modelVersion":"symptom-rules-v1","disclaimer":"Bukan diagnosis medis."}',
     NOW() - INTERVAL '2 days'),
    ('factory-sr-3', 'factory-citra', '["chest_pain","shortness_of_breath"]', 'severe', 0,
     'emergency',
     '{"urgency":"emergency","urgencyLabel":"Segera cari bantuan darurat","possibleConditions":[{"id":"acute_cardiac_concern","name":"Acute cardiac concern","matchPercent":95,"severity":"severe","matchedSymptoms":["chest_pain","shortness_of_breath"],"note":"Nyeri dada dengan sesak perlu ditangani segera."}],"bodySystems":[{"system":"cardiovascular","organs":["Jantung"],"symptoms":["chest_pain"]},{"system":"respiratory","organs":["Paru"],"symptoms":["shortness_of_breath"]}],"redFlags":["Nyeri dada","Sesak napas"],"recommendations":["Hubungi layanan darurat","Jangan menyetir sendiri"],"modelVersion":"symptom-rules-v1","disclaimer":"Bukan diagnosis medis."}',
     NOW() - INTERVAL '5 days')
ON CONFLICT (id) DO NOTHING;
