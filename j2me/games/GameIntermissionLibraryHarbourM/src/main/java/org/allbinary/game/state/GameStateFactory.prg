// Generated Code Do Not Modify
// package org.allbinary.game.state
#include "hbclass.ch"

CREATE CLASS GameStateFactory INHERIT JObject
   VAR f_index INIT 0
   VAR f_NO_GAME_STATE
   VAR f_PLAYING_GAME_STATE
   VAR f_SHOW_END_RESULT_GAME_STATE
   VAR f_SHOW_HIGH_SCORE_GAME_STATE
   METHOD initFields_GameStateFactory()
   METHOD jinit_GameStateFactory_0()
   METHOD createGameState_1(l_name)
ENDCLASS

CREATE CLASS GameStateFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameStateFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameStateFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameStateFactory_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_GameStateFactory() CLASS GameStateFactory
   GameStateFactory_jcls()
    ::f_index := 0
    ::f_NO_GAME_STATE := ::createGameState_1( e"NO_GAME_STATE" )
    ::f_PLAYING_GAME_STATE := ::createGameState_1( e"PLAYING_GAME_STATE" )
    ::f_SHOW_END_RESULT_GAME_STATE := ::createGameState_1( e"SHOW_END_RESULT_GAME_STATE" )
    ::f_SHOW_HIGH_SCORE_GAME_STATE := ::createGameState_1( e"SHOW_HIGH_SCORE_GAME_STATE" )
   RETURN Self

    
METHOD getInstance_0() CLASS GameStateFactory_jstatics
        IF ( JR_Eq( GameStateFactory_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            GameStateFactory_jcls():f_instance := GameStateFactory():jinit_GameStateFactory_0()
        ENDIF
        RETURN GameStateFactory_jcls():f_instance

    
METHOD jinit_GameStateFactory_0() CLASS GameStateFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GameStateFactory()
   RETURN Self

    
METHOD createGameState_1(l_name) CLASS GameStateFactory
        RETURN GameState():jinit_GameState_2( l_name, ( Self:f_index++ ) )



