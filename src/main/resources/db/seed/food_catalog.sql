-- Verified food nutrition dataset fetched live from USDA FoodData Central
-- (fdcId) and Open Food Facts v2 API (barcode) — all values per 100 g.
-- Total verified rows: 16
INSERT INTO food_catalog (
    id, external_code, name_id, name_en, dataset_source, default_meal_type,
    calories_per_100g, protein_per_100g, carbs_per_100g, fat_per_100g,
    default_serving_g, serving_label
) VALUES
('usda_173263', '173263', 'Nasi Merah Matang', 'Rice, brown, parboiled, cooked, UNCLE BENS', 'usda_fdc', 'lunch', 147.0, 3.09, 31.3, 0.85, 150.0, '150 g'),
('usda_173944', '173944', 'Pisang', 'Bananas, raw', 'usda_fdc', 'snack', 89.0, 1.09, 22.8, 0.33, 118.0, '118 g'),
('off_20057237', '20057237', 'Œufs', 'Œufs', 'open_food_facts', 'breakfast', 140.0, 12.7, 0.5, 9.8, 100.0, '100 g'),
('off_3270190021179', '3270190021179', 'Oeufs frais BIO', 'Oeufs frais BIO', 'open_food_facts', 'breakfast', 140.0, 13.0, 0.5, 9.8, 100.0, '100 g'),
('off_3302740039362', '3302740039362', 'Rôti de Poulet', 'Rôti de Poulet', 'open_food_facts', 'lunch', 109.33, 22.0, 0.5, 2.2, 100.0, '100 g'),
('off_3302740057670', '3302740057670', 'filet de poulet rôti', 'filet de poulet rôti', 'open_food_facts', 'lunch', 112.0, 23.0, 0.5, 2.0, 100.0, '100 g'),
('off_6111242100206', '6111242100206', 'Le nature', 'Le nature', 'open_food_facts', 'breakfast', 161.0, 7.6, 15.7, 7.5, 150.0, '150 g'),
('off_20047559', '20047559', 'Yogurt Greek Style', 'Yogurt Greek Style', 'open_food_facts', 'breakfast', 121.0, 4.6, 3.2, 10.0, 150.0, '150 g'),
('off_4056489530268', '4056489530268', 'Salmon ahumado', 'Salmon ahumado', 'open_food_facts', 'dinner', 151.0, 20.5, 0.0, 7.7, 100.0, '100 g'),
('off_3270160860234', '3270160860234', 'Saumon en croûte d''amande', 'Saumon en croûte d''amande', 'open_food_facts', 'dinner', 135.0, 8.0, 13.0, 5.6, 100.0, '100 g'),
('off_4012359010056', '4012359010056', 'Tofu Fumé Amandes-Sésame', 'Tofu Fumé Amandes-Sésame', 'open_food_facts', 'lunch', 194.0, 19.0, 1.5, 12.0, 100.0, '100 g'),
('off_3259011034000', '3259011034000', 'Tofu nature à cuisiner', 'Tofu nature à cuisiner', 'open_food_facts', 'lunch', 145.0, 14.0, 0.8, 9.0, 100.0, '100 g'),
('off_3760049790214', '3760049790214', 'Pain De Mie Bio', 'Pain De Mie Bio', 'open_food_facts', 'breakfast', 268.0, 8.1, 47.0, 4.2, 60.0, '60 g'),
('off_3029330022428', '3029330022428', '14 Maxi Tranches Complet', '14 Maxi Tranches Complet', 'open_food_facts', 'breakfast', 264.0, 8.5, 42.0, 5.2, 60.0, '60 g'),
('off_4056489254683', '4056489254683', 'Thunfischfilets in eigenem Saft', 'Thunfischfilets in eigenem Saft', 'open_food_facts', 'lunch', 119.0, 27.8, 0.0, 0.9, 100.0, '100 g'),
('off_3263670801569', '3263670801569', 'Thon entier au naturel', 'Thon entier au naturel', 'open_food_facts', 'lunch', 118.0, 27.0, 0.0, 1.1, 100.0, '100 g')
ON CONFLICT (id) DO UPDATE SET
    external_code = EXCLUDED.external_code,
    name_id = EXCLUDED.name_id,
    name_en = EXCLUDED.name_en,
    dataset_source = EXCLUDED.dataset_source,
    default_meal_type = EXCLUDED.default_meal_type,
    calories_per_100g = EXCLUDED.calories_per_100g,
    protein_per_100g = EXCLUDED.protein_per_100g,
    carbs_per_100g = EXCLUDED.carbs_per_100g,
    fat_per_100g = EXCLUDED.fat_per_100g,
    default_serving_g = EXCLUDED.default_serving_g,
    serving_label = EXCLUDED.serving_label;
