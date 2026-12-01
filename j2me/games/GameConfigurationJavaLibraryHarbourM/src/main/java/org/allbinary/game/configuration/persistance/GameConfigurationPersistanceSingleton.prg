// Generated Code Do Not Modify
// package org.allbinary.game.configuration.persistance
#include "hbclass.ch"

CREATE CLASS GameConfigurationPersistanceSingleton INHERIT KeyValuePersistance
   MESSAGE initFields_GameConfigurationPers_309cbb485b METHOD jm1()
   MESSAGE jinit_GameConfigurationPersistan_ae7bae9473 METHOD jm2()
ENDCLASS

CREATE CLASS GameConfigurationPersistanceSingleton_jstatics
   VAR f_GAME_PERSISTANCE
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameConfigurationPersistanceSingleton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameConfigurationPersistanceSingleton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameConfigurationPersistanceSingleton_jstatics
    ::f_GAME_PERSISTANCE := GameConfigurationPersistanceSingleton():jinit_GameConfigurationPersistan_ae7bae9473()
   RETURN Self

METHOD jm1() CLASS GameConfigurationPersistanceSingleton
   GameConfigurationPersistanceSingleton_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS GameConfigurationPersistanceSingleton_jstatics
        RETURN GameConfigurationPersistanceSingleton_jcls():f_GAME_PERSISTANCE

    
METHOD jm2() CLASS GameConfigurationPersistanceSingleton
        ::KeyValuePersistance:jinit_KeyValuePersistance_1( GamePersistanceStrings_jcls():getInstance_0():f_SAVED_GAME_CONFIGURATION_RECORD_ID )
        ::initFields_GameConfigurationPers_309cbb485b()
   RETURN Self



