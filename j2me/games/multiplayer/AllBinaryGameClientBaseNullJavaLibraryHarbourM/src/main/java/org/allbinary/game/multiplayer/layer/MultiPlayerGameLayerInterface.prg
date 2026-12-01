// Generated Code Do Not Modify
// package org.allbinary.game.multiplayer.layer
#include "hbclass.ch"

CREATE CLASS MultiPlayerGameLayerInterface INHERIT JObject
   MESSAGE jinit_MultiPlayerGameLayerInterface_0 METHOD jm1()
   METHOD getMultiplayerBehavior_0()
ENDCLASS

CREATE CLASS MultiPlayerGameLayerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MultiPlayerGameLayerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultiPlayerGameLayerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultiPlayerGameLayerInterface_jstatics
   RETURN Self

METHOD jm1() CLASS MultiPlayerGameLayerInterface
   RETURN Self

    
METHOD getMultiplayerBehavior_0() CLASS MultiPlayerGameLayerInterface
   Break( JR_AbstractMethod( "getMultiplayerBehavior" ) )
   RETURN NIL



