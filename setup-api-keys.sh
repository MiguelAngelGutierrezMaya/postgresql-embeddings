#!/bin/bash

# Load environment variables from .env file
source .env

# Check if required variables are set
if [ -z "$GOOGLE_API_KEY" ] || [ -z "$OPENAI_API_KEY" ] || [ -z "$POSTGRES_USER" ] || [ -z "$POSTGRES_PASSWORD" ]; then
    echo "Error: Missing required environment variables in .env file"
    echo "Required: GOOGLE_API_KEY, OPENAI_API_KEY, POSTGRES_USER, POSTGRES_PASSWORD"
    exit 1
fi

# Setup API keys globally for the database
echo "Setting up API keys in PostgreSQL..."

docker-compose exec -e PGPASSWORD=$POSTGRES_PASSWORD postgres psql -U $POSTGRES_USER -d postgres -c "
-- Configure API keys globally for the database
ALTER DATABASE postgres SET app.google_api_key = '$GOOGLE_API_KEY';
ALTER DATABASE postgres SET app.openai_api_key = '$OPENAI_API_KEY';

-- Verify the configuration
SELECT 'API keys configured successfully:' as status;
SELECT 
    CASE WHEN current_setting('app.google_api_key', true) IS NOT NULL 
         THEN '✅ Google API Key: Configured' 
         ELSE '❌ Google API Key: Missing' 
    END as google_status,
    CASE WHEN current_setting('app.openai_api_key', true) IS NOT NULL 
         THEN '✅ OpenAI API Key: Configured' 
         ELSE '❌ OpenAI API Key: Missing' 
    END as openai_status;
"

echo ""
echo "✅ API keys configured globally for the database!"
echo "🔄 Embedding generation will happen automatically when you insert/update records"
echo "📊 Monitor requests in the net.embedding_requests table"
echo ""
echo "💡 Ready to use! Try inserting data into:"
echo "   • mooc.categories (uses Google Gemini embeddings)"
echo "   • mooc.users (uses OpenAI embeddings)"
