// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture.observer
#include "hbclass.ch"

CREATE CLASS BasicMotionGesturesHandler INHERIT BasicEventHandler
   MESSAGE initFields_BasicMotionGesturesHandler METHOD jm1()
   METHOD jinit_BasicMotionGesturesHandler_0()
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS BasicMotionGesturesHandler_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicMotionGesturesHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicMotionGesturesHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicMotionGesturesHandler_jstatics
    ::f_SINGLETON := BasicMotionGesturesHandler():jinit_BasicMotionGesturesHandler_0()
   RETURN Self

METHOD jm1() CLASS BasicMotionGesturesHandler
   BasicMotionGesturesHandler_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicMotionGesturesHandler_jstatics
        RETURN BasicMotionGesturesHandler_jcls():f_SINGLETON

    
METHOD jinit_BasicMotionGesturesHandler_0() CLASS BasicMotionGesturesHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_BasicMotionGesturesHandler()
   RETURN Self

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS BasicMotionGesturesHandler
   LOCAL l_baseMotionGestureEventListener
        l_baseMotionGestureEventListener := l_eventListenerInterface
        l_baseMotionGestureEventListener:onMotionGestureEvent_1( l_eventObject )
    RETURN NIL



