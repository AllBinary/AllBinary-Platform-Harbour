// Generated Code Do Not Modify
// package org.allbinary.android.input.motion
#include "hbclass.ch"

CREATE CLASS BaseGameInputMotionEventProcessor INHERIT MotionEventProcessor
   VAR f_commonStrings
   VAR f_gameMotionGestureListener
   MESSAGE initFields_BaseGameInputMotionEventProcessor METHOD jm1()
   MESSAGE jinit_BaseGameInputMotionEventProcessor_0 METHOD jm2()
   METHOD process_1(l_motionEvent)
   METHOD addListener_0()
ENDCLASS

CREATE CLASS BaseGameInputMotionEventProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BaseGameInputMotionEventProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseGameInputMotionEventProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseGameInputMotionEventProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS BaseGameInputMotionEventProcessor
   BaseGameInputMotionEventProcessor_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS BaseGameInputMotionEventProcessor
   ::MotionEventProcessor:jinit_MotionEventProcessor_0()
   ::initFields_BaseGameInputMotionEventProcessor()
        Self:f_gameMotionGestureListener := GameMotionGestureListener():jinit_GameMotionGestureListener_1( MotionGestureReceiveInterfaceFactory_jcls():getInstance_0() )
        ::addListener_0()
   RETURN Self

    
METHOD process_1(l_motionEvent) CLASS BaseGameInputMotionEventProcessor
    RETURN NIL

    
METHOD addListener_0() CLASS BaseGameInputMotionEventProcessor
   LOCAL l_motionGesturesHandler
        l_motionGesturesHandler := BasicMotionGesturesHandler_jcls():getInstance_0()
        l_motionGesturesHandler:addListenerInterface_1( Self:f_gameMotionGestureListener )
    RETURN NIL



