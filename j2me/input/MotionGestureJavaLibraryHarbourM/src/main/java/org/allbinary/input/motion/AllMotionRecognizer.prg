// Generated Code Do Not Modify
// package org.allbinary.input.motion
#include "hbclass.ch"

CREATE CLASS AllMotionRecognizer INHERIT MotionRecognizer
   VAR f_logUtil
   VAR f_motionGestureRecognizer
   VAR f_touchButtonProcessing INIT .F.
   VAR f_touchButtonRecognizer
   VAR f_id INIT 0
   VAR f_lastX INIT 0
   VAR f_lastY INIT 0
   METHOD initFields_AllMotionRecognizer()
   METHOD jinit_AllMotionRecognizer_0()
   METHOD processStartMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers)
   METHOD processEndMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers)
   METHOD processDraggedMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers)
   METHOD processMovedMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers)
   METHOD processScrolledMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers)
   METHOD getMotionGestureRecognizer_0()
ENDCLASS

CREATE CLASS AllMotionRecognizer_jstatics
   VAR f_index INIT 0
   VAR f_pointCircularPool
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
    ::f_pointCircularPool := GPointCircularPool():jinit_GPointCircularPool_1( 40 )
   RETURN Self

METHOD initFields_AllMotionRecognizer() CLASS AllMotionRecognizer
   AllMotionRecognizer_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_touchButtonProcessing := .F.
   RETURN Self

    
METHOD jinit_AllMotionRecognizer_0() CLASS AllMotionRecognizer
   ::MotionRecognizer:jinit_MotionRecognizer_0()
   ::initFields_AllMotionRecognizer()
        Self:f_id := ( AllMotionRecognizer_jcls():f_index++ )
        Self:f_motionGestureRecognizer := MotionGestureRecognizer():jinit_MotionGestureRecognizer_1( Self:f_id )
        Self:f_touchButtonRecognizer := TouchButtonRecognizer():jinit_TouchButtonRecognizer_0()
   RETURN Self

    
METHOD processStartMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) CLASS AllMotionRecognizer
   LOCAL l_point
        IF Self:f_touchButtonRecognizer:pressTouchButtonInput_3( l_x, l_y, l_deviceId )
            Self:f_touchButtonProcessing := .T.
        ENDIF
        IF ( ! Self:f_touchButtonProcessing )
            l_point := AllMotionRecognizer_jcls():f_pointCircularPool:getNextInstance_0()
            l_point:setX_1( l_x )
            l_point:setY_1( l_y )
            Self:f_motionGestureRecognizer:processPressedMotionEvent_3( l_point, l_deviceId, l_modifiers )
        ENDIF
    RETURN NIL

    
METHOD processEndMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) CLASS AllMotionRecognizer
   LOCAL l_point
        IF Self:f_touchButtonRecognizer:releaseTouchButtonInput_3( l_x, l_y, l_deviceId )
        ENDIF
        IF ( ! Self:f_touchButtonProcessing )
            l_point := AllMotionRecognizer_jcls():f_pointCircularPool:getNextInstance_0()
            l_point:setX_1( l_x )
            l_point:setY_1( l_y )
            Self:f_motionGestureRecognizer:processReleasedMotionEvent_3( l_point, l_deviceId, l_modifiers )
        ENDIF
        IF Self:f_touchButtonProcessing
            Self:f_touchButtonProcessing := .F.
        ENDIF
    RETURN NIL

    
METHOD processDraggedMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) CLASS AllMotionRecognizer
   LOCAL l_point
        IF Self:f_touchButtonProcessing
            Self:f_touchButtonRecognizer:pressTouchButtonInput_3( l_x, l_y, l_deviceId )
        ENDIF
        IF ( ! Self:f_touchButtonProcessing )
            l_point := AllMotionRecognizer_jcls():f_pointCircularPool:getNextInstance_0()
            l_point:setX_1( l_x )
            l_point:setY_1( l_y )
            Self:f_motionGestureRecognizer:processDraggedMotionEvent_3( l_point, l_deviceId, l_modifiers )
        ENDIF
    RETURN NIL

    
METHOD processMovedMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) CLASS AllMotionRecognizer
   LOCAL l_point
        IF ( ( l_x != Self:f_lastX ) .OR. ( l_y != Self:f_lastY ) )
            Self:f_lastX := l_x
            Self:f_lastY := l_y
            l_point := AllMotionRecognizer_jcls():f_pointCircularPool:getNextInstance_0()
            l_point:setX_1( l_x )
            l_point:setY_1( l_y )
            Self:f_motionGestureRecognizer:processMovedMotionEvent_3( l_point, l_deviceId, l_modifiers )
        ENDIF
    RETURN NIL

    
METHOD processScrolledMotionEvent_4(l_x, l_y, l_deviceId, l_modifiers) CLASS AllMotionRecognizer
   LOCAL l_point
        l_point := AllMotionRecognizer_jcls():f_pointCircularPool:getNextInstance_0()
        l_point:setX_1( l_x )
        l_point:setY_1( l_y )
        Self:f_motionGestureRecognizer:processScrolledMotionEvent_3( l_point, l_deviceId, l_modifiers )
    RETURN NIL

    
METHOD getMotionGestureRecognizer_0() CLASS AllMotionRecognizer
        RETURN Self:f_motionGestureRecognizer



