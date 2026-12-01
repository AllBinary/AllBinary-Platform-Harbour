// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS CompleteMotionGestureInputEventListener INHERIT JObject
   MESSAGE initFields_CompleteMotionGesture_e32c40218d METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_CompleteMotionGestureInput_f5a413bb65 METHOD jm2()
   METHOD onEvent_1(l_eventObject)
   MESSAGE onCompleteMotionGestureInputEvent_1 METHOD jm3(l_completeMotionGestureInputEvent)
ENDCLASS

CREATE CLASS CompleteMotionGestureInputEventListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CompleteMotionGestureInputEventListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompleteMotionGestureInputEventListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompleteMotionGestureInputEventListener_jstatics
   RETURN Self

METHOD jm1() CLASS CompleteMotionGestureInputEventListener
   CompleteMotionGestureInputEventListener_jcls()
   RETURN Self

METHOD jifaces() CLASS CompleteMotionGestureInputEventListener
   RETURN " CompleteMotionGestureInputEventListenerInterface " + ::JObject:jifaces()

METHOD jm2() CLASS CompleteMotionGestureInputEventListener
   ::JObject:jinit_JObject_0()
   ::initFields_CompleteMotionGesture_e32c40218d()
   RETURN Self

    
METHOD onEvent_1(l_eventObject) CLASS CompleteMotionGestureInputEventListener
    RETURN NIL

    
METHOD jm3(l_completeMotionGestureInputEvent) CLASS CompleteMotionGestureInputEventListener
    RETURN NIL



