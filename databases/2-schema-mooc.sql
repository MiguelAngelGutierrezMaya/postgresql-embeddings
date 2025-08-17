--
-- Create the mooc schema
-- This schema is used to store the data for the mooc application
--
CREATE SCHEMA mooc;

--
-- Create the categories table
-- This table is used to store the categories for the mooc application
--
CREATE TABLE mooc.categories (
	id CHAR(4) PRIMARY KEY NOT NULL,
	name VARCHAR(255) NOT NULL,
	description TEXT,
    -- The embedding is used to store the category in the vector database
    -- embedding provider: google/gemini-embedding-001
	embedding vector(1536),
	request_id BIGINT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_at TIMESTAMP DEFAULT NULL
);

--
-- Create the users table
-- This table is used to store the users for the mooc application
--
CREATE TABLE mooc.users (
	id CHAR(4) PRIMARY KEY NOT NULL,
	name TEXT NOT NULL,
	bio TEXT NOT NULL,
	email TEXT NOT NULL UNIQUE,
    -- The embedding is used to store the user in the vector database
    -- embedding provider: openai/text-embedding-3-small
	embedding vector(1536),
	request_id BIGINT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_at TIMESTAMP DEFAULT NULL
);