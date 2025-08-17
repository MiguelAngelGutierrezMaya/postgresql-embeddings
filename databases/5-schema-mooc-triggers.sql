--
-- categories triggers
--

--
-- before insert trigger
-- call the generate_google_embedding function
-- to generate embedding asynchronously
--
CREATE OR REPLACE TRIGGER trg__categories__generate_embedding_before_insert
	BEFORE INSERT
	ON mooc.categories
	FOR EACH ROW
EXECUTE FUNCTION generate_google_embedding(
	'mooc.categories__generate_embedding_input', 
	'google'
);

--
-- before update trigger
-- call the generate_google_embedding function
-- to generate embedding asynchronously
-- Note: ONLY if name and description are updated
--
CREATE OR REPLACE TRIGGER trg__categories__generate_embedding_before_update
	BEFORE UPDATE OF name, description
	ON mooc.categories
	FOR EACH ROW
EXECUTE FUNCTION generate_google_embedding(
	'mooc.categories__generate_embedding_input', 
	'google'
);

--
-- users triggers
--

--
-- before insert trigger
-- call the generate_openai_embedding function
-- to generate embedding asynchronously
--
CREATE OR REPLACE TRIGGER trg__users__generate_embedding_before_insert
	BEFORE INSERT
	ON mooc.users
	FOR EACH ROW
EXECUTE FUNCTION generate_openai_embedding(
	'mooc.users__generate_embedding_input', 
	'openai'
);

--
-- before update trigger
-- call the generate_openai_embedding function
-- to generate embedding asynchronously
-- Note: ONLY if name and bio are updated
--
CREATE OR REPLACE TRIGGER trg__users__generate_embedding_before_update
	BEFORE UPDATE OF name, bio
	ON mooc.users
	FOR EACH ROW
EXECUTE FUNCTION generate_openai_embedding(
	'mooc.users__generate_embedding_input', 
	'openai'
);
