// Generated Code Do Not Modify
// package org.allbinary.game.input.event
#include "hbclass.ch"

CREATE CLASS DownKeyEventListenerInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_DownKeyEventListenerInterface_0 METHOD jm1()
   METHOD onDownKeyEvent_1(l_keyInteger)
   METHOD onDownKey_1(l_keyInteger)
ENDCLASS

CREATE CLASS DownKeyEventListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DownKeyEventListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownKeyEventListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownKeyEventListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS DownKeyEventListenerInterface
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS DownKeyEventListenerInterface
   RETURN Self

    
METHOD onDownKeyEvent_1(l_keyInteger) CLASS DownKeyEventListenerInterface
   Break( JR_AbstractMethod( "onDownKeyEvent" ) )
   RETURN NIL

    
METHOD onDownKey_1(l_keyInteger) CLASS DownKeyEventListenerInterface
   Break( JR_AbstractMethod( "onDownKey" ) )
   RETURN NIL



