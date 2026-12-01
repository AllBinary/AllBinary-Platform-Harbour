// Generated Code Do Not Modify
// package org.allbinary.logic.util.event.handler
#include "hbclass.ch"

CREATE CLASS BasicEventHandlerInterface INHERIT JObject
   METHOD jinit_BasicEventHandlerInterface_0()
   METHOD addListenerInterface_1(l_eventListenerInterface)
   METHOD addListeners_1(l_basicArrayList)
   METHOD fireEvent_1(l_eventObject)
   METHOD removeAllListeners_0()
   METHOD removeListener_1(l_eventListenerInterface)
ENDCLASS

CREATE CLASS BasicEventHandlerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicEventHandlerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicEventHandlerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicEventHandlerInterface_jstatics
   RETURN Self

METHOD jinit_BasicEventHandlerInterface_0() CLASS BasicEventHandlerInterface
   RETURN Self

    
METHOD addListenerInterface_1(l_eventListenerInterface) CLASS BasicEventHandlerInterface
   Break( JR_AbstractMethod( "addListenerInterface" ) )
   RETURN NIL

    
METHOD addListeners_1(l_basicArrayList) CLASS BasicEventHandlerInterface
   Break( JR_AbstractMethod( "addListeners" ) )
   RETURN NIL

    
METHOD fireEvent_1(l_eventObject) CLASS BasicEventHandlerInterface
   Break( JR_AbstractMethod( "fireEvent" ) )
   RETURN NIL

    
METHOD removeAllListeners_0() CLASS BasicEventHandlerInterface
   Break( JR_AbstractMethod( "removeAllListeners" ) )
   RETURN NIL

    
METHOD removeListener_1(l_eventListenerInterface) CLASS BasicEventHandlerInterface
   Break( JR_AbstractMethod( "removeListener" ) )
   RETURN NIL



