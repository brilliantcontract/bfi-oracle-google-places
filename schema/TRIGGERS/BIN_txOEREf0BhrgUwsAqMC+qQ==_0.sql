--------------------------------------------------------
--  DDL for Trigger BIN$txOEREf0BhrgUwsAqMC+qQ==$0
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TRIGGER "GOOGLE_PLACES_SCH"."BIN$txOEREf0BhrgUwsAqMC+qQ==$0" BEFORE INSERT ON "GOOGLE_PLACES"                                             
FOR EACH ROW                                                                    
BEGIN                                                                           
  <<COLUMN_SEQUENCES>>                                                          
  BEGIN                                                                         
    IF INSERTING AND :NEW.ID IS NULL THEN                                       
      SELECT GOOGLE_PLACES_SEQ.NEXTVAL INTO :NEW.ID FROM SYS.DUAL;              
    END IF;                                                                     
  END COLUMN_SEQUENCES;                                                         
END;                     

/
ALTER TRIGGER "GOOGLE_PLACES_SCH"."BIN$txOEREf0BhrgUwsAqMC+qQ==$0" ENABLE;
