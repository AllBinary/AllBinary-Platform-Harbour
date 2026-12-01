// Generated Code Do Not Modify
// package org.allbinary.game.input.motion.action
#include "hbclass.ch"

CREATE CLASS SingleKeyPressGameKeyFromMotionG_09e1f754e1 INHERIT CompleteMotionGestureInputEventListener
   VAR f_logUtil
   MESSAGE initFields_SingleKeyPressGameKey_6381cdc4b5 METHOD jm1()
   MESSAGE jinit_SingleKeyPressGameKeyFromM_fc27c9520d METHOD jm2()
   METHOD onEvent_1(l_eventObject)
   MESSAGE onCompleteMotionGestureInputEvent_1 METHOD jm3(l_completeMotionGestureInputEvent)
ENDCLASS

CREATE CLASS SingleKeyPressGameKeyFromMotionG_09e1f754e1_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SingleKeyPressGameKeyFromMotionG_09e1f754e1_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SingleKeyPressGameKeyFromMotionG_09e1f754e1_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SingleKeyPressGameKeyFromMotionG_09e1f754e1_jstatics
   RETURN Self

METHOD jm1() CLASS SingleKeyPressGameKeyFromMotionG_09e1f754e1
   SingleKeyPressGameKeyFromMotionG_09e1f754e1_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jm2() CLASS SingleKeyPressGameKeyFromMotionG_09e1f754e1
   ::CompleteMotionGestureInputEventListener:jinit_CompleteMotionGestureInput_f5a413bb65()
   ::initFields_SingleKeyPressGameKey_6381cdc4b5()
   RETURN Self

    
METHOD onEvent_1(l_eventObject) CLASS SingleKeyPressGameKeyFromMotionG_09e1f754e1
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD jm3(l_completeMotionGestureInputEvent) CLASS SingleKeyPressGameKeyFromMotionG_09e1f754e1
   LOCAL l_gameKeyCompleteMotionGestureInputEvent, l_gameKeyEvent, jvcN68852, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_gameKeyCompleteMotionGestureInputEvent := l_completeMotionGestureInputEvent
            l_gameKeyEvent := l_gameKeyCompleteMotionGestureInputEvent:getGameKeyEvent_0()
            PressGameKeyEventHandler_jcls():getInstance_0():fireEvent_1( l_gameKeyEvent )
        RECOVER USING jvcN68852
            IF ValType( jvcN68852 ) != "C"
                jvcN68852 := JR_Caught( jvcN68852 )
                IF JR_InstanceOf( jvcN68852, "Exception" )
                l_e := jvcN68852
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"onCompleteMotionGestureInputEvent", l_e )
                ELSE
                    Break( jvcN68852 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



