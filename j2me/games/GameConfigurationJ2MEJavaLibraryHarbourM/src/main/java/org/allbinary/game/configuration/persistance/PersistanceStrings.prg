// Generated Code Do Not Modify
// package org.allbinary.game.configuration.persistance
#include "hbclass.ch"

CREATE CLASS PersistanceStrings INHERIT JObject
   VAR f_SAVING
   VAR f_NUMBER_OF_RECORDS
   VAR f_LOADING_ID
   VAR f_LOAD_ALL
   VAR f_DELETING_WITH_ID
   VAR f_CLOSING_RECORDSTORE
   VAR f_NOT_SAVING
   VAR f_ERROR_LOADING
   VAR f_ERROR_LOADING_ID
   VAR f_ID
   VAR f_GAME_ACTION_INPUT
   METHOD initFields_PersistanceStrings()
   METHOD jinit_PersistanceStrings_0()
ENDCLASS

CREATE CLASS PersistanceStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PersistanceStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PersistanceStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PersistanceStrings_jstatics
    ::f_instance := PersistanceStrings():jinit_PersistanceStrings_0()
   RETURN Self

METHOD initFields_PersistanceStrings() CLASS PersistanceStrings
   PersistanceStrings_jcls()
    ::f_SAVING := e"Saving: "
    ::f_NUMBER_OF_RECORDS := e"Number of records: "
    ::f_LOADING_ID := e"Loading data with id: "
    ::f_LOAD_ALL := e"loadAll"
    ::f_DELETING_WITH_ID := e"Deleting data with id: "
    ::f_CLOSING_RECORDSTORE := e"Closing RecordStore"
    ::f_NOT_SAVING := e"Not Saving: "
    ::f_ERROR_LOADING := e"Error Loading gameActionInput: "
    ::f_ERROR_LOADING_ID := e"Error Loading id: "
    ::f_ID := e" id: "
    ::f_GAME_ACTION_INPUT := e" GameActionInput: "
   RETURN Self

METHOD jinit_PersistanceStrings_0() CLASS PersistanceStrings
   ::JObject:jinit_JObject_0()
   ::initFields_PersistanceStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS PersistanceStrings_jstatics
        RETURN PersistanceStrings_jcls():f_instance



