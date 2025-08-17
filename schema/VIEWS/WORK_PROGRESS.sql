--------------------------------------------------------
--  DDL for View WORK_PROGRESS
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."WORK_PROGRESS" ("PROGRESS_IN_PERCENT", "NAME") AS 
  select                                                                        
    (                                                                           
        SELECT count(count(*))                                                  
        FROM google_places                                                 
        WHERE                                                                   
            (                                                                   
                cause IS NULL                                                   
                OR cause LIKE '2.%'                                             
                OR cause LIKE '6.%'                                             
            )                                                                   
            AND (                                                               
                google_place_code IS NOT NULL                                   
                OR name_full_address_hash IN (select name_full_address_hash from place_codes)                                                       
            )                                                                   
        GROUP BY                                                                
            name_full_address_hash                                              
    ) PROGRESS_IN_PERCENT                                                       
    , 'Done' name                                                               
from dual group by 'Done'                                                       
                                                                                
union all                                                                       
                                                                                
select                                                                          
    (                                                                           
        SELECT count(count(*))                                                  
        FROM google_places                                                 
        WHERE                                                                   
            (                                                                   
                cause IS NULL                                                   
                OR cause LIKE '2.%'                                             
                OR cause LIKE '6.%'                                             
            )                                                                   
            AND google_place_code IS NULL                                       
            AND name_full_address_hash NOT IN (select name_full_address_hash from place_codes)                                                      
        GROUP BY                                                                
            name_full_address_hash                                              
    ) PROGRESS_IN_PERCENT                                                       
    , 'To do' name                                                              
from dual group by 'Done'
;
