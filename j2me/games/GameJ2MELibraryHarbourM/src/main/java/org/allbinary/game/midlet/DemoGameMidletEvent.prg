// Generated Code Do Not Modify
// package org.allbinary.game.midlet
#include "hbclass.ch"

CREATE CLASS DemoGameMidletEvent INHERIT AllBinaryEventObject
   VAR f_demoGameMidletState
   METHOD initFields_DemoGameMidletEvent()
   METHOD jinit_DemoGameMidletEvent_2(l_anyType, l_demoGameMidletState)
   METHOD init_1(l_anyType)
   METHOD setDemoGameMidletState_1(l_demoGameMidletState)
   METHOD getDemoGameMidletState_0()
ENDCLASS

CREATE CLASS DemoGameMidletEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DemoGameMidletEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DemoGameMidletEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DemoGameMidletEvent_jstatics
   RETURN Self

METHOD initFields_DemoGameMidletEvent() CLASS DemoGameMidletEvent
   DemoGameMidletEvent_jcls()
   RETURN Self

    
METHOD jinit_DemoGameMidletEvent_2(l_anyType, l_demoGameMidletState) CLASS DemoGameMidletEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_anyType )
        ::initFields_DemoGameMidletEvent()
        Self:f_demoGameMidletState := l_demoGameMidletState
   RETURN Self

    
METHOD init_1(l_anyType) CLASS DemoGameMidletEvent
        ::setSource_1( l_anyType )
    RETURN NIL

    
METHOD setDemoGameMidletState_1(l_demoGameMidletState) CLASS DemoGameMidletEvent
        Self:f_demoGameMidletState := l_demoGameMidletState
    RETURN NIL

    
METHOD getDemoGameMidletState_0() CLASS DemoGameMidletEvent
        RETURN Self:f_demoGameMidletState



