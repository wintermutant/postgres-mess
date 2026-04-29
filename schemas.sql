-- Enable pgcrypto extension for hash functions
CREATE EXTENSION IF NOT EXISTS pgcrypto;
CREATE EXTENSION IF NOT EXISTS pg_trgm;

-- Sequences table for storing genome sequences
CREATE TABLE IF NOT EXISTS sequences (
    id SERIAL PRIMARY KEY,
    sequence TEXT NOT NULL,
    sequence_hash BYTEA NOT NULL GENERATED ALWAYS AS (digest(sequence, 'sha256')) STORED,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Index on hash for fast lookups
CREATE UNIQUE INDEX IF NOT EXISTS idx_sequence_hash ON sequences(sequence_hash);

-- GIN trigram index for substring and similarity searches
CREATE INDEX IF NOT EXISTS idx_sequence_trgm ON sequences USING gin(sequence gin_trgm_ops);
