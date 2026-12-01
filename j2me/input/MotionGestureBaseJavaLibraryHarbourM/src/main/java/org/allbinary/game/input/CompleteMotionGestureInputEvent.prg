// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS CompleteMotionGestureInputEvent INHERIT AllBinaryEventObject
   VAR f_logUtil
   VAR f_name
   VAR f_motionGestureInput
   MESSAGE initFields_CompleteMotionGestureInputEvent METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_CompleteMotionGestureInputEvent_2 METHOD jm2(l_name, l_motionGestureInput)
   METHOD setName_1(l_name)
   METHOD getName_0()
   METHOD setMotionGestureInput_1(l_motionGestureInput)
   METHOD getMotionGestureInput_0()
ENDCLASS

CREATE CLASS CompleteMotionGestureInputEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CompleteMotionGestureInputEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompleteMotionGestureInputEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompleteMotionGestureInputEvent_jstatics
   RETURN Self

METHOD jm1() CLASS CompleteMotionGestureInputEvent
   CompleteMotionGestureInputEvent_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_name := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_motionGestureInput := TouchMotionGestureFactory_jcls():getInstance_0():f_NO_MOTION
   RETURN Self

METHOD jifaces() CLASS CompleteMotionGestureInputEvent
   RETURN " CompleteMotionGestureInputInterface " + ::AllBinaryEventObject:jifaces()

    
METHOD jm2(l_name, l_motionGestureInput) CLASS CompleteMotionGestureInputEvent
   LOCAL jvcN67969, l_e, l_commonStrings
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_motionGestureInput )
        ::initFields_CompleteMotionGestureInputEvent()
        ::setName_1( l_name )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::setMotionGestureInput_1( l_motionGestureInput )
        RECOVER USING jvcN67969
            IF ValType( jvcN67969 ) != "C"
                jvcN67969 := JR_Caught( jvcN67969 )
                IF JR_InstanceOf( jvcN67969, "Exception" )
                l_e := jvcN67969
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"InputToGameKeyEventAction", l_e )
                ELSE
                    Break( jvcN67969 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD setName_1(l_name) CLASS CompleteMotionGestureInputEvent
        Self:f_name := l_name
    RETURN NIL

    
METHOD getName_0() CLASS CompleteMotionGestureInputEvent
        RETURN Self:f_name

    
METHOD setMotionGestureInput_1(l_motionGestureInput) CLASS CompleteMotionGestureInputEvent
        Self:f_motionGestureInput := l_motionGestureInput
    RETURN NIL

    
METHOD getMotionGestureInput_0() CLASS CompleteMotionGestureInputEvent
        RETURN Self:f_motionGestureInput



