--------------------------------------------------------
--  DDL for View MATCH_REPORT_ADD_REASONS_STATISTICS_VW
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."MATCH_REPORT_ADD_REASONS_STATISTICS_VW" ("ADD_REASON", "NUMBER_RECORDS") AS 
  SELECT
    add_reason as add_reason,
    COUNT(*) number_records
FROM
    merge_google_places_merged_final_file
GROUP BY
    add_reason
ORDER BY
    add_reason
;
