// Generated Code Do Not Modify
// package org.allbinary.logic.util.event.handler
#include "hbclass.ch"

CREATE CLASS BasicCompositeEventHandlerInterface INHERIT JObject
   MESSAGE jinit_BasicCompositeEventHandlerInterface_0 METHOD jm1()
   METHOD getEventHandler_0()
   METHOD setEventHandler_1(l_basicEventHandlerInterface)
ENDCLASS

CREATE CLASS BasicCompositeEventHandlerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicCompositeEventHandlerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicCompositeEventHandlerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicCompositeEventHandlerInterface_jstatics
   RETURN Self

METHOD jm1() CLASS BasicCompositeEventHandlerInterface
   RETURN Self

    
METHOD getEventHandler_0() CLASS BasicCompositeEventHandlerInterface
   Break( JR_AbstractMethod( "getEventHandler" ) )
   RETURN NIL

    
METHOD setEventHandler_1(l_basicEventHandlerInterface) CLASS BasicCompositeEventHandlerInterface
   Break( JR_AbstractMethod( "setEventHandler" ) )
   RETURN NIL



