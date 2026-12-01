// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture.observer
#include "hbclass.ch"

CREATE CLASS ScrolledMotionGesturesHandler INHERIT BasicEventHandler
   MESSAGE initFields_ScrolledMotionGesturesHandler METHOD jm1()
   MESSAGE jinit_ScrolledMotionGesturesHandler_0 METHOD jm2()
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS ScrolledMotionGesturesHandler_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ScrolledMotionGesturesHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrolledMotionGesturesHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrolledMotionGesturesHandler_jstatics
    ::f_SINGLETON := ScrolledMotionGesturesHandler():jinit_ScrolledMotionGesturesHandler_0()
   RETURN Self

METHOD jm1() CLASS ScrolledMotionGesturesHandler
   ScrolledMotionGesturesHandler_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS ScrolledMotionGesturesHandler_jstatics
        RETURN ScrolledMotionGesturesHandler_jcls():f_SINGLETON

    
METHOD jm2() CLASS ScrolledMotionGesturesHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_ScrolledMotionGesturesHandler()
   RETURN Self

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS ScrolledMotionGesturesHandler
   LOCAL l_baseMotionGestureEventListener
        l_baseMotionGestureEventListener := l_eventListenerInterface
        l_baseMotionGestureEventListener:onScrolledMotionGestureEvent_1( l_eventObject )
    RETURN NIL



