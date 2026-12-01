// Generated Code Do Not Modify
// package org.allbinary.input.motion.gyro.action
#include "hbclass.ch"

CREATE CLASS RollLeftOrientationInputToGameKeyEventAction INHERIT GameKeyCompleteMotionGestureInputEvent
   MESSAGE initFields_RollLeftOrientationIn_499c13926d METHOD jm1()
   MESSAGE jinit_RollLeftOrientationInputTo_31def441d7 METHOD jm2()
ENDCLASS

CREATE CLASS RollLeftOrientationInputToGameKeyEventAction_jstatics
   VAR f_instance
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION RollLeftOrientationInputToGameKeyEventAction_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RollLeftOrientationInputToGameKeyEventAction_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RollLeftOrientationInputToGameKeyEventAction_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS RollLeftOrientationInputToGameKeyEventAction
   RollLeftOrientationInputToGameKeyEventAction_jcls()
   RETURN Self

    
METHOD jm1() CLASS RollLeftOrientationInputToGameKeyEventAction_jstatics
        IF ( JR_Eq( RollLeftOrientationInputToGameKeyEventAction_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            RollLeftOrientationInputToGameKeyEventAction_jcls():f_instance := RollLeftOrientationInputToGameKeyEventAction():jinit_RollLeftOrientationInputTo_31def441d7()
        ENDIF
        RETURN RollLeftOrientationInputToGameKeyEventAction_jcls():f_instance

    
METHOD jm2() CLASS RollLeftOrientationInputToGameKeyEventAction
        ::GameKeyCompleteMotionGestureInputEvent:jinit_GameKeyCompleteMotionGestu_1e0ff30f9b( e"Roll Left Action", OrientationMotionGestureFactory_jcls():getInstance_0():f_ROLL_LEFT, PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0() )
        ::initFields_RollLeftOrientationIn_499c13926d()
   RETURN Self



