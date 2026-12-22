-- Current goals plus a short goal history for the demo users.
INSERT INTO user_goals (
    uid, daily_calorie_target, daily_active_minutes, daily_step_target,
    weekly_workout_target, target_weight_kg, updated_at
) VALUES
    ('factory-ayu', 2000, 30, 8000, 3, 54, NOW() - INTERVAL '20 days'),
    ('factory-budi', 1900, 45, 10000, 4, 75, NOW() - INTERVAL '10 days'),
    ('factory-citra', 2200, 40, 9000, 5, 55, NOW() - INTERVAL '3 days')
ON CONFLICT (uid) DO UPDATE SET
    daily_calorie_target = EXCLUDED.daily_calorie_target,
    daily_active_minutes = EXCLUDED.daily_active_minutes,
    daily_step_target = EXCLUDED.daily_step_target,
    weekly_workout_target = EXCLUDED.weekly_workout_target,
    target_weight_kg = EXCLUDED.target_weight_kg,
    updated_at = EXCLUDED.updated_at;

-- History has no natural key, so replace the factory rows on every run.
DELETE FROM user_goals_history WHERE uid LIKE 'factory-%';

INSERT INTO user_goals_history (
    uid, daily_calorie_target, daily_active_minutes, daily_step_target,
    weekly_workout_target, target_weight_kg, recorded_at
) VALUES
    ('factory-budi', 2100, 30, 8000, 3, 80, NOW() - INTERVAL '60 days'),
    ('factory-budi', 1900, 45, 10000, 4, 75, NOW() - INTERVAL '10 days'),
    ('factory-ayu', 2000, 30, 8000, 3, 54, NOW() - INTERVAL '20 days'),
    ('factory-citra', 2200, 40, 9000, 5, 55, NOW() - INTERVAL '3 days');
