// Generated Code Do Not Modify
// package org.allbinary.game.input.event
#include "hbclass.ch"

CREATE CLASS PressGameKeyEventListenerInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_PressGameKeyEventListenerInterface_0 METHOD jm1()
   METHOD onPressGameKeyEvent_1(l_gameKeyEvent)
ENDCLASS

CREATE CLASS PressGameKeyEventListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PressGameKeyEventListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PressGameKeyEventListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PressGameKeyEventListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS PressGameKeyEventListenerInterface
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS PressGameKeyEventListenerInterface
   RETURN Self

    
METHOD onPressGameKeyEvent_1(l_gameKeyEvent) CLASS PressGameKeyEventListenerInterface
   Break( JR_AbstractMethod( "onPressGameKeyEvent" ) )
   RETURN NIL



