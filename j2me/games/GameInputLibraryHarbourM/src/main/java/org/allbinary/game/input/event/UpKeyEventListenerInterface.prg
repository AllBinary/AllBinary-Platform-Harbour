// Generated Code Do Not Modify
// package org.allbinary.game.input.event
#include "hbclass.ch"

CREATE CLASS UpKeyEventListenerInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_UpKeyEventListenerInterface_0()
   METHOD onUpKeyEvent_1(l_keyAsInteger)
ENDCLASS

CREATE CLASS UpKeyEventListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UpKeyEventListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpKeyEventListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpKeyEventListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS UpKeyEventListenerInterface
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jinit_UpKeyEventListenerInterface_0() CLASS UpKeyEventListenerInterface
   RETURN Self

    
METHOD onUpKeyEvent_1(l_keyAsInteger) CLASS UpKeyEventListenerInterface
   Break( JR_AbstractMethod( "onUpKeyEvent" ) )
   RETURN NIL



