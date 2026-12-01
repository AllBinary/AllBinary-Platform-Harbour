// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS CompleteMotionGestureInputEventL_a6add01980 INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_CompleteMotionGestureInput_6612fd7156 METHOD jm1()
   MESSAGE onCompleteMotionGestureInputEvent_1 METHOD jm2(l_completeMotionGestureInputEvent)
ENDCLASS

CREATE CLASS CompleteMotionGestureInputEventL_a6add01980_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CompleteMotionGestureInputEventL_a6add01980_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompleteMotionGestureInputEventL_a6add01980_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompleteMotionGestureInputEventL_a6add01980_jstatics
   RETURN Self

METHOD jifaces() CLASS CompleteMotionGestureInputEventL_a6add01980
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS CompleteMotionGestureInputEventL_a6add01980
   RETURN Self

    
METHOD jm2(l_completeMotionGestureInputEvent) CLASS CompleteMotionGestureInputEventL_a6add01980
   Break( JR_AbstractMethod( "onCompleteMotionGestureInputEvent" ) )
   RETURN NIL



