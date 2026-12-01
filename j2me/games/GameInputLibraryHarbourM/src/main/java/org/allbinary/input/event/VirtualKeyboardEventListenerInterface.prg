// Generated Code Do Not Modify
// package org.allbinary.input.event
#include "hbclass.ch"

CREATE CLASS VirtualKeyboardEventListenerInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_VirtualKeyboardEventListen_b3946937e4 METHOD jm1()
   METHOD onVirtualKeyboardEvent_1(l_virtualKeyboardEvent)
ENDCLASS

CREATE CLASS VirtualKeyboardEventListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VirtualKeyboardEventListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VirtualKeyboardEventListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VirtualKeyboardEventListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS VirtualKeyboardEventListenerInterface
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS VirtualKeyboardEventListenerInterface
   RETURN Self

    
METHOD onVirtualKeyboardEvent_1(l_virtualKeyboardEvent) CLASS VirtualKeyboardEventListenerInterface
   Break( JR_AbstractMethod( "onVirtualKeyboardEvent" ) )
   RETURN NIL



