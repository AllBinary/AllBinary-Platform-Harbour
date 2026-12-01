// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture.observer
#include "hbclass.ch"

CREATE CLASS MovedMotionGesturesHandler INHERIT BasicEventHandler
   MESSAGE initFields_MovedMotionGesturesHandler METHOD jm1()
   METHOD jinit_MovedMotionGesturesHandler_0()
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS MovedMotionGesturesHandler_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MovedMotionGesturesHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MovedMotionGesturesHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MovedMotionGesturesHandler_jstatics
    ::f_SINGLETON := MovedMotionGesturesHandler():jinit_MovedMotionGesturesHandler_0()
   RETURN Self

METHOD jm1() CLASS MovedMotionGesturesHandler
   MovedMotionGesturesHandler_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS MovedMotionGesturesHandler_jstatics
        RETURN MovedMotionGesturesHandler_jcls():f_SINGLETON

    
METHOD jinit_MovedMotionGesturesHandler_0() CLASS MovedMotionGesturesHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_MovedMotionGesturesHandler()
   RETURN Self

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS MovedMotionGesturesHandler
   LOCAL l_baseMotionGestureEventListener
        l_baseMotionGestureEventListener := l_eventListenerInterface
        l_baseMotionGestureEventListener:onMotionGestureEvent_1( l_eventObject )
    RETURN NIL



