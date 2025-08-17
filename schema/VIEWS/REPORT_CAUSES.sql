--------------------------------------------------------
--  DDL for View REPORT_CAUSES
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."REPORT_CAUSES" ("CAUSE", "TOTAL_PLACES") AS 
  select
    nvl(cause, 'Place without any couse (accepted place in the final file)') cause,
    count(*) total_places
from google_places
group by cause
order by cause
;
