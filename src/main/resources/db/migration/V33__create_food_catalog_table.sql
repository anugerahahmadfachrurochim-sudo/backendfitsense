-- Real nutrition dataset catalog backed by USDA FoodData Central (with live
-- API search caching). All macro/calorie values are normalized per 100 g.

CREATE TABLE IF NOT EXISTS food_catalog (
    id TEXT PRIMARY KEY,
    external_code TEXT NULL,
    name_id TEXT NOT NULL,
    name_en TEXT NOT NULL,
    dataset_source TEXT NOT NULL DEFAULT 'usda_fdc',
    default_meal_type TEXT NOT NULL DEFAULT 'snack',
    calories_per_100g DOUBLE PRECISION NOT NULL CHECK (calories_per_100g >= 0),
    protein_per_100g DOUBLE PRECISION NOT NULL DEFAULT 0 CHECK (protein_per_100g >= 0),
    carbs_per_100g DOUBLE PRECISION NOT NULL DEFAULT 0 CHECK (carbs_per_100g >= 0),
    fat_per_100g DOUBLE PRECISION NOT NULL DEFAULT 0 CHECK (fat_per_100g >= 0),
    default_serving_g DOUBLE PRECISION NOT NULL DEFAULT 100 CHECK (default_serving_g > 0),
    serving_label TEXT NOT NULL DEFAULT '100 g',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_food_catalog_name_id
    ON food_catalog (LOWER(name_id));
CREATE INDEX IF NOT EXISTS idx_food_catalog_name_en
    ON food_catalog (LOWER(name_en));
