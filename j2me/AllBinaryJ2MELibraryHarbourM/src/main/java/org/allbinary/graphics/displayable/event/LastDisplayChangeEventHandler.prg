// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable.event
#include "hbclass.ch"

CREATE CLASS LastDisplayChangeEventHandler INHERIT BasicEventHandler
   MESSAGE initFields_LastDisplayChangeEventHandler METHOD jm1()
   MESSAGE jinit_LastDisplayChangeEventHandler_0 METHOD jm2()
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS LastDisplayChangeEventHandler_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LastDisplayChangeEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LastDisplayChangeEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LastDisplayChangeEventHandler_jstatics
    ::f_SINGLETON := LastDisplayChangeEventHandler():jinit_LastDisplayChangeEventHandler_0()
   RETURN Self

METHOD jm1() CLASS LastDisplayChangeEventHandler
   LastDisplayChangeEventHandler_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS LastDisplayChangeEventHandler_jstatics
        RETURN LastDisplayChangeEventHandler_jcls():f_SINGLETON

    
METHOD jm2() CLASS LastDisplayChangeEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_LastDisplayChangeEventHandler()
   RETURN Self

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS LastDisplayChangeEventHandler
   LOCAL l_displayChangeEventListener
        l_displayChangeEventListener := (l_eventListenerInterface)
        l_displayChangeEventListener:onDisplayChangeEvent_1( l_eventObject )
    RETURN NIL



