BEGIN;

-- Running upgrade 20260922_1600_educational_validation_traceability -> 20261123_1200

CREATE TABLE content_quarantine_20261123 (
            entity_type text NOT NULL,
            entity_id text NOT NULL,
            previous_review_status text NOT NULL,
            previous_reviewer_id uuid NULL,
            previous_reviewed_at timestamptz NULL,
            PRIMARY KEY (entity_type, entity_id)
        );

INSERT INTO content_quarantine_20261123
            (entity_type, entity_id, previous_review_status, previous_reviewer_id, previous_reviewed_at)
        SELECT 'diagnostic_item', item_id::text, review_status::text, reviewer_id, reviewed_at
        FROM diagnostic_items
        WHERE review_status::text IN ('approved', 'human_reviewed')
          AND (reviewer_id IN ('00000000-0000-0000-0000-000000000001'::uuid, '00000000-0000-0000-0000-000000000002'::uuid)
               OR (review_status::text = 'approved' AND source::text = 'llm_generated')
               OR (review_status::text = 'human_reviewed' AND reviewer_id IS NULL));

UPDATE diagnostic_items
        SET review_status = 'ai_generated', reviewer_id = NULL, reviewed_at = NULL
        WHERE item_id::text IN (
            SELECT entity_id FROM content_quarantine_20261123 WHERE entity_type = 'diagnostic_item'
        );

INSERT INTO content_quarantine_20261123
            (entity_type, entity_id, previous_review_status, previous_reviewer_id, previous_reviewed_at)
        SELECT 'lesson', id::text, review_status, reviewer_id, reviewed_at
        FROM lessons
        WHERE review_status IN ('approved', 'human_reviewed')
          AND (
              reviewer_id IN ('00000000-0000-0000-0000-000000000001'::uuid, '00000000-0000-0000-0000-000000000002'::uuid)
              OR (reviewer_id IS NULL AND (prompt_template_version IS NOT NULL OR review_status = 'human_reviewed'))
          );

UPDATE lessons
        SET review_status = 'ai_generated', reviewer_id = NULL, reviewed_at = NULL
        WHERE id IN (
            SELECT entity_id FROM content_quarantine_20261123 WHERE entity_type = 'lesson'
        );

UPDATE alembic_version SET version_num='20261123_1200' WHERE alembic_version.version_num = '20260922_1600_educational_validation_traceability';

COMMIT;
