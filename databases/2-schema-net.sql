--
-- net schema is created by the pg_net extension
-- Create the embedding_requests table
-- This table is used to store the request_id and table_name 
-- for the embedding requests
-- doing this we will be able to recognize the table name
-- where the embedding needs to be stored
--
CREATE TABLE net.embedding_requests (
	request_id BIGINT NOT NULL,
	table_name TEXT NOT NULL,
	ai_provider TEXT NOT NULL
);
