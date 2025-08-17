--------------------------------------------------------
--  DDL for View REPORT_FILTER_6B
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."REPORT_FILTER_6B" ("ID", "NAME", "TYPE", "FULL_ADDRESS", "CAUSE") AS 
  select                                                                        
    ID                                                                          
    , NAME                                                                      
    , TYPE                                                                      
    , FULL_ADDRESS                                                              
    , CAUSE                                                                     
from google_places                                                              
where                                                                           
    cause like '6B.%'
;
