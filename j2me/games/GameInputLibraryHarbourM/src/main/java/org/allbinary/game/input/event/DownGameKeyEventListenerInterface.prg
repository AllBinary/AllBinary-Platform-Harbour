// Generated Code Do Not Modify
// package org.allbinary.game.input.event
#include "hbclass.ch"

CREATE CLASS DownGameKeyEventListenerInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_DownGameKeyEventListenerInterface_0 METHOD jm1()
   METHOD onDownGameKeyEvent_1(l_gameKeyEvent)
ENDCLASS

CREATE CLASS DownGameKeyEventListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DownGameKeyEventListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownGameKeyEventListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownGameKeyEventListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS DownGameKeyEventListenerInterface
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS DownGameKeyEventListenerInterface
   RETURN Self

    
METHOD onDownGameKeyEvent_1(l_gameKeyEvent) CLASS DownGameKeyEventListenerInterface
   Break( JR_AbstractMethod( "onDownGameKeyEvent" ) )
   RETURN NIL



