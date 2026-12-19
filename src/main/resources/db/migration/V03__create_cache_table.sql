-- Ported from backend/database/migrations/0001_01_01_000002_create_cache_table.rs
-- Laravel-Rust migration 3 of 20

-- cache.sql
CREATE TABLE public.cache
(
    key        character varying(255) NOT NULL,
    value      text                   NOT NULL,
    expiration timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);
CREATE INDEX cache_expiration_index ON public.cache USING btree (expiration);

-- cache_locks.sql
CREATE TABLE public.cache_locks
(
    key        character varying(255) NOT NULL,
    owner      character varying(255) NOT NULL,
    expiration timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);
CREATE INDEX cache_locks_expiration_index ON public.cache_locks USING btree (expiration);
