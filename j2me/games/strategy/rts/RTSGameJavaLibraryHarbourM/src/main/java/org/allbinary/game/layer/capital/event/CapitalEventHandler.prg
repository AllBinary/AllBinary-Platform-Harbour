// Generated Code Do Not Modify
// package org.allbinary.game.layer.capital.event
#include "hbclass.ch"

CREATE CLASS CapitalEventHandler INHERIT BasicEventHandler
   METHOD initFields_CapitalEventHandler()
   METHOD jinit_CapitalEventHandler_0()
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS CapitalEventHandler_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CapitalEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CapitalEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CapitalEventHandler_jstatics
   RETURN Self

METHOD initFields_CapitalEventHandler() CLASS CapitalEventHandler
   CapitalEventHandler_jcls()
   RETURN Self

    
METHOD jinit_CapitalEventHandler_0() CLASS CapitalEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_CapitalEventHandler()
   RETURN Self

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS CapitalEventHandler
   LOCAL l_capitalEventListenerInterface
        l_capitalEventListenerInterface := (l_eventListenerInterface)
        l_capitalEventListenerInterface:onCapitalChangeEvent_1( l_eventObject )
    RETURN NIL



