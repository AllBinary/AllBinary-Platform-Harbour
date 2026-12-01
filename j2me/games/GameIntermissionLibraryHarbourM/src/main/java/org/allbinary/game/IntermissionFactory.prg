// Generated Code Do Not Modify
// package org.allbinary.game
#include "hbclass.ch"

CREATE CLASS IntermissionFactory INHERIT JObject
   VAR f_START_LEVEL_INTERMISSION_GAME_STATE
   VAR f_WAIT_LEVEL_INTERMISSION_GAME_STATE
   VAR f_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE
   VAR f_SHOW_HIGH_SCORE_LEVEL_INTERMIS_c5edd86bb2
   METHOD initFields_IntermissionFactory()
   METHOD jinit_IntermissionFactory_0()
ENDCLASS

CREATE CLASS IntermissionFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION IntermissionFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IntermissionFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IntermissionFactory_jstatics
    ::f_instance := IntermissionFactory():jinit_IntermissionFactory_0()
   RETURN Self

METHOD initFields_IntermissionFactory() CLASS IntermissionFactory
   IntermissionFactory_jcls()
    ::f_START_LEVEL_INTERMISSION_GAME_STATE := GameStateFactory_jcls():getInstance_0():createGameState_1( e"START_LEVEL_INTERMISSION_GAME_STATE" )
    ::f_WAIT_LEVEL_INTERMISSION_GAME_STATE := GameStateFactory_jcls():getInstance_0():createGameState_1( e"WAIT_LEVEL_INTERMISSION_GAME_STATE" )
    ::f_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE := GameStateFactory_jcls():getInstance_0():createGameState_1( e"SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE" )
    ::f_SHOW_HIGH_SCORE_LEVEL_INTERMIS_c5edd86bb2 := GameStateFactory_jcls():getInstance_0():createGameState_1( e"SHOW_HIGH_SCORE_LEVEL_INTERMISSI_25d492c28b" )
   RETURN Self

METHOD jinit_IntermissionFactory_0() CLASS IntermissionFactory
   ::JObject:jinit_JObject_0()
   ::initFields_IntermissionFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS IntermissionFactory_jstatics
        RETURN IntermissionFactory_jcls():f_instance



