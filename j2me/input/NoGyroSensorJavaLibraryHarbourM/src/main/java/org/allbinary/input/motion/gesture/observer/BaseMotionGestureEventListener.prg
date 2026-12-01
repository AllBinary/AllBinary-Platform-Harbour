// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture.observer
#include "hbclass.ch"

CREATE CLASS BaseMotionGestureEventListener INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_BaseMotionGestureEventListener_0 METHOD jm1()
   METHOD onMotionGestureEvent_1(l_motionGestureEvent)
   METHOD onScrolledMotionGestureEvent_1(l_motionGestureEvent)
ENDCLASS

CREATE CLASS BaseMotionGestureEventListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BaseMotionGestureEventListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseMotionGestureEventListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseMotionGestureEventListener_jstatics
   RETURN Self

METHOD jifaces() CLASS BaseMotionGestureEventListener
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS BaseMotionGestureEventListener
   RETURN Self

    
METHOD onMotionGestureEvent_1(l_motionGestureEvent) CLASS BaseMotionGestureEventListener
   Break( JR_AbstractMethod( "onMotionGestureEvent" ) )
   RETURN NIL

    
METHOD onScrolledMotionGestureEvent_1(l_motionGestureEvent) CLASS BaseMotionGestureEventListener
   Break( JR_AbstractMethod( "onScrolledMotionGestureEvent" ) )
   RETURN NIL



