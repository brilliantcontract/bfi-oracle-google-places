--------------------------------------------------------
--  DDL for View REPORT_RECORDS_MERGE_CAUSES_OF_OLD_AND_NEW_FILES
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."REPORT_RECORDS_MERGE_CAUSES_OF_OLD_AND_NEW_FILES" ("THE_LABEL", "NUMBER_RECORDS") AS 
  select 'Merged records without Google place ID' as the_label, (select count(*) from merge_export_vw where merge_reason = 'Merge by name, address, and city') number_records
    from dual
union all
    select 'Merged records with Google place ID' as the_label, (select count(*) from merge_export_vw where merge_reason = 'Merge by Google place ID') number_records
    from dual
union all
    select
        'Removed records with 2 Google ID' as the_label,
        (
            (select count(*) from MERGE_GOOGLE_PLACES_NEW_FINAL_FILE_BACKUP) +
            (select count(*) from MERGE_GOOGLE_PLACES_OLD_FINAL_FILE_BACKUP) -
            (
                (select count(*) from merge_export_vw where merge_reason = 'Merge by Google place ID') +
                (select count(*) from merge_export_vw where merge_reason = 'Merge by name, address, and city')
            ) -
            (select count(*) from merge_export_vw)
        ) number_records
    from dual
;
