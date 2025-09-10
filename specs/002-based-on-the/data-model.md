# Data Flow

## Single Document Processing

1.  **Trigger**: Webhook from React frontend with `document_text` and `pattern_id`.
2.  **N8N Workflow**:
    *   Receives the webhook.
    *   Calls the Supabase API to get the pattern definition.
    *   Applies the pattern to the document text.
    *   If successful, stores the result in the `extractions` table in Supabase.
    *   If it fails, triggers the AI Fallback Workflow.
3.  **Supabase**:
    *   Stores the extraction result.
    *   Notifies the frontend via realtime subscription.

## AI Fallback

1.  **Trigger**: Called by the Single Document Processing workflow.
2.  **N8N Workflow**:
    *   Receives the failed extraction, original text, and expected structure.
    *   Calls the OpenAI API to perform structured extraction.
    *   Stores the AI-generated result in the `extractions` table with a confidence score.
3.  **Supabase**:
    *   Stores the AI-generated extraction result.
    *   Notifies the frontend via realtime subscription.