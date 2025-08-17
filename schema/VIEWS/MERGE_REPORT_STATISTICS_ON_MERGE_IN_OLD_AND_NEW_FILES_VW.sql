--------------------------------------------------------
--  DDL for View MERGE_REPORT_STATISTICS_ON_MERGE_IN_OLD_AND_NEW_FILES_VW
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."MERGE_REPORT_STATISTICS_ON_MERGE_IN_OLD_AND_NEW_FILES_VW" ("FILE_WITH_MERGED_RECORDS", "NUMBER_RECORDS") AS 
  SELECT
    'Remaining Google place ID in New file' File_with_merged_records,
    COUNT(*) number_records
FROM
    merge_report_merged_duplactes_in_new_final_file_by_google_place_id_vw
union all
SELECT
    'Remaining Google place ID in Old file' File_with_merged_records,
    COUNT(*) number_records
FROM
    merge_report_merged_duplactes_in_old_final_file_by_google_place_id_vw
;
