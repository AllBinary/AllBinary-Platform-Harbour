// Generated Code Do Not Modify
// package org.allbinary.game.rts.technology.event
#include "hbclass.ch"

CREATE CLASS TechEventHandler INHERIT BasicEventHandler
   METHOD initFields_TechEventHandler()
   METHOD jinit_TechEventHandler_0()
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS TechEventHandler_jstatics
   VAR f_eventHandler
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TechEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TechEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TechEventHandler_jstatics
    ::f_eventHandler := TechEventHandler():jinit_TechEventHandler_0()
   RETURN Self

METHOD initFields_TechEventHandler() CLASS TechEventHandler
   TechEventHandler_jcls()
   RETURN Self

    
METHOD jinit_TechEventHandler_0() CLASS TechEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_TechEventHandler()
   RETURN Self

    
METHOD getInstance_0() CLASS TechEventHandler_jstatics
        RETURN TechEventHandler_jcls():f_eventHandler

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS TechEventHandler
   LOCAL l_techEventListenerInterface
        l_techEventListenerInterface := (l_eventListenerInterface)
        l_techEventListenerInterface:onTechEvent_1( l_eventObject )
    RETURN NIL



