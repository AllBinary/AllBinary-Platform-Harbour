// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonsPaintableComposite INHERIT ProcessPaintable
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_inputMappingInterface
   VAR f_touchButtonsPaintable
   VAR f_timeHelper
   VAR f_released INIT .F.
   VAR f_METHOD_NAME
   VAR f_RELEASE
   VAR f_FAST_REPEAT
   VAR f_IGNORE
   MESSAGE initFields_TouchButtonsPaintableComposite METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_TouchButtonsPaintableComposite_2 METHOD jm2(l_inputMappingInterface, l_basicColor)
   METHOD onEvent_1(l_eventObject)
   MESSAGE onCompleteMotionGestureInputEvent_1 METHOD jm3(l_completeMotionGestureInputEvent)
   METHOD process_0()
ENDCLASS

CREATE CLASS TouchButtonsPaintableComposite_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TouchButtonsPaintableComposite_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonsPaintableComposite_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonsPaintableComposite_jstatics
   RETURN Self

METHOD jm1() CLASS TouchButtonsPaintableComposite
   TouchButtonsPaintableComposite_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_timeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 250 )
    ::f_released := .T.
    ::f_METHOD_NAME := e"onCompleteMotionGestureInputEvent"
    ::f_RELEASE := e"Ignoring: MotionGestureInput Release"
    ::f_FAST_REPEAT := e"Ignoring: MotionGestureInput Repeated To Quickly"
    ::f_IGNORE := e"Ignoring: Until Released"
   RETURN Self

METHOD jifaces() CLASS TouchButtonsPaintableComposite
   RETURN " CompleteMotionGestureInputEventListenerInterface " + ::ProcessPaintable:jifaces()

    
METHOD jm2(l_inputMappingInterface, l_basicColor) CLASS TouchButtonsPaintableComposite
   ::ProcessPaintable:jinit_ProcessPaintable_0()
   ::initFields_TouchButtonsPaintableComposite()
        Self:f_inputMappingInterface := l_inputMappingInterface
        CompleteMotionGestureInputEventHandler_jcls():getInstance_0():addListenerInterface_1( Self )
        Self:f_touchButtonsPaintable := TouchButtonsMappingPaintable():jinit_TouchButtonsMappingPaintable_1( l_basicColor )
   RETURN Self

    
METHOD onEvent_1(l_eventObject) CLASS TouchButtonsPaintableComposite
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD jm3(l_completeMotionGestureInputEvent) CLASS TouchButtonsPaintableComposite
   LOCAL l_touchMotionGestureFactory, l_gameKeyCompleteMotionGestureInputEvent, l_gameKey, l_motionGestureInput, jvrv, jvx := "", jvcN70179, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"onCompleteMotionGestureInputEvent" )
            l_touchMotionGestureFactory := TouchMotionGestureFactory_jcls():getInstance_0()
            l_gameKeyCompleteMotionGestureInputEvent := l_completeMotionGestureInputEvent
            l_gameKey := l_gameKeyCompleteMotionGestureInputEvent:getGameKey_0()
            l_motionGestureInput := l_completeMotionGestureInputEvent:getMotionGestureInput_0()
            IF ( JR_Eq( l_motionGestureInput, l_touchMotionGestureFactory:f_RELEASED ) )
                Self:f_logUtil:putF_3( Self:f_RELEASE, Self, Self:f_METHOD_NAME )
                Self:f_released := .T.
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( JR_Eq( l_motionGestureInput, TouchMotionGestureFactory_jcls():getInstance_0():f_NO_MOTION ) ) .AND. ( ! Self:f_timeHelper:isTimeTNT_0() ) )
                Self:f_logUtil:putF_3( Self:f_FAST_REPEAT, Self, Self:f_METHOD_NAME )
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ! Self:f_released )
                Self:f_logUtil:putF_3( Self:f_IGNORE, Self, Self:f_METHOD_NAME )
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            Self:f_released := .F.
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"GameKey: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_gameKey ) ):append_1( e" MotionGestureInput: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_motionGestureInput ) ):toString_0(), Self, Self:f_METHOD_NAME )
            Self:f_inputMappingInterface:processInputMapping_2( l_gameKey, l_motionGestureInput )
        RECOVER USING jvcN70179
            IF ValType( jvcN70179 ) != "C"
                jvcN70179 := JR_Caught( jvcN70179 )
                IF JR_InstanceOf( jvcN70179, "Exception" )
                l_e := jvcN70179
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_METHOD_NAME, l_e )
                ELSE
                    Break( jvcN70179 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD process_0() CLASS TouchButtonsPaintableComposite
        CompleteMotionGestureInputEventHandler_jcls():getInstance_0():removeListener_1( Self )
    RETURN NIL



