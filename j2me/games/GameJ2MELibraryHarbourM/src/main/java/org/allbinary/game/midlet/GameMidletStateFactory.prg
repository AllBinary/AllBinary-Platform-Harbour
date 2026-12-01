// Generated Code Do Not Modify
// package org.allbinary.game.midlet
#include "hbclass.ch"

CREATE CLASS GameMidletStateFactory INHERIT JObject
   VAR f_logUtil
   VAR f_currentGameState
   METHOD initFields_GameMidletStateFactory()
   METHOD jinit_GameMidletStateFactory_0()
   METHOD getCurrentGameState_0()
   METHOD setCurrentGameState_1(l_currentGameState)
ENDCLASS

CREATE CLASS GameMidletStateFactory_jstatics
   VAR f_INSTANCE
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameMidletStateFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameMidletStateFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameMidletStateFactory_jstatics
    ::f_INSTANCE := GameMidletStateFactory():jinit_GameMidletStateFactory_0()
   RETURN Self

METHOD initFields_GameMidletStateFactory() CLASS GameMidletStateFactory
   GameMidletStateFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_currentGameState := GameStateFactory_jcls():getInstance_0():f_NO_GAME_STATE
   RETURN Self

    
METHOD jinit_GameMidletStateFactory_0() CLASS GameMidletStateFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GameMidletStateFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS GameMidletStateFactory_jstatics
        RETURN GameMidletStateFactory_jcls():f_INSTANCE

    
METHOD getCurrentGameState_0() CLASS GameMidletStateFactory
        RETURN Self:f_currentGameState

    
METHOD setCurrentGameState_1(l_currentGameState) CLASS GameMidletStateFactory
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_CURRENT ):append_1( e" GameState: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_currentGameState ) ):toString_0(), Self, e"setCurrentGameState" )
        Self:f_currentGameState := l_currentGameState
    RETURN NIL



