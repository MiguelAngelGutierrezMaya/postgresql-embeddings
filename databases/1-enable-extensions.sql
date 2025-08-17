--
-- Enable the vector extension
--
CREATE ROLE postgres WITH LOGIN;

--
-- Enable the pg_net extension
--
CREATE EXTENSION IF NOT EXISTS vector;

--
-- Enable the pg_net extension
--
CREATE EXTENSION IF NOT EXISTS pg_net;
