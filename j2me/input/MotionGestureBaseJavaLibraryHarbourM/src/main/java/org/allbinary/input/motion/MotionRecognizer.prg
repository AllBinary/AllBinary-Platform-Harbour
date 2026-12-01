// Generated Code Do Not Modify
// package org.allbinary.input.motion
#include "hbclass.ch"

CREATE CLASS MotionRecognizer INHERIT JObject
   METHOD initFields_MotionRecognizer()
   METHOD jinit_MotionRecognizer_0()
   METHOD processStartMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers)
   METHOD processEndMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers)
   METHOD processDraggedMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers)
ENDCLASS

CREATE CLASS MotionRecognizer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MotionRecognizer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionRecognizer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionRecognizer_jstatics
   RETURN Self

METHOD initFields_MotionRecognizer() CLASS MotionRecognizer
   MotionRecognizer_jcls()
   RETURN Self

METHOD jinit_MotionRecognizer_0() CLASS MotionRecognizer
   ::JObject:jinit_JObject_0()
   ::initFields_MotionRecognizer()
   RETURN Self

    
METHOD processStartMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) CLASS MotionRecognizer
    RETURN NIL

    
METHOD processEndMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) CLASS MotionRecognizer
    RETURN NIL

    
METHOD processDraggedMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) CLASS MotionRecognizer
    RETURN NIL



