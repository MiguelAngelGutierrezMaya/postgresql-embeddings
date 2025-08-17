CREATE OR REPLACE FUNCTION net._http_response__handle_embedding_response(
)
	RETURNS TRIGGER
	LANGUAGE plpgsql
AS
$$
DECLARE
	embedding_array FLOAT[];
	table_name_with_schema TEXT;
	ai_provider_value TEXT;
BEGIN
	SELECT ai_provider, table_name 
		FROM net.embedding_requests 
	WHERE request_id = new.id 
	INTO ai_provider_value, table_name_with_schema;

	IF ai_provider_value = 'google' THEN
		RAISE LOG 'Google embedding response: %', new.content;

		SELECT ARRAY_AGG(e::DOUBLE PRECISION)
		INTO embedding_array
		FROM JSONB_ARRAY_ELEMENTS_TEXT(new.content::jsonb -> 'embedding' -> 'values') AS e;
	ELSIF ai_provider_value = 'openai' THEN
		RAISE LOG 'OpenAI embedding response: %', new.content;

		SELECT ARRAY_AGG(e::DOUBLE PRECISION)
		INTO embedding_array
		FROM JSONB_ARRAY_ELEMENTS_TEXT(new.content::jsonb -> 'data' -> 0 -> 'embedding') AS e;
	ELSE
		RAISE EXCEPTION 'Invalid AI provider: %', ai_provider_value;
	END IF;

	EXECUTE FORMAT('UPDATE %s SET embedding = $1::vector WHERE request_id = $2', table_name_with_schema)
		USING embedding_array, new.id;
	RETURN new;
END;
$$;
