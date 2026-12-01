// Generated Code Do Not Modify
// package org.allbinary.input.motion.touch.action
#include "hbclass.ch"

CREATE CLASS RightTouchInputToGameKeyEventAction INHERIT GameKeyCompleteMotionGestureInputEvent
   MESSAGE initFields_RightTouchInputToGame_06f2312f54 METHOD jm1()
   MESSAGE jinit_RightTouchInputToGameKeyEventAction_0 METHOD jm2()
ENDCLASS

CREATE CLASS RightTouchInputToGameKeyEventAction_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RightTouchInputToGameKeyEventAction_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RightTouchInputToGameKeyEventAction_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RightTouchInputToGameKeyEventAction_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS RightTouchInputToGameKeyEventAction
   RightTouchInputToGameKeyEventAction_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS RightTouchInputToGameKeyEventAction_jstatics
        IF ( JR_Eq( RightTouchInputToGameKeyEventAction_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            RightTouchInputToGameKeyEventAction_jcls():f_instance := RightTouchInputToGameKeyEventAction():jinit_RightTouchInputToGameKeyEventAction_0()
        ENDIF
        RETURN RightTouchInputToGameKeyEventAction_jcls():f_instance

    
METHOD jm2() CLASS RightTouchInputToGameKeyEventAction
        ::GameKeyCompleteMotionGestureInputEvent:jinit_GameKeyCompleteMotionGestu_1e0ff30f9b( e"Right Action", TouchMotionGestureFactory_jcls():getInstance_0():f_RIGHT, PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0() )
        ::initFields_RightTouchInputToGame_06f2312f54()
   RETURN Self



