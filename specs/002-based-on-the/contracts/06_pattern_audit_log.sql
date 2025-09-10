CREATE TABLE pattern_audit_log (
    id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
    pattern_id uuid REFERENCES extraction_patterns(id) ON DELETE CASCADE,
    user_id uuid REFERENCES auth.users(id) ON DELETE SET NULL,
    change TEXT NOT NULL,
    changed_at TIMESTAMPTZ DEFAULT now()
);