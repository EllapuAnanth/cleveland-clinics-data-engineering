
DO $$
DECLARE
    table_name_value TEXT;
    column_name_value TEXT;
    null_count BIGINT;
    total_nulls BIGINT := 0;
BEGIN
    RAISE NOTICE '--- NULL VALIDATION RESULTS ---';

    FOR table_name_value, column_name_value IN
        SELECT c.table_name, c.column_name
        FROM information_schema.columns c
        WHERE c.table_schema = 'hospital'
          AND c.table_name IN (
              'patients',
              'appointments',
              'doctors',
              'branches',
              'billing',
              'lab_reports',
              'prescriptions',
              'surgeries'
          )
        ORDER BY c.table_name, c.ordinal_position
    LOOP
        EXECUTE format(
            'SELECT COUNT(*) FROM hospital.%I WHERE %I IS NULL',
            table_name_value,
            column_name_value
        )
        INTO null_count;

        IF null_count > 0 THEN
            RAISE NOTICE 'Table: %, Column: %, NULLs: %',
                table_name_value, column_name_value, null_count;

            total_nulls := total_nulls + null_count;
        END IF;
    END LOOP;

    RAISE NOTICE '-------------------------------';
    RAISE NOTICE 'Total NULL values: %', total_nulls;
    RAISE NOTICE 'NULL validation completed.';
END $$;
