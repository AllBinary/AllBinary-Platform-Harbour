// Generated Code Do Not Modify
// package org.allbinary.game.midlet
#include "hbclass.ch"

CREATE CLASS GameMidletEventListener INHERIT JObject
   METHOD jifaces()
   METHOD jinit_GameMidletEventListener_0()
   METHOD onGameEnd_1(l_eventObject)
ENDCLASS

CREATE CLASS GameMidletEventListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameMidletEventListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameMidletEventListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameMidletEventListener_jstatics
   RETURN Self

METHOD jifaces() CLASS GameMidletEventListener
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jinit_GameMidletEventListener_0() CLASS GameMidletEventListener
   RETURN Self

    
METHOD onGameEnd_1(l_eventObject) CLASS GameMidletEventListener
   Break( JR_AbstractMethod( "onGameEnd" ) )
   RETURN NIL



