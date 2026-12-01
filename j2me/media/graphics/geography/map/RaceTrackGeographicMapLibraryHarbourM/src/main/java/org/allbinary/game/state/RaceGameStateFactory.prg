// Generated Code Do Not Modify
// package org.allbinary.game.state
#include "hbclass.ch"

CREATE CLASS RaceGameStateFactory INHERIT JObject
   VAR f_START_GAME_STATE
   VAR f_YELLOW_LIGHT_GAME_STATE
   VAR f_RED_LIGHT_GAME_STATE
   METHOD initFields_RaceGameStateFactory()
   METHOD jinit_RaceGameStateFactory_0()
ENDCLASS

CREATE CLASS RaceGameStateFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RaceGameStateFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RaceGameStateFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RaceGameStateFactory_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_RaceGameStateFactory() CLASS RaceGameStateFactory
   RaceGameStateFactory_jcls()
    ::f_START_GAME_STATE := GameStateFactory_jcls():getInstance_0():createGameState_1( e"START_GAME_STATE" )
    ::f_YELLOW_LIGHT_GAME_STATE := GameStateFactory_jcls():getInstance_0():createGameState_1( e"YELLOW_LIGHT_GAME_STATE" )
    ::f_RED_LIGHT_GAME_STATE := GameStateFactory_jcls():getInstance_0():createGameState_1( e"RED_LIGHT_GAME_STATE" )
   RETURN Self

METHOD jinit_RaceGameStateFactory_0() CLASS RaceGameStateFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RaceGameStateFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS RaceGameStateFactory_jstatics
        IF ( JR_Eq( RaceGameStateFactory_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            RaceGameStateFactory_jcls():f_instance := RaceGameStateFactory():jinit_RaceGameStateFactory_0()
        ENDIF
        RETURN RaceGameStateFactory_jcls():f_instance



