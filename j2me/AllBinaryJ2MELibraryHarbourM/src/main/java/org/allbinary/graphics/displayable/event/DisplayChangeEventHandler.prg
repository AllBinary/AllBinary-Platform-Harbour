// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable.event
#include "hbclass.ch"

CREATE CLASS DisplayChangeEventHandler INHERIT BasicEventHandler
   METHOD initFields_DisplayChangeEventHandler()
   METHOD jinit_DisplayChangeEventHandler_0()
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS DisplayChangeEventHandler_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DisplayChangeEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DisplayChangeEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DisplayChangeEventHandler_jstatics
    ::f_SINGLETON := DisplayChangeEventHandler():jinit_DisplayChangeEventHandler_0()
   RETURN Self

METHOD initFields_DisplayChangeEventHandler() CLASS DisplayChangeEventHandler
   DisplayChangeEventHandler_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS DisplayChangeEventHandler_jstatics
        RETURN DisplayChangeEventHandler_jcls():f_SINGLETON

    
METHOD jinit_DisplayChangeEventHandler_0() CLASS DisplayChangeEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_DisplayChangeEventHandler()
   RETURN Self

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS DisplayChangeEventHandler
   LOCAL l_displayChangeEventListener
        l_displayChangeEventListener := (l_eventListenerInterface)
        l_displayChangeEventListener:onDisplayChangeEvent_1( l_eventObject )
    RETURN NIL



