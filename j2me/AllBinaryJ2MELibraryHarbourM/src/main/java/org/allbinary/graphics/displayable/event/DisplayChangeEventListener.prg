// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable.event
#include "hbclass.ch"

CREATE CLASS DisplayChangeEventListener INHERIT JObject
   METHOD jifaces()
   METHOD jinit_DisplayChangeEventListener_0()
   METHOD onDisplayChangeEvent_1(l_displayChangeEvent)
ENDCLASS

CREATE CLASS DisplayChangeEventListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DisplayChangeEventListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DisplayChangeEventListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DisplayChangeEventListener_jstatics
   RETURN Self

METHOD jifaces() CLASS DisplayChangeEventListener
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jinit_DisplayChangeEventListener_0() CLASS DisplayChangeEventListener
   RETURN Self

    
METHOD onDisplayChangeEvent_1(l_displayChangeEvent) CLASS DisplayChangeEventListener
   Break( JR_AbstractMethod( "onDisplayChangeEvent" ) )
   RETURN NIL



