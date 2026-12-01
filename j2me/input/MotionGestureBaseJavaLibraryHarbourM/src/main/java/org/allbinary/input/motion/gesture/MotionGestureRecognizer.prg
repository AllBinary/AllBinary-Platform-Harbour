// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture
#include "hbclass.ch"

CREATE CLASS MotionGestureRecognizer INHERIT JObject
   VAR f_logUtil
   VAR f_j2seMath
   VAR f_origin
   VAR f_previous
   VAR f_intermediate
   VAR f_line
   VAR f_motionGesturesHandler
   VAR f_movedMotionGesturesHandler
   VAR f_scrolledMotionGesturesHandler
   VAR f_motionEventCircularPool
   METHOD initFields_MotionGestureRecognizer()
   METHOD jinit_MotionGestureRecognizer_1(l_id)
   METHOD processPressedMotionEvent_3(l_current, l_deviceId, l_button)
   METHOD processReleasedMotionEvent_3(l_current, l_deviceId, l_button)
   METHOD processDraggedMotionEvent_3(l_current, l_deviceId, l_buttonMask)
   METHOD processMovedMotionEvent_3(l_current, l_deviceId, l_button)
   METHOD processScrolledMotionEvent_3(l_current, l_deviceId, l_button)
   METHOD getMotionGesturesHandler_0()
ENDCLASS

CREATE CLASS MotionGestureRecognizer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MotionGestureRecognizer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionGestureRecognizer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionGestureRecognizer_jstatics
   RETURN Self

METHOD initFields_MotionGestureRecognizer() CLASS MotionGestureRecognizer
   MotionGestureRecognizer_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_j2seMath := J2SEMath_jcls():getInstance_0()
    ::f_origin := PointFactory_jcls():getInstance_0():f_ZERO_ZERO
    ::f_previous := Self:f_origin
    ::f_intermediate := Self:f_origin
    ::f_line := Line():jinit_Line_2( Self:f_origin, Self:f_origin )
   RETURN Self

    
METHOD jinit_MotionGestureRecognizer_1(l_id) CLASS MotionGestureRecognizer
   LOCAL l_motionGesturesHandler, l_movedMotionGesturesHandler, l_scrolledMotionGesturesHandler, jvcN70085, l_e, l_commonStrings
   ::JObject:jinit_JObject_0()
   ::initFields_MotionGestureRecognizer()
        Self:f_motionEventCircularPool := MotionEventCircularPool_jcls():createPool_1( l_id )
        l_motionGesturesHandler := BasicEventHandler():jinit_BasicEventHandler_0()
        l_movedMotionGesturesHandler := l_motionGesturesHandler
        l_scrolledMotionGesturesHandler := l_motionGesturesHandler
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_motionGesturesHandler := BasicMotionGesturesHandler_jcls():getInstance_0()
            l_movedMotionGesturesHandler := MovedMotionGesturesHandler_jcls():getInstance_0()
            l_scrolledMotionGesturesHandler := ScrolledMotionGesturesHandler_jcls():getInstance_0()
        RECOVER USING jvcN70085
            IF ValType( jvcN70085 ) != "C"
                jvcN70085 := JR_Caught( jvcN70085 )
                IF JR_InstanceOf( jvcN70085, "Exception" )
                l_e := jvcN70085
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_CONSTRUCTOR, l_e )
                ELSE
                    Break( jvcN70085 )
                ENDIF
            ENDIF
        END SEQUENCE
        Self:f_motionGesturesHandler := l_motionGesturesHandler
        Self:f_movedMotionGesturesHandler := l_movedMotionGesturesHandler
        Self:f_scrolledMotionGesturesHandler := l_scrolledMotionGesturesHandler
   RETURN Self

    
METHOD processPressedMotionEvent_3(l_current, l_deviceId, l_button) CLASS MotionGestureRecognizer
   LOCAL l_event
        Self:f_intermediate := Self:f_origin
        Self:f_previous := Self:f_origin
        l_event := Self:f_motionEventCircularPool:getInstance_1( TouchMotionGestureFactory_jcls():getInstance_0():f_PRESSED )
        l_event:setPreviousPoint_1( Self:f_previous )
        l_event:setCurrentPoint_1( l_current )
        Self:f_motionGesturesHandler:fireEvent_1( l_event )
        RETURN .T.

    
METHOD processReleasedMotionEvent_3(l_current, l_deviceId, l_button) CLASS MotionGestureRecognizer
   LOCAL l_event
        l_event := Self:f_motionEventCircularPool:getInstance_1( TouchMotionGestureFactory_jcls():getInstance_0():f_RELEASED )
        l_event:setPreviousPoint_1( Self:f_previous )
        l_event:setCurrentPoint_1( l_current )
        Self:f_motionGesturesHandler:fireEvent_1( l_event )
        RETURN .T.

    
METHOD processDraggedMotionEvent_3(l_current, l_deviceId, l_buttonMask) CLASS MotionGestureRecognizer
   LOCAL l_minimumMotionGesture, l_gradient, l_absGradient, l_conf, l_touchMotionGestureFactory, l_newMotionGesture, l_diagonalToleranceHigher, l_diagonalToleranceLower, l_event
        IF ( ( JR_Eq( Self:f_previous, Self:f_origin ) ) .OR. ( JR_Eq( Self:f_intermediate, Self:f_origin ) ) )
            Self:f_previous := l_current
            Self:f_intermediate := l_current
            RETURN NIL
        ENDIF
        Self:f_line:setP1_1( Self:f_previous )
        Self:f_line:setP2_1( l_current )
        l_minimumMotionGesture := MotionGestureConfigurationFactory_jcls():getInstance_0():getMinimumMotionGesture_0()
        IF ( ( Self:f_j2seMath:abs_1( JR_F32( Self:f_line:getDeltaX_0() ) ) < l_minimumMotionGesture ) .AND. ( Self:f_j2seMath:abs_1( JR_F32( Self:f_line:getDeltaY_0() ) ) < l_minimumMotionGesture ) )
            Self:f_intermediate := l_current
            RETURN NIL
        ENDIF
        l_gradient := Self:f_line:getGradient_0()
        l_absGradient := JR_D( Self:f_j2seMath:abs_1( JR_F32( l_gradient ) ) )
        l_conf := MotionGestureConfigurationFactory_jcls():getInstance_0()
        l_touchMotionGestureFactory := TouchMotionGestureFactory_jcls():getInstance_0()
        l_newMotionGesture := l_touchMotionGestureFactory:f_NO_MOTION
        l_diagonalToleranceHigher := 12.0
        l_diagonalToleranceLower := 12.0
        IF l_conf:isDiagonalMotionGestureAllowed_0()
            l_diagonalToleranceHigher := JR_D( (JR_I32( 90 - l_conf:getDiagonalTolerance_0() )) )
            l_diagonalToleranceLower := JR_D( l_conf:getDiagonalTolerance_0() )
        ENDIF
        IF ( l_absGradient > Math_jcls():tan_1( Math_jcls():toRadians_1( l_diagonalToleranceHigher ) ) )
            IF ( Self:f_line:getDeltaY_0() > 0.0 )
                l_newMotionGesture := l_touchMotionGestureFactory:f_UP
            ELSE
                l_newMotionGesture := l_touchMotionGestureFactory:f_DOWN
            ENDIF
        ELSE
            IF ( l_absGradient < Math_jcls():tan_1( Math_jcls():toRadians_1( l_diagonalToleranceLower ) ) )
                IF ( Self:f_line:getDeltaX_0() > 0.0 )
                    l_newMotionGesture := l_touchMotionGestureFactory:f_LEFT
                ELSE
                    l_newMotionGesture := l_touchMotionGestureFactory:f_RIGHT
                ENDIF
            ELSE
                IF ( l_gradient > 0.0 )
                    IF ( Self:f_line:getDeltaX_0() > 0.0 )
                        l_newMotionGesture := l_touchMotionGestureFactory:f_DIAGONAL_UP_LEFT
                    ELSE
                        l_newMotionGesture := l_touchMotionGestureFactory:f_DIAGONAL_DOWN_RIGHT
                    ENDIF
                ELSE
                    IF ( Self:f_line:getDeltaX_0() > 0.0 )
                        l_newMotionGesture := l_touchMotionGestureFactory:f_DIAGONAL_DOWN_LEFT
                    ELSE
                        l_newMotionGesture := l_touchMotionGestureFactory:f_DIAGONAL_UP_RIGHT
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
        Self:f_previous := l_current
        Self:f_intermediate := l_current
        l_event := Self:f_motionEventCircularPool:getInstance_1( l_newMotionGesture )
        l_event:setPreviousPoint_1( Self:f_previous )
        l_event:setCurrentPoint_1( l_current )
        Self:f_motionGesturesHandler:fireEvent_1( l_event )
        RETURN NIL

    
METHOD processMovedMotionEvent_3(l_current, l_deviceId, l_button) CLASS MotionGestureRecognizer
   LOCAL l_event
        l_event := Self:f_motionEventCircularPool:getInstance_1( TouchMotionGestureFactory_jcls():getInstance_0():f_NO_MOTION )
        l_event:setPreviousPoint_1( Self:f_previous )
        l_event:setCurrentPoint_1( l_current )
        Self:f_movedMotionGesturesHandler:fireEvent_1( l_event )
        RETURN .T.

    
METHOD processScrolledMotionEvent_3(l_current, l_deviceId, l_button) CLASS MotionGestureRecognizer
   LOCAL l_touchMotionGestureFactory, l_newMotionGesture, l_event
        l_touchMotionGestureFactory := TouchMotionGestureFactory_jcls():getInstance_0()
        l_newMotionGesture := l_touchMotionGestureFactory:f_NO_MOTION
        IF ( l_button > 0 )
            l_newMotionGesture := l_touchMotionGestureFactory:f_SCROLL_UP
        ELSEIF ( l_button < 0 )
            l_newMotionGesture := l_touchMotionGestureFactory:f_SCROLL_DOWN
        ENDIF
        l_event := Self:f_motionEventCircularPool:getInstance_1( l_newMotionGesture )
        l_event:setPreviousPoint_1( Self:f_previous )
        l_event:setCurrentPoint_1( l_current )
        Self:f_scrolledMotionGesturesHandler:fireEvent_1( l_event )
        RETURN .T.

    
METHOD getMotionGesturesHandler_0() CLASS MotionGestureRecognizer
        RETURN Self:f_motionGesturesHandler



