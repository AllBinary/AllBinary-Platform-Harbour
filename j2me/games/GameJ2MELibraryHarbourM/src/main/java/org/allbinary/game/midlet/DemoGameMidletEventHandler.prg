// Generated Code Do Not Modify
// package org.allbinary.game.midlet
#include "hbclass.ch"

CREATE CLASS DemoGameMidletEventHandler INHERIT BasicEventHandler
   MESSAGE initFields_DemoGameMidletEventHandler METHOD jm1()
   METHOD jinit_DemoGameMidletEventHandler_0()
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS DemoGameMidletEventHandler_jstatics
   VAR f_gameKeyEventHandler
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DemoGameMidletEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DemoGameMidletEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DemoGameMidletEventHandler_jstatics
    ::f_gameKeyEventHandler := DemoGameMidletEventHandler():jinit_DemoGameMidletEventHandler_0()
   RETURN Self

METHOD jm1() CLASS DemoGameMidletEventHandler
   DemoGameMidletEventHandler_jcls()
   RETURN Self

    
METHOD jinit_DemoGameMidletEventHandler_0() CLASS DemoGameMidletEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_DemoGameMidletEventHandler()
   RETURN Self

    
METHOD getInstance_0() CLASS DemoGameMidletEventHandler_jstatics
        RETURN DemoGameMidletEventHandler_jcls():f_gameKeyEventHandler

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS DemoGameMidletEventHandler
   LOCAL l_demoGameMidletEventListener
        l_demoGameMidletEventListener := l_eventListenerInterface
        l_demoGameMidletEventListener:onDemoGameMidletEvent_1( l_eventObject )
    RETURN NIL



