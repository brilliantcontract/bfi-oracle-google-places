--------------------------------------------------------
--  DDL for Materialized View MERGE_DOUBLE_GOOGLE_PLACE_IDS_ALL_MV
--------------------------------------------------------

  CREATE MATERIALIZED VIEW "GOOGLE_PLACES_SCH"."MERGE_DOUBLE_GOOGLE_PLACE_IDS_ALL_MV" ("GOOGLE_PLACE_ID_ORIGINAL", "GOOGLE_PLACE_ID_SINGLE", "GOOGLE_PLACE_ID_FIRST", "GOOGLE_PLACE_ID_SECOND")
  ORGANIZATION HEAP PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "SYSTEM" 
  BUILD IMMEDIATE
  USING INDEX 
  REFRESH FORCE ON DEMAND
  USING DEFAULT LOCAL ROLLBACK SEGMENT
  USING ENFORCED CONSTRAINTS DISABLE ON QUERY COMPUTATION DISABLE QUERY REWRITE
  AS WITH tb1 AS (
        SELECT
            *
        FROM
            merge_google_places_merged_final_file
        WHERE
            google_place_id LIKE '%,%'
        UNION ALL
        SELECT
            *
        FROM
            merge_google_places_merged_final_file
        WHERE
            google_place_id IN (
                SELECT
                    TRIM(regexp_replace(google_place_id, ',.+', ''))
                FROM
                    merge_google_places_merged_final_file
                WHERE
                    google_place_id LIKE '%,%'
            )
            AND google_place_id NOT LIKE '%,%'
        UNION ALL
        SELECT
            *
        FROM
            merge_google_places_merged_final_file
        WHERE
            google_place_id IN (
                SELECT
                    TRIM(regexp_replace(google_place_id, '.+,', ''))
                FROM
                    merge_google_places_merged_final_file
                WHERE
                    google_place_id LIKE '%,%'
            )
            AND google_place_id NOT LIKE '%,%'
    )
    SELECT
        google_place_id google_place_id_original,
        CASE
            WHEN instr(google_place_id, ',') = 0 THEN
                google_place_id
            ELSE
                NULL
        END             AS google_place_id_single,
        CASE
            WHEN instr(google_place_id, ',') > 0 THEN
                TRIM(regexp_replace(google_place_id, ',.+', ''))
            ELSE
                NULL
        END             AS google_place_id_first,
        CASE
            WHEN instr(google_place_id, ',') > 0 THEN
                TRIM(regexp_replace(google_place_id, '.+,', ''))
            ELSE
                NULL
        END             AS google_place_id_second
    FROM
        tb1
    ;

   COMMENT ON MATERIALIZED VIEW "GOOGLE_PLACES_SCH"."MERGE_DOUBLE_GOOGLE_PLACE_IDS_ALL_MV"  IS 'snapshot table for snapshot GOOGLE_PLACES_SCH.MERGE_DOUBLE_GOOGLE_PLACE_IDS_ALL_MV';
