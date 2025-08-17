--
-- categories function
-- This function is used to generate the embedding 
-- input for the categories table, when a category is created
-- or updated
--
CREATE OR REPLACE FUNCTION mooc.categories__generate_embedding_input(
	category mooc.categories
)
	RETURNS TEXT
	LANGUAGE plpgsql
	IMMUTABLE
AS
$$
BEGIN
	RETURN '# ' || category.name || E'\n\n' || category.description;
END;
$$;

--
-- users function
-- This function is used to generate the embedding 
-- input for the users table, when a user is created
-- or updated
--
CREATE OR REPLACE FUNCTION mooc.users__generate_embedding_input(
	u mooc.users
)
	RETURNS TEXT
	LANGUAGE plpgsql
	IMMUTABLE
AS
$$
BEGIN
	RETURN '# ' || u.name || E'\n\n' || u.bio;
END;
$$;
