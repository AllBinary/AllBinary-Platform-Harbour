// Generated Code Do Not Modify
// package org.allbinary.game.input.motion.action
#include "hbclass.ch"

CREATE CLASS GameKeyFromMotionGestureEventListener INHERIT CompleteMotionGestureInputEventListener
   VAR f_logUtil
   VAR f_previousGameKeyEvent
   MESSAGE initFields_GameKeyFromMotionGest_5d69e5d521 METHOD jm1()
   MESSAGE jinit_GameKeyFromMotionGestureEv_dca86907b9 METHOD jm2()
   METHOD onEvent_1(l_eventObject)
   MESSAGE onCompleteMotionGestureInputEvent_1 METHOD jm3(l_completeMotionGestureInputEvent)
ENDCLASS

CREATE CLASS GameKeyFromMotionGestureEventListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameKeyFromMotionGestureEventListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameKeyFromMotionGestureEventListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameKeyFromMotionGestureEventListener_jstatics
   RETURN Self

METHOD jm1() CLASS GameKeyFromMotionGestureEventListener
   GameKeyFromMotionGestureEventListener_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_previousGameKeyEvent := GameKeyEvent_jcls():f_NONE
   RETURN Self

METHOD jm2() CLASS GameKeyFromMotionGestureEventListener
   ::CompleteMotionGestureInputEventListener:jinit_CompleteMotionGestureInput_f5a413bb65()
   ::initFields_GameKeyFromMotionGest_5d69e5d521()
   RETURN Self

    
METHOD onEvent_1(l_eventObject) CLASS GameKeyFromMotionGestureEventListener
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD jm3(l_completeMotionGestureInputEvent) CLASS GameKeyFromMotionGestureEventListener
   LOCAL l_gameKeyCompleteMotionGestureInputEvent, l_gameKeyEvent, jvcN69233, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_gameKeyCompleteMotionGestureInputEvent := l_completeMotionGestureInputEvent
            l_gameKeyEvent := l_gameKeyCompleteMotionGestureInputEvent:getGameKeyEvent_0()
            IF ( ! JR_Eq( l_gameKeyEvent, Self:f_previousGameKeyEvent ) )
                IF ( ! JR_Eq( Self:f_previousGameKeyEvent, GameKeyEvent_jcls():f_NONE ) )
                    UpGameKeyEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_previousGameKeyEvent )
                ENDIF
                Self:f_previousGameKeyEvent := l_gameKeyEvent
                IF ( ( l_gameKeyEvent != NIL ) .AND. ( ! JR_Eq( l_gameKeyEvent, GameKeyEvent_jcls():f_NONE ) ) )
                    DownGameKeyEventHandler_jcls():getInstance_0():fireEvent_1( l_gameKeyEvent )
                ENDIF
            ENDIF
        RECOVER USING jvcN69233
            IF ValType( jvcN69233 ) != "C"
                jvcN69233 := JR_Caught( jvcN69233 )
                IF JR_InstanceOf( jvcN69233, "Exception" )
                l_e := jvcN69233
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"onCompleteMotionGestureInputEvent", l_e )
                ELSE
                    Break( jvcN69233 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



