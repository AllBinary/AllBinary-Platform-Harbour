// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture.observer
#include "hbclass.ch"

CREATE CLASS ReleaseControlledMotionGestureListener INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_currentMotionGesture
   VAR f_isMouseGestureOccurring INIT .F.
   VAR f_motionGestureCollection
   VAR f_signed
   MESSAGE initFields_ReleaseControlledMoti_e0ed1fa283 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ReleaseControlledMotionGes_6c179a932e METHOD jm2(l_signed)
   METHOD onEvent_1(l_eventObject)
   METHOD onUpMotionGestureEvent_1(l_ev)
   MESSAGE onDownMotionGestureEvent_1 METHOD jm3(l_ev)
   MESSAGE onLeftMotionGestureEvent_1 METHOD jm4(l_ev)
   MESSAGE onRightMotionGestureEvent_1 METHOD jm5(l_ev)
   MESSAGE onDiagonalDownRightMotionGestureEvent_1 METHOD jm6(l_ev)
   MESSAGE onDiagonalDownLeftMotionGestureEvent_1 METHOD jm7(l_ev)
   MESSAGE onDiagonalUpRightMotionGestureEvent_1 METHOD jm8(l_ev)
   MESSAGE onDiagonalUpLeftMotionGestureEvent_1 METHOD jm9(l_ev)
   MESSAGE onPressedMotionGestureEvent_1 METHOD jm10(l_ev)
   MESSAGE onScrolledMotionGestureEvent_1 METHOD jm11(l_motionGestureEvent)
   METHOD released_1(l_ev)
   METHOD onMotionGestureEvent_1(l_ev)
ENDCLASS

CREATE CLASS ReleaseControlledMotionGestureListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ReleaseControlledMotionGestureListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ReleaseControlledMotionGestureListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ReleaseControlledMotionGestureListener_jstatics
   RETURN Self

METHOD jm1() CLASS ReleaseControlledMotionGestureListener
   ReleaseControlledMotionGestureListener_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_currentMotionGesture := TouchMotionGestureFactory_jcls():getInstance_0():f_NO_MOTION
    ::f_isMouseGestureOccurring := .F.
    ::f_motionGestureCollection := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jifaces() CLASS ReleaseControlledMotionGestureListener
   RETURN " MotionGestureEventListener " + ::JObject:jifaces()

    
METHOD jm2(l_signed) CLASS ReleaseControlledMotionGestureListener
   ::JObject:jinit_JObject_0()
   ::initFields_ReleaseControlledMoti_e0ed1fa283()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        Self:f_signed := l_signed
   RETURN Self

    
METHOD onEvent_1(l_eventObject) CLASS ReleaseControlledMotionGestureListener
        ForcedLogUtil_jcls():log_2( Self:f_commonStrings:f_NOT_IMPLEMENTED, Self )
    RETURN NIL

    
METHOD onUpMotionGestureEvent_1(l_ev) CLASS ReleaseControlledMotionGestureListener
        ::onMotionGestureEvent_1( l_ev )
    RETURN NIL

    
METHOD jm3(l_ev) CLASS ReleaseControlledMotionGestureListener
        ::onMotionGestureEvent_1( l_ev )
    RETURN NIL

    
METHOD jm4(l_ev) CLASS ReleaseControlledMotionGestureListener
        ::onMotionGestureEvent_1( l_ev )
    RETURN NIL

    
METHOD jm5(l_ev) CLASS ReleaseControlledMotionGestureListener
        ::onMotionGestureEvent_1( l_ev )
    RETURN NIL

    
METHOD jm6(l_ev) CLASS ReleaseControlledMotionGestureListener
        ::onMotionGestureEvent_1( l_ev )
    RETURN NIL

    
METHOD jm7(l_ev) CLASS ReleaseControlledMotionGestureListener
        ::onMotionGestureEvent_1( l_ev )
    RETURN NIL

    
METHOD jm8(l_ev) CLASS ReleaseControlledMotionGestureListener
        ::onMotionGestureEvent_1( l_ev )
    RETURN NIL

    
METHOD jm9(l_ev) CLASS ReleaseControlledMotionGestureListener
        ::onMotionGestureEvent_1( l_ev )
    RETURN NIL

    
METHOD jm10(l_ev) CLASS ReleaseControlledMotionGestureListener
        Self:f_isMouseGestureOccurring := .T.
        Self:f_currentMotionGesture := TouchMotionGestureFactory_jcls():getInstance_0():f_NO_MOTION
        ::onMotionGestureEvent_1( l_ev )
    RETURN NIL

    
METHOD jm11(l_motionGestureEvent) CLASS ReleaseControlledMotionGestureListener
    RETURN NIL

    
METHOD released_1(l_ev) CLASS ReleaseControlledMotionGestureListener
   LOCAL jvrv, jvx := "", jvcN70005, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( Self:f_isMouseGestureOccurring == .F. )
                jvrv := NIL
            jvx := "r"
            Break( JR_Esc() )
            ENDIF
            Self:f_isMouseGestureOccurring := .F.
            Self:f_signed:onMotionGestureCompleted_1( Self:f_motionGestureCollection )
            Self:f_motionGestureCollection:clear_0()
        RECOVER USING jvcN70005
            IF ValType( jvcN70005 ) != "C"
                jvcN70005 := JR_Caught( jvcN70005 )
                IF JR_InstanceOf( jvcN70005, "Exception" )
                l_e := jvcN70005
            Self:f_logUtil:put_4( StringMaker():jinit_StringMaker_0():append_1( Self:f_commonStrings:f_EXCEPTION_LABEL ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_ev:getMotionGesture_0() ) ):toString_0(), Self, e"release", l_e )
                ELSE
                    Break( jvcN70005 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD onMotionGestureEvent_1(l_ev) CLASS ReleaseControlledMotionGestureListener
   LOCAL l_motionGestureInput
        IF ( Self:f_isMouseGestureOccurring == .F. )
            RETURN NIL
        ENDIF
        l_motionGestureInput := l_ev:getMotionGesture_0()
        IF ( JR_Eq( l_motionGestureInput, TouchMotionGestureFactory_jcls():getInstance_0():f_PRESSED ) )
            ::onPressedMotionGestureEvent_1( l_ev )
        ELSEIF ( JR_Eq( l_motionGestureInput, TouchMotionGestureFactory_jcls():getInstance_0():f_RELEASED ) )
            ::released_1( l_ev )
        ELSE
            IF ( ! JR_Eq( Self:f_currentMotionGesture, l_motionGestureInput ) )
                Self:f_currentMotionGesture := l_motionGestureInput
                Self:f_motionGestureCollection:add_1( l_ev:getMotionGesture_0() )
            ENDIF
        ENDIF
    RETURN NIL



