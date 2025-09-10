CREATE TABLE extractions (
    id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
    user_id uuid REFERENCES auth.users(id) ON DELETE CASCADE,
    pattern_id uuid REFERENCES extraction_patterns(id) ON DELETE CASCADE,
    sample_document_id uuid REFERENCES sample_documents(id) ON DELETE CASCADE,
    success BOOLEAN NOT NULL,
    execution_time_ms INT,
    output JSONB,
    created_at TIMESTAMPTZ DEFAULT now()
);