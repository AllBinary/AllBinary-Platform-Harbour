// Generated Code Do Not Modify
// package org.allbinary.android.input.motion
#include "hbclass.ch"

CREATE CLASS MotionEventProcessor INHERIT JObject
   METHOD initFields_MotionEventProcessor()
   METHOD jinit_MotionEventProcessor_0()
   METHOD process_1(l_motionEvent)
ENDCLASS

CREATE CLASS MotionEventProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MotionEventProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionEventProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionEventProcessor_jstatics
   RETURN Self

METHOD initFields_MotionEventProcessor() CLASS MotionEventProcessor
   MotionEventProcessor_jcls()
   RETURN Self

    
METHOD jinit_MotionEventProcessor_0() CLASS MotionEventProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_MotionEventProcessor()
   RETURN Self

    
METHOD process_1(l_motionEvent) CLASS MotionEventProcessor
    RETURN NIL



