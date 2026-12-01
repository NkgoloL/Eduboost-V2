BEGIN;

-- Running downgrade 20261123_1200 -> 20260922_1600_educational_validation_traceability

UPDATE diagnostic_items AS item
        SET review_status = quarantine.previous_review_status,
            reviewer_id = quarantine.previous_reviewer_id,
            reviewed_at = quarantine.previous_reviewed_at
        FROM content_quarantine_20261123 AS quarantine
        WHERE quarantine.entity_type = 'diagnostic_item'
          AND item.item_id::text = quarantine.entity_id;

UPDATE lessons AS lesson
        SET review_status = quarantine.previous_review_status,
            reviewer_id = quarantine.previous_reviewer_id,
            reviewed_at = quarantine.previous_reviewed_at
        FROM content_quarantine_20261123 AS quarantine
        WHERE quarantine.entity_type = 'lesson'
          AND lesson.id::text = quarantine.entity_id;

DROP TABLE content_quarantine_20261123;

UPDATE alembic_version SET version_num='20260922_1600_educational_validation_traceability' WHERE alembic_version.version_num = '20261123_1200';

COMMIT;
