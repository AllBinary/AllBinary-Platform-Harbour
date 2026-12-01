// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture
#include "hbclass.ch"

CREATE CLASS MotionGestureInput INHERIT Input
   METHOD initFields_MotionGestureInput()
   METHOD jinit_MotionGestureInput_2(l_id, l_name)
ENDCLASS

CREATE CLASS MotionGestureInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MotionGestureInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionGestureInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionGestureInput_jstatics
   RETURN Self

METHOD initFields_MotionGestureInput() CLASS MotionGestureInput
   MotionGestureInput_jcls()
   RETURN Self

    
METHOD jinit_MotionGestureInput_2(l_id, l_name) CLASS MotionGestureInput
   LOCAL l_inputFactory
        ::Input:jinit_Input_2( l_id, l_name )
        ::initFields_MotionGestureInput()
        l_inputFactory := InputFactory_jcls():getInstance_0()
        l_inputFactory:add_2( ::getId_0(), Self )
   RETURN Self



