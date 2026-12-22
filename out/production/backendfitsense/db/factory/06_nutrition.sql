-- Meal diary for today and yesterday.
INSERT INTO nutrition_entries (
    id, uid, meal_type, name, calories, protein_g, carbs_g, fat_g,
    serving_size, consumed_at, source
) VALUES
    ('factory-ne-1', 'factory-ayu', 'breakfast', 'Nasi uduk', 380, 9, 55, 12,
     '1 porsi', NOW() - INTERVAL '1 day 6 hours', 'manual'),
    ('factory-ne-2', 'factory-ayu', 'lunch', 'Ayam bakar + nasi', 620, 38, 62, 22,
     '1 piring', NOW() - INTERVAL '1 day', 'manual'),
    ('factory-ne-3', 'factory-ayu', 'snack', 'Pisang', 105, 1, 27, 0,
     '1 buah', NOW() - INTERVAL '10 hours', 'manual'),
    ('factory-ne-4', 'factory-budi', 'breakfast', 'Oatmeal susu', 320, 12, 48, 8,
     '1 mangkuk', NOW() - INTERVAL '1 day 7 hours', 'manual'),
    ('factory-ne-5', 'factory-budi', 'lunch', 'Nasi + tempe + sayur', 540, 22, 70, 16,
     '1 piring', NOW() - INTERVAL '1 day 1 hour', 'manual'),
    ('factory-ne-6', 'factory-budi', 'dinner', 'Sup ayam', 260, 24, 12, 10,
     '1 mangkuk', NOW() - INTERVAL '9 hours', 'manual'),
    ('factory-ne-7', 'factory-citra', 'breakfast', 'Greek yogurt + granola', 290, 18, 34, 8,
     '1 mangkuk', NOW() - INTERVAL '1 day 5 hours', 'manual'),
    ('factory-ne-8', 'factory-citra', 'lunch', 'Salad ayam', 410, 35, 20, 18,
     '1 porsi', NOW() - INTERVAL '1 day 30 minutes', 'manual'),
    ('factory-ne-9', 'factory-citra', 'snack', 'Protein shake', 180, 25, 8, 4,
     '300 ml', NOW() - INTERVAL '8 hours', 'manual')
ON CONFLICT (id) DO NOTHING;
