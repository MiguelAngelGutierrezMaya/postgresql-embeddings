--
-- http_response triggers
--

--
-- after insert trigger
-- call the _http_response__handle_embedding_response function
-- to handle the embedding response
--
CREATE OR REPLACE TRIGGER trg__http_response__handle_embedding_response_after_insert
	AFTER INSERT
	ON net._http_response
	FOR EACH ROW
EXECUTE FUNCTION net._http_response__handle_embedding_response();
