// Generated Code Do Not Modify
// package org.allbinary.game.input.motion.action
#include "hbclass.ch"

CREATE CLASS NoCompleteMotionGestureInputEventListener INHERIT JObject
   MESSAGE initFields_NoCompleteMotionGestu_28059854cc METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_NoCompleteMotionGestureInp_6509b25d24 METHOD jm2()
   METHOD onEvent_1(l_eventObject)
   MESSAGE onCompleteMotionGestureInputEvent_1 METHOD jm3(l_completeMotionGestureInputEvent)
ENDCLASS

CREATE CLASS NoCompleteMotionGestureInputEventListener_jstatics
   VAR f_instance
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION NoCompleteMotionGestureInputEventListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoCompleteMotionGestureInputEventListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoCompleteMotionGestureInputEventListener_jstatics
    ::f_instance := NoCompleteMotionGestureInputEventListener():jinit_NoCompleteMotionGestureInp_6509b25d24()
   RETURN Self

METHOD jm1() CLASS NoCompleteMotionGestureInputEventListener
   NoCompleteMotionGestureInputEventListener_jcls()
   RETURN Self

METHOD jifaces() CLASS NoCompleteMotionGestureInputEventListener
   RETURN " CompleteMotionGestureInputEventListenerInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS NoCompleteMotionGestureInputEventListener
   ::JObject:jinit_JObject_0()
   ::initFields_NoCompleteMotionGestu_28059854cc()
   RETURN Self

    
METHOD onEvent_1(l_eventObject) CLASS NoCompleteMotionGestureInputEventListener
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD jm3(l_completeMotionGestureInputEvent) CLASS NoCompleteMotionGestureInputEventListener
    RETURN NIL

    
METHOD jm1() CLASS NoCompleteMotionGestureInputEventListener_jstatics
        RETURN NoCompleteMotionGestureInputEventListener_jcls():f_instance



