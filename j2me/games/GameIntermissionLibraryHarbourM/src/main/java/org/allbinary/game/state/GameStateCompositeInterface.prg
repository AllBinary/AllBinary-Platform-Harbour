// Generated Code Do Not Modify
// package org.allbinary.game.state
#include "hbclass.ch"

CREATE CLASS GameStateCompositeInterface INHERIT JObject
   METHOD jinit_GameStateCompositeInterface_0()
   METHOD setGameState_1(l_gameState)
   METHOD getGameState_0()
ENDCLASS

CREATE CLASS GameStateCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameStateCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameStateCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameStateCompositeInterface_jstatics
   RETURN Self

METHOD jinit_GameStateCompositeInterface_0() CLASS GameStateCompositeInterface
   RETURN Self

    
METHOD setGameState_1(l_gameState) CLASS GameStateCompositeInterface
   Break( JR_AbstractMethod( "setGameState" ) )
   RETURN NIL

    
METHOD getGameState_0() CLASS GameStateCompositeInterface
   Break( JR_AbstractMethod( "getGameState" ) )
   RETURN NIL



