// Generated Code Do Not Modify
// package org.allbinary.input.motion
#include "hbclass.ch"

CREATE CLASS OnlyTouchButtonRecognizer INHERIT MotionRecognizer
   VAR f_touchButtonRecognizer
   VAR f_touchButtonProcessing INIT .F.
   METHOD initFields_OnlyTouchButtonRecognizer()
   METHOD jinit_OnlyTouchButtonRecognizer_0()
   METHOD processStartMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers)
   METHOD processEndMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers)
   METHOD processDraggedMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers)
ENDCLASS

CREATE CLASS OnlyTouchButtonRecognizer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OnlyTouchButtonRecognizer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OnlyTouchButtonRecognizer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OnlyTouchButtonRecognizer_jstatics
   RETURN Self

METHOD initFields_OnlyTouchButtonRecognizer() CLASS OnlyTouchButtonRecognizer
   OnlyTouchButtonRecognizer_jcls()
    ::f_touchButtonProcessing := .F.
   RETURN Self

    
METHOD jinit_OnlyTouchButtonRecognizer_0() CLASS OnlyTouchButtonRecognizer
   ::MotionRecognizer:jinit_MotionRecognizer_0()
   ::initFields_OnlyTouchButtonRecognizer()
        Self:f_touchButtonRecognizer := TouchButtonRecognizer():jinit_TouchButtonRecognizer_0()
   RETURN Self

    
METHOD processStartMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) CLASS OnlyTouchButtonRecognizer
        IF Self:f_touchButtonRecognizer:pressTouchButtonInput_3( l_x, l_y, l_deviceId )
            Self:f_touchButtonProcessing := .T.
        ENDIF
    RETURN NIL

    
METHOD processEndMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) CLASS OnlyTouchButtonRecognizer
        IF Self:f_touchButtonProcessing
            Self:f_touchButtonProcessing := .F.
        ENDIF
        IF Self:f_touchButtonRecognizer:releaseTouchButtonInput_3( l_x, l_y, l_deviceId )
            RETURN NIL
        ENDIF
    RETURN NIL

    
METHOD processDraggedMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) CLASS OnlyTouchButtonRecognizer
        IF Self:f_touchButtonProcessing
            Self:f_touchButtonRecognizer:pressTouchButtonInput_3( l_x, l_y, l_deviceId )
        ENDIF
    RETURN NIL



