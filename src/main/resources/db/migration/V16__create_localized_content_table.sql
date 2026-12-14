-- Ported from backend/database/migrations/0001_01_01_000015_create_localized_content_table.rs
-- Laravel-Rust migration 16 of 20

CREATE TABLE IF NOT EXISTS localized_content (
            id TEXT PRIMARY KEY,
            content_key TEXT NOT NULL,
            page TEXT NOT NULL,
            section TEXT NOT NULL,
            content_type TEXT NOT NULL,
            locale TEXT NOT NULL CHECK (locale IN ('id', 'en')),
            title TEXT NOT NULL,
            subtitle TEXT NULL,
            body TEXT NULL,
            points JSONB NOT NULL DEFAULT '[]'::jsonb,
            sort_order INTEGER NOT NULL DEFAULT 0,
            version TEXT NOT NULL DEFAULT 'settings-v1',
            is_active BOOLEAN NOT NULL DEFAULT TRUE,
            created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
            updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
            UNIQUE (content_key, locale)
        );

CREATE INDEX IF NOT EXISTS idx_localized_content_page_locale_order
         ON localized_content(page, locale, sort_order, content_key);
