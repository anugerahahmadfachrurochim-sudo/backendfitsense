-- Runtime-generated text (notifications and health alerts) was stored in the
-- language that happened to be active when it was created. Keep both UI
-- languages so the reader's Accept-Language decides what is shown.

ALTER TABLE notifications
    ADD COLUMN IF NOT EXISTS title_en text,
    ADD COLUMN IF NOT EXISTS body_en text;

ALTER TABLE health_alerts
    ADD COLUMN IF NOT EXISTS title_en text,
    ADD COLUMN IF NOT EXISTS message_en text,
    ADD COLUMN IF NOT EXISTS recommended_action_en text,
    ADD COLUMN IF NOT EXISTS disclaimer_en text;
