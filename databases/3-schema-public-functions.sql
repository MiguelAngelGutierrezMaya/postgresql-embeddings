--
-- generate_google_embedding function
-- This function is used to generate the embedding 
-- for the table, when a row is created or updated
--
CREATE OR REPLACE FUNCTION generate_google_embedding(
)
	RETURNS TRIGGER
	LANGUAGE plpgsql
AS
$$
DECLARE
	embedding_input_func_name TEXT = tg_argv[0];
	ai_provider TEXT = tg_argv[1];
	table_name TEXT = tg_table_name;
	schema_name TEXT = tg_table_schema;
	query_string TEXT;
	text_content TEXT;
	request_id BIGINT;
	api_url TEXT := 'https://generativelanguage.googleapis.com/v1beta/models/gemini-embedding-001:embedContent';
    api_key TEXT := current_setting('app.google_api_key', true);
BEGIN

	query_string := 'SELECT ' || embedding_input_func_name || '($1)';
	EXECUTE query_string INTO text_content USING new;

	SELECT net.http_post(
		url := api_url,
		body := JSONB_BUILD_OBJECT(
			'model', 'models/gemini-embedding-001',
			'content', JSONB_BUILD_OBJECT(
                'parts', JSONB_BUILD_ARRAY(
                    JSONB_BUILD_OBJECT(
                        'text', text_content
                    )
                )
            ),
            -- Set to 1536 to match the embedding dimension
            -- of the vector extension
            -- by default this model return 3072 dimensions
            'outputDimensionality', 1536
		),
		headers := JSONB_BUILD_OBJECT(
            'Content-Type', 'application/json',
            'x-goog-api-key', api_key
        )
	)
	INTO request_id;

	INSERT INTO net.embedding_requests (
		request_id, 
		table_name, 
		ai_provider
	) VALUES (request_id, schema_name || '.' || table_name, ai_provider);

	new.request_id = request_id;

	RETURN new;
END;
$$;

--
-- generate_openai_embedding function
-- This function is used to generate the embedding 
-- for the table, when a row is created or updated
--
CREATE OR REPLACE FUNCTION generate_openai_embedding(
)
	RETURNS TRIGGER
	LANGUAGE plpgsql
AS
$$
DECLARE
	embedding_input_func_name TEXT = tg_argv[0];
	ai_provider TEXT = tg_argv[1];
	table_name TEXT = tg_table_name;
	schema_name TEXT = tg_table_schema;
	query_string TEXT;
	text_content TEXT;
	request_id BIGINT;
	api_url TEXT := 'https://api.openai.com/v1/embeddings';
    api_key TEXT := current_setting('app.openai_api_key', true);
BEGIN

	query_string := 'SELECT ' || embedding_input_func_name || '($1)';
	EXECUTE query_string INTO text_content USING new;

	SELECT net.http_post(
		url := api_url,
		body := JSONB_BUILD_OBJECT(
            -- this model return 1536 dimensions by default
			'model', 'text-embedding-3-small',
			'input', text_content
		),
		headers := JSONB_BUILD_OBJECT(
            'Content-Type', 'application/json',
            'Authorization', 'Bearer ' || api_key
        )
	)
	INTO request_id;

	INSERT INTO net.embedding_requests (
		request_id, 
		table_name, 
		ai_provider
	) VALUES (request_id, schema_name || '.' || table_name, ai_provider);

	new.request_id = request_id;

	RETURN new;
END;
$$;