ALTER TABLE health_checks
ADD COLUMN created_at TIMESTAMPTZ DEFAULT now();