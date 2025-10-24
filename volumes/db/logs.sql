\set pguser `echo "$POSTGRES_USER"`

-- Create _supabase database if it doesn't exist
SELECT 'CREATE DATABASE _supabase' WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = '_supabase')\gexec

\c _supabase
create schema if not exists _analytics;
alter schema _analytics owner to :pguser;
\c postgres
