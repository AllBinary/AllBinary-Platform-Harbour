// Generated Code Do Not Modify
// package org.allbinary.game.configuration.persistance
#include "hbclass.ch"

CREATE CLASS GamePersistanceStrings INHERIT JObject
   VAR f_SAVED_GAME_RECORD_ID
   VAR f_SAVED_GAME_CONFIGURATION_RECORD_ID
   VAR f_DEFAULT_INPUT_MAPPING_RECORD_ID
   VAR f_SAVED_INPUT_CONFIGURATION_RECORD_ID
   METHOD initFields_GamePersistanceStrings()
   METHOD jinit_GamePersistanceStrings_0()
ENDCLASS

CREATE CLASS GamePersistanceStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GamePersistanceStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GamePersistanceStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GamePersistanceStrings_jstatics
    ::f_instance := GamePersistanceStrings():jinit_GamePersistanceStrings_0()
   RETURN Self

METHOD initFields_GamePersistanceStrings() CLASS GamePersistanceStrings
   GamePersistanceStrings_jcls()
    ::f_SAVED_GAME_RECORD_ID := e"_SG"
    ::f_SAVED_GAME_CONFIGURATION_RECORD_ID := e"_SGC"
    ::f_DEFAULT_INPUT_MAPPING_RECORD_ID := e"_DIM"
    ::f_SAVED_INPUT_CONFIGURATION_RECORD_ID := e"_SIC"
   RETURN Self

METHOD jinit_GamePersistanceStrings_0() CLASS GamePersistanceStrings
   ::JObject:jinit_JObject_0()
   ::initFields_GamePersistanceStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS GamePersistanceStrings_jstatics
        RETURN GamePersistanceStrings_jcls():f_instance



