-- Some existing local schemas already have this column.
SET @brand_logo_migration = (
    SELECT IF(COUNT(*) = 0,
        'ALTER TABLE brand ADD COLUMN logo_public_id VARCHAR(255) NULL',
        'SELECT 1')
    FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'brand'
      AND COLUMN_NAME = 'logo_public_id'
);

PREPARE brand_logo_statement FROM @brand_logo_migration;
EXECUTE brand_logo_statement;
DEALLOCATE PREPARE brand_logo_statement;
