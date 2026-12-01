// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture.observer
#include "hbclass.ch"

CREATE CLASS GameMotionGestureListener INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_motionGestureCollection
   VAR f_touchGestureCollection
   VAR f_signed
   METHOD initFields_GameMotionGestureListener()
   METHOD jifaces()
   METHOD jinit_GameMotionGestureListener_1(l_signed)
   METHOD onEvent_1(l_eventObject)
   METHOD onUpMotionGestureEvent_1(l_ev)
   METHOD onDownMotionGestureEvent_1(l_ev)
   METHOD onLeftMotionGestureEvent_1(l_ev)
   METHOD onRightMotionGestureEvent_1(l_ev)
   MESSAGE onDiagonalDownRightMotionGestureEvent_1 METHOD jm1(l_ev)
   MESSAGE onDiagonalDownLeftMotionGestureEvent_1 METHOD jm2(l_ev)
   METHOD onDiagonalUpRightMotionGestureEvent_1(l_ev)
   METHOD onDiagonalUpLeftMotionGestureEvent_1(l_ev)
   METHOD onPressedMotionGestureEvent_1(l_ev)
   METHOD released_1(l_ev)
   METHOD onScrolledMotionGestureEvent_1(l_motionGestureEvent)
   METHOD onMotionGestureEvent_1(l_ev)
ENDCLASS

CREATE CLASS GameMotionGestureListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameMotionGestureListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameMotionGestureListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameMotionGestureListener_jstatics
   RETURN Self

METHOD initFields_GameMotionGestureListener() CLASS GameMotionGestureListener
   GameMotionGestureListener_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_motionGestureCollection := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_touchGestureCollection := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jifaces() CLASS GameMotionGestureListener
   RETURN " MotionGestureEventListener " + ::JObject:jifaces()

    
METHOD jinit_GameMotionGestureListener_1(l_signed) CLASS GameMotionGestureListener
   ::JObject:jinit_JObject_0()
   ::initFields_GameMotionGestureListener()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        Self:f_signed := l_signed
   RETURN Self

    
METHOD onEvent_1(l_eventObject) CLASS GameMotionGestureListener
        ForcedLogUtil_jcls():log_2( Self:f_commonStrings:f_NOT_IMPLEMENTED, Self )
    RETURN NIL

    
METHOD onUpMotionGestureEvent_1(l_ev) CLASS GameMotionGestureListener
        ::onMotionGestureEvent_1( l_ev )
    RETURN NIL

    
METHOD onDownMotionGestureEvent_1(l_ev) CLASS GameMotionGestureListener
        ::onMotionGestureEvent_1( l_ev )
    RETURN NIL

    
METHOD onLeftMotionGestureEvent_1(l_ev) CLASS GameMotionGestureListener
        ::onMotionGestureEvent_1( l_ev )
    RETURN NIL

    
METHOD onRightMotionGestureEvent_1(l_ev) CLASS GameMotionGestureListener
        ::onMotionGestureEvent_1( l_ev )
    RETURN NIL

    
METHOD jm1(l_ev) CLASS GameMotionGestureListener
        ::onMotionGestureEvent_1( l_ev )
    RETURN NIL

    
METHOD jm2(l_ev) CLASS GameMotionGestureListener
        ::onMotionGestureEvent_1( l_ev )
    RETURN NIL

    
METHOD onDiagonalUpRightMotionGestureEvent_1(l_ev) CLASS GameMotionGestureListener
        ::onMotionGestureEvent_1( l_ev )
    RETURN NIL

    
METHOD onDiagonalUpLeftMotionGestureEvent_1(l_ev) CLASS GameMotionGestureListener
        ::onMotionGestureEvent_1( l_ev )
    RETURN NIL

    
METHOD onPressedMotionGestureEvent_1(l_ev) CLASS GameMotionGestureListener
        Self:f_touchGestureCollection:add_1( l_ev:getMotionGesture_0() )
    RETURN NIL

    
METHOD released_1(l_ev) CLASS GameMotionGestureListener
   LOCAL jvcN69853, l_e, l_stringBuffer
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_touchGestureCollection:add_1( l_ev:getMotionGesture_0() )
            Self:f_signed:onMotionGestureCompleted_1( Self:f_touchGestureCollection )
            Self:f_touchGestureCollection:clear_0()
        RECOVER USING jvcN69853
            IF ValType( jvcN69853 ) != "C"
                jvcN69853 := JR_Caught( jvcN69853 )
                IF JR_InstanceOf( jvcN69853, "Exception" )
                l_e := jvcN69853
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_commonStrings:f_EXCEPTION_LABEL )
            l_stringBuffer:append_1( StringUtil_jcls():getInstance_0():toString_1( l_ev:getMotionGesture_0() ) )
            Self:f_logUtil:put_4( l_stringBuffer:toString_0(), Self, e"release", l_e )
                ELSE
                    Break( jvcN69853 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD onScrolledMotionGestureEvent_1(l_motionGestureEvent) CLASS GameMotionGestureListener
    RETURN NIL

    
METHOD onMotionGestureEvent_1(l_ev) CLASS GameMotionGestureListener
   LOCAL l_motionGestureInput, jvcN70322, l_e, l_stringBuffer
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_motionGestureInput := l_ev:getMotionGesture_0()
            IF ( JR_Eq( l_motionGestureInput, TouchMotionGestureFactory_jcls():getInstance_0():f_PRESSED ) )
                ::onPressedMotionGestureEvent_1( l_ev )
            ELSEIF ( JR_Eq( l_motionGestureInput, TouchMotionGestureFactory_jcls():getInstance_0():f_RELEASED ) )
                ::released_1( l_ev )
            ELSE
                Self:f_motionGestureCollection:add_1( l_motionGestureInput )
                Self:f_signed:onMotionGestureCompleted_1( Self:f_motionGestureCollection )
                Self:f_motionGestureCollection:clear_0()
                Self:f_touchGestureCollection:clear_0()
            ENDIF
        RECOVER USING jvcN70322
            IF ValType( jvcN70322 ) != "C"
                jvcN70322 := JR_Caught( jvcN70322 )
                IF JR_InstanceOf( jvcN70322, "Exception" )
                l_e := jvcN70322
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_commonStrings:f_EXCEPTION_LABEL )
            l_stringBuffer:append_1( StringUtil_jcls():getInstance_0():toString_1( l_ev:getMotionGesture_0() ) )
            Self:f_logUtil:put_4( l_stringBuffer:toString_0(), Self, e"onMotionGestureEvent", l_e )
                ELSE
                    Break( jvcN70322 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



