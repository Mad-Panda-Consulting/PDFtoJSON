CREATE TABLE pattern_steps (
    id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
    pattern_id uuid REFERENCES extraction_patterns(id) ON DELETE CASCADE,
    "order" INT NOT NULL,
    step_type TEXT NOT NULL,
    config JSONB NOT NULL
);