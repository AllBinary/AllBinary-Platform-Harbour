// Generated Code Do Not Modify
// package org.allbinary.android.input.motion.api1
#include "hbclass.ch"

CREATE CLASS GameInputMotionEventProcessorAPI1 INHERIT BaseGameInputMotionEventProcessor
   VAR f_logUtil
   VAR f_motionRecognizer
   MESSAGE initFields_GameInputMotionEventProcessorAPI1 METHOD jm1()
   MESSAGE jinit_GameInputMotionEventProcessorAPI1_0 METHOD jm2()
   METHOD process_1(l_motionEvent)
ENDCLASS

CREATE CLASS GameInputMotionEventProcessorAPI1_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameInputMotionEventProcessorAPI1_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInputMotionEventProcessorAPI1_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInputMotionEventProcessorAPI1_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS GameInputMotionEventProcessorAPI1
   GameInputMotionEventProcessorAPI1_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_motionRecognizer := AllMotionRecognizer():jinit_AllMotionRecognizer_0()
   RETURN Self

    
METHOD getInstance_0() CLASS GameInputMotionEventProcessorAPI1_jstatics
        IF ( JR_Eq( GameInputMotionEventProcessorAPI1_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            GameInputMotionEventProcessorAPI1_jcls():f_instance := GameInputMotionEventProcessorAPI1():jinit_GameInputMotionEventProcessorAPI1_0()
        ENDIF
        RETURN GameInputMotionEventProcessorAPI1_jcls():f_instance

    
METHOD jm2() CLASS GameInputMotionEventProcessorAPI1
   ::BaseGameInputMotionEventProcessor:jinit_BaseGameInputMotionEventProcessor_0()
   ::initFields_GameInputMotionEventProcessorAPI1()
   RETURN Self

    
METHOD process_1(l_motionEvent) CLASS GameInputMotionEventProcessorAPI1
   LOCAL l_x, l_y, l_action, jvcN68508, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_x := JR_D2I( l_motionEvent:getX_0() )
            l_y := JR_D2I( l_motionEvent:getY_0() )
            l_action := l_motionEvent:getAction_0()
            IF ( JR_Eq( l_action, MotionEvent_jcls():f_ACTION_DOWN ) )
                Self:f_motionRecognizer:processStartMotionEvent_4( l_x, l_y, l_motionEvent:getDeviceId_0(), 0 )
            ELSEIF ( ( JR_Eq( l_action, MotionEvent_jcls():f_ACTION_UP ) ) .OR. ( JR_Eq( l_action, MotionEvent_jcls():f_ACTION_CANCEL ) ) )
                Self:f_motionRecognizer:processEndMotionEvent_4( l_x, l_y, l_motionEvent:getDeviceId_0(), 0 )
            ELSEIF ( JR_Eq( l_action, MotionEvent_jcls():f_ACTION_MOVE ) )
                Self:f_motionRecognizer:processDraggedMotionEvent_4( l_x, l_y, l_motionEvent:getDeviceId_0(), 0 )
            ENDIF
        RECOVER USING jvcN68508
            IF ValType( jvcN68508 ) != "C"
                jvcN68508 := JR_Caught( jvcN68508 )
                IF JR_InstanceOf( jvcN68508, "Exception" )
                l_e := jvcN68508
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_PROCESS, l_e )
                ELSE
                    Break( jvcN68508 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



