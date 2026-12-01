// Generated Code Do Not Modify
// package org.allbinary.game.configuration.event
#include "hbclass.ch"

CREATE CLASS GameInitializedListenerInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_GameInitializedListenerInterface_0 METHOD jm1()
   METHOD onGameInitialized_1(l_gameInitializedEvent)
ENDCLASS

CREATE CLASS GameInitializedListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameInitializedListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInitializedListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInitializedListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS GameInitializedListenerInterface
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS GameInitializedListenerInterface
   RETURN Self

    
METHOD onGameInitialized_1(l_gameInitializedEvent) CLASS GameInitializedListenerInterface
   Break( JR_AbstractMethod( "onGameInitialized" ) )
   RETURN NIL



