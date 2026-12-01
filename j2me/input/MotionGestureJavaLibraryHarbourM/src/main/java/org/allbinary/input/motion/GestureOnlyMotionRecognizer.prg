// Generated Code Do Not Modify
// package org.allbinary.input.motion
#include "hbclass.ch"

CREATE CLASS GestureOnlyMotionRecognizer INHERIT MotionRecognizer
   VAR f_motionGestureRecognizer
   VAR f_id INIT 0
   MESSAGE initFields_GestureOnlyMotionRecognizer METHOD jm1()
   METHOD jinit_GestureOnlyMotionRecognizer_0()
   METHOD processStartMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers)
   METHOD processEndMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers)
   METHOD processDraggedMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers)
ENDCLASS

CREATE CLASS GestureOnlyMotionRecognizer_jstatics
   VAR f_index INIT 0
   VAR f_pointCircularPool
   METHOD jclinit()
ENDCLASS

FUNCTION GestureOnlyMotionRecognizer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GestureOnlyMotionRecognizer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GestureOnlyMotionRecognizer_jstatics
    ::f_pointCircularPool := GPointCircularPool():jinit_GPointCircularPool_1( 40 )
   RETURN Self

METHOD jm1() CLASS GestureOnlyMotionRecognizer
   GestureOnlyMotionRecognizer_jcls()
   RETURN Self

    
METHOD jinit_GestureOnlyMotionRecognizer_0() CLASS GestureOnlyMotionRecognizer
   ::MotionRecognizer:jinit_MotionRecognizer_0()
   ::initFields_GestureOnlyMotionRecognizer()
        Self:f_id := ( GestureOnlyMotionRecognizer_jcls():f_index++ )
        Self:f_motionGestureRecognizer := MotionGestureRecognizer():jinit_MotionGestureRecognizer_1( Self:f_id )
   RETURN Self

    
METHOD processStartMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) CLASS GestureOnlyMotionRecognizer
   LOCAL l_point
        l_point := GestureOnlyMotionRecognizer_jcls():f_pointCircularPool:getNextInstance_0()
        l_point:setX_1( l_x )
        l_point:setY_1( l_y )
        Self:f_motionGestureRecognizer:processPressedMotionEvent_3( l_point, l_deviceId, l_modifiers )
    RETURN NIL

    
METHOD processEndMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) CLASS GestureOnlyMotionRecognizer
   LOCAL l_point
        l_point := GestureOnlyMotionRecognizer_jcls():f_pointCircularPool:getNextInstance_0()
        l_point:setX_1( l_x )
        l_point:setY_1( l_y )
        Self:f_motionGestureRecognizer:processReleasedMotionEvent_3( l_point, l_deviceId, l_modifiers )
    RETURN NIL

    
METHOD processDraggedMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) CLASS GestureOnlyMotionRecognizer
   LOCAL l_point
        l_point := GestureOnlyMotionRecognizer_jcls():f_pointCircularPool:getNextInstance_0()
        l_point:setX_1( l_x )
        l_point:setY_1( l_y )
        Self:f_motionGestureRecognizer:processDraggedMotionEvent_3( l_point, l_deviceId, l_modifiers )
    RETURN NIL



