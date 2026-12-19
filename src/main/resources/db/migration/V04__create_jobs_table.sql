-- Ported from backend/database/migrations/0001_01_01_000003_create_jobs_table.rs
-- Laravel-Rust migration 4 of 20

-- jobs.sql
CREATE TABLE public.jobs
(
    id           bigint                 NOT NULL,
    queue        character varying(255) NOT NULL,
    payload      text                   NOT NULL,
    attempts     integer DEFAULT 0      NOT NULL,
    reserved_at  timestamp(6) without time zone,
    available_at timestamp(6) without time zone NOT NULL,
    created_at   timestamp(6) without time zone NOT NULL
);
CREATE SEQUENCE public.jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;
ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;
ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);
ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);
CREATE INDEX jobs_queue_id_index ON public.jobs USING btree (queue, id);

-- failed_jobs.sql
CREATE TABLE public.failed_jobs
(
    id         bigint                 NOT NULL,
    job_id     character varying(36)  NOT NULL,
    connection character varying(255) NOT NULL,
    queue      character varying(255) NOT NULL,
    payload    text                   NOT NULL,
    error      text                   NOT NULL,
    failed_at  timestamp(6) without time zone NOT NULL
);
CREATE SEQUENCE public.failed_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE CACHE 1;
ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;
ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);
ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_job_id_unique UNIQUE (job_id);
ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);
CREATE INDEX failed_jobs_connection_queue_failed_at_index ON public.failed_jobs USING btree (connection, queue, failed_at);

-- job_batches.sql
CREATE TABLE public.job_batches
(
    id           character varying(36) NOT NULL,
    name         character varying(255),
    total_jobs   integer               NOT NULL,
    pending_jobs integer               NOT NULL,
    failed_jobs  integer               NOT NULL,
    options      text                  NOT NULL,
    created_at   timestamp(6) without time zone NOT NULL,
    cancelled_at timestamp(6) without time zone,
    finished_at  timestamp(6) without time zone
);
ALTER TABLE ONLY public.job_batches
    ADD CONSTRAINT job_batches_pkey PRIMARY KEY (id);

-- job_batch_jobs.sql
CREATE TABLE public.job_batch_jobs
(
    batch_id character varying(36) NOT NULL,
    job_id   character varying(36) NOT NULL,
    status   character varying(16) NOT NULL
);
ALTER TABLE ONLY public.job_batch_jobs
    ADD CONSTRAINT job_batch_jobs_pkey PRIMARY KEY (batch_id, job_id);
