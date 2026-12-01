// Generated Code Do Not Modify
// package org.allbinary.logic.util.event
#include "hbclass.ch"

CREATE CLASS EventListenerInterface INHERIT JObject
   METHOD jinit_EventListenerInterface_0()
   METHOD onEvent_1(l_eventObject)
ENDCLASS

CREATE CLASS EventListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EventListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EventListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EventListenerInterface_jstatics
   RETURN Self

METHOD jinit_EventListenerInterface_0() CLASS EventListenerInterface
   RETURN Self

    
METHOD onEvent_1(l_eventObject) CLASS EventListenerInterface
   Break( JR_AbstractMethod( "onEvent" ) )
   RETURN NIL



