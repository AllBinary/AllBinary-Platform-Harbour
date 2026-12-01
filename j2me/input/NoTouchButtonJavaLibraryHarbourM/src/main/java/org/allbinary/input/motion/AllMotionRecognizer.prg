// Generated Code Do Not Modify
// package org.allbinary.input.motion
#include "hbclass.ch"

CREATE CLASS AllMotionRecognizer INHERIT JObject
   VAR f_id INIT 0
   METHOD initFields_AllMotionRecognizer()
   METHOD jinit_AllMotionRecognizer_0()
   METHOD processStartMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers)
   METHOD processEndMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers)
   METHOD processDraggedMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers)
   METHOD processMovedMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers)
   METHOD processScrolledMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers)
   METHOD getId_0()
ENDCLASS

CREATE CLASS AllMotionRecognizer_jstatics
   VAR f_index INIT 0
   METHOD jclinit()
ENDCLASS

FUNCTION AllMotionRecognizer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllMotionRecognizer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllMotionRecognizer_jstatics
   RETURN Self

METHOD initFields_AllMotionRecognizer() CLASS AllMotionRecognizer
   AllMotionRecognizer_jcls()
   RETURN Self

    
METHOD jinit_AllMotionRecognizer_0() CLASS AllMotionRecognizer
   ::JObject:jinit_JObject_0()
   ::initFields_AllMotionRecognizer()
        Self:f_id := ( AllMotionRecognizer_jcls():f_index++ )
   RETURN Self

    
METHOD processStartMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) CLASS AllMotionRecognizer
    RETURN NIL

    
METHOD processEndMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) CLASS AllMotionRecognizer
    RETURN NIL

    
METHOD processDraggedMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) CLASS AllMotionRecognizer
    RETURN NIL

    
METHOD processMovedMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) CLASS AllMotionRecognizer
    RETURN NIL

    
METHOD processScrolledMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) CLASS AllMotionRecognizer
    RETURN NIL

    
METHOD getId_0() CLASS AllMotionRecognizer
        RETURN Self:f_id



