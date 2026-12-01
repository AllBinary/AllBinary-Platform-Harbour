// Generated Code Do Not Modify
// package org.allbinary.game.configuration.persistance
#include "hbclass.ch"

CREATE CLASS GamePersistanceSingleton INHERIT KeyValuePersistance
   METHOD initFields_GamePersistanceSingleton()
   METHOD jinit_GamePersistanceSingleton_0()
ENDCLASS

CREATE CLASS GamePersistanceSingleton_jstatics
   VAR f_GAME_PERSISTANCE
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GamePersistanceSingleton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GamePersistanceSingleton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GamePersistanceSingleton_jstatics
    ::f_GAME_PERSISTANCE := GamePersistanceSingleton():jinit_GamePersistanceSingleton_0()
   RETURN Self

METHOD initFields_GamePersistanceSingleton() CLASS GamePersistanceSingleton
   GamePersistanceSingleton_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS GamePersistanceSingleton_jstatics
        RETURN GamePersistanceSingleton_jcls():f_GAME_PERSISTANCE

    
METHOD jinit_GamePersistanceSingleton_0() CLASS GamePersistanceSingleton
        ::KeyValuePersistance:jinit_KeyValuePersistance_1( GamePersistanceStrings_jcls():getInstance_0():f_SAVED_GAME_RECORD_ID )
        ::initFields_GamePersistanceSingleton()
   RETURN Self



