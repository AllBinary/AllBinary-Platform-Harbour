// Generated Code Do Not Modify
// package org.allbinary.game.input.event
#include "hbclass.ch"

CREATE CLASS UpGameKeyEventListenerInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_UpGameKeyEventListenerInterface_0 METHOD jm1()
   METHOD onUpGameKeyEvent_1(l_gameKeyEvent)
ENDCLASS

CREATE CLASS UpGameKeyEventListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UpGameKeyEventListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpGameKeyEventListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpGameKeyEventListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS UpGameKeyEventListenerInterface
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS UpGameKeyEventListenerInterface
   RETURN Self

    
METHOD onUpGameKeyEvent_1(l_gameKeyEvent) CLASS UpGameKeyEventListenerInterface
   Break( JR_AbstractMethod( "onUpGameKeyEvent" ) )
   RETURN NIL



