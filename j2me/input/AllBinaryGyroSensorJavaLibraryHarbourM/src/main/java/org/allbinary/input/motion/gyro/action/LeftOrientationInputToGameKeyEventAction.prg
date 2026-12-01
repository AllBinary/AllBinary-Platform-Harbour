// Generated Code Do Not Modify
// package org.allbinary.input.motion.gyro.action
#include "hbclass.ch"

CREATE CLASS LeftOrientationInputToGameKeyEventAction INHERIT GameKeyCompleteMotionGestureInputEvent
   MESSAGE initFields_LeftOrientationInputT_9667c46f50 METHOD jm1()
   MESSAGE jinit_LeftOrientationInputToGame_ffebc7d67a METHOD jm2()
ENDCLASS

CREATE CLASS LeftOrientationInputToGameKeyEventAction_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LeftOrientationInputToGameKeyEventAction_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LeftOrientationInputToGameKeyEventAction_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LeftOrientationInputToGameKeyEventAction_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS LeftOrientationInputToGameKeyEventAction
   LeftOrientationInputToGameKeyEventAction_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS LeftOrientationInputToGameKeyEventAction_jstatics
        IF ( JR_Eq( LeftOrientationInputToGameKeyEventAction_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            LeftOrientationInputToGameKeyEventAction_jcls():f_instance := LeftOrientationInputToGameKeyEventAction():jinit_LeftOrientationInputToGame_ffebc7d67a()
        ENDIF
        RETURN LeftOrientationInputToGameKeyEventAction_jcls():f_instance

    
METHOD jm2() CLASS LeftOrientationInputToGameKeyEventAction
        ::GameKeyCompleteMotionGestureInputEvent:jinit_GameKeyCompleteMotionGestu_1e0ff30f9b( e"Left Action", OrientationMotionGestureFactory_jcls():getInstance_0():f_LEFT, PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0() )
        ::initFields_LeftOrientationInputT_9667c46f50()
   RETURN Self



