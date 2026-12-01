// Generated Code Do Not Modify
// package org.allbinary.input.motion.touch.action
#include "hbclass.ch"

CREATE CLASS ReleaseTouchInputToGameKeyEventAction INHERIT GameKeyCompleteMotionGestureInputEvent
   VAR f_NONE
   MESSAGE initFields_ReleaseTouchInputToGa_b7d8f6f83f METHOD jm1()
   MESSAGE jinit_ReleaseTouchInputToGameKey_5797bddb57 METHOD jm2()
   METHOD update_0()
ENDCLASS

CREATE CLASS ReleaseTouchInputToGameKeyEventAction_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ReleaseTouchInputToGameKeyEventAction_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ReleaseTouchInputToGameKeyEventAction_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ReleaseTouchInputToGameKeyEventAction_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS ReleaseTouchInputToGameKeyEventAction
   ReleaseTouchInputToGameKeyEventAction_jcls()
    ::f_NONE := GameKeyFactory_jcls():getInstance_0():f_NONE
   RETURN Self

    
METHOD getInstance_0() CLASS ReleaseTouchInputToGameKeyEventAction_jstatics
        IF ( JR_Eq( ReleaseTouchInputToGameKeyEventAction_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            ReleaseTouchInputToGameKeyEventAction_jcls():f_instance := ReleaseTouchInputToGameKeyEventAction():jinit_ReleaseTouchInputToGameKey_5797bddb57()
        ENDIF
        RETURN ReleaseTouchInputToGameKeyEventAction_jcls():f_instance

    
METHOD jm2() CLASS ReleaseTouchInputToGameKeyEventAction
   LOCAL jvcN68241, l_e, l_commonStrings
        ::GameKeyCompleteMotionGestureInputEvent:jinit_GameKeyCompleteMotionGestu_1e0ff30f9b( e"Release Action", TouchMotionGestureFactory_jcls():getInstance_0():f_RELEASED, PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0() )
        ::initFields_ReleaseTouchInputToGa_b7d8f6f83f()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::setGameKey_1( Self:f_NONE )
            ::setGameKeyEvent_1( GameKeyEventFactory_jcls():getInstance_0():getInstanceForInput_2( Self, Self:f_NONE ) )
        RECOVER USING jvcN68241
            IF ValType( jvcN68241 ) != "C"
                jvcN68241 := JR_Caught( jvcN68241 )
                IF JR_InstanceOf( jvcN68241, "Exception" )
                l_e := jvcN68241
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_CONSTRUCTOR, l_e )
                ELSE
                    Break( jvcN68241 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD update_0() CLASS ReleaseTouchInputToGameKeyEventAction
    RETURN NIL



