// Generated Code Do Not Modify
// package org.allbinary.input.motion.touch.action
#include "hbclass.ch"

CREATE CLASS LeftTouchInputToGameKeyEventAction INHERIT GameKeyCompleteMotionGestureInputEvent
   MESSAGE initFields_LeftTouchInputToGameK_48d4dbd2c1 METHOD jm1()
   MESSAGE jinit_LeftTouchInputToGameKeyEventAction_0 METHOD jm2()
ENDCLASS

CREATE CLASS LeftTouchInputToGameKeyEventAction_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LeftTouchInputToGameKeyEventAction_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LeftTouchInputToGameKeyEventAction_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LeftTouchInputToGameKeyEventAction_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS LeftTouchInputToGameKeyEventAction
   LeftTouchInputToGameKeyEventAction_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS LeftTouchInputToGameKeyEventAction_jstatics
        IF ( JR_Eq( LeftTouchInputToGameKeyEventAction_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            LeftTouchInputToGameKeyEventAction_jcls():f_instance := LeftTouchInputToGameKeyEventAction():jinit_LeftTouchInputToGameKeyEventAction_0()
        ENDIF
        RETURN LeftTouchInputToGameKeyEventAction_jcls():f_instance

    
METHOD jm2() CLASS LeftTouchInputToGameKeyEventAction
        ::GameKeyCompleteMotionGestureInputEvent:jinit_GameKeyCompleteMotionGestu_1e0ff30f9b( e"Left Action", TouchMotionGestureFactory_jcls():getInstance_0():f_LEFT, PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0() )
        ::initFields_LeftTouchInputToGameK_48d4dbd2c1()
   RETURN Self



