--------------------------------------------------------
--  DDL for View MERGE_REPORT_STATISTCS_ON_FINAL_FILES_VW
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."MERGE_REPORT_STATISTCS_ON_FINAL_FILES_VW" ("LABEL", "COUNTER") AS 
  SELECT
    'Number of records in the new final file' AS label,
    COUNT(*)                           AS counter
FROM
    merge_google_places_new_final_file_backup
UNION ALL
SELECT
    'Number of records in the old final file' AS label,
    COUNT(*)                           AS counter
FROM
    merge_google_places_old_final_file_backup
UNION ALL
SELECT
    'Number of records in the merged final file' AS label,
    COUNT(*)                              AS counter
FROM
    merge_google_places_merged_final_file
;
