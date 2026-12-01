// Generated Code Do Not Modify
// package org.allbinary.input.motion.gyro.action
#include "hbclass.ch"

CREATE CLASS RightOrientationInputToGameKeyEventAction INHERIT GameKeyCompleteMotionGestureInputEvent
   MESSAGE initFields_RightOrientationInput_1d8ed8d1a3 METHOD jm1()
   MESSAGE jinit_RightOrientationInputToGam_1d44c7003b METHOD jm2()
ENDCLASS

CREATE CLASS RightOrientationInputToGameKeyEventAction_jstatics
   VAR f_instance
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION RightOrientationInputToGameKeyEventAction_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RightOrientationInputToGameKeyEventAction_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RightOrientationInputToGameKeyEventAction_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS RightOrientationInputToGameKeyEventAction
   RightOrientationInputToGameKeyEventAction_jcls()
   RETURN Self

    
METHOD jm1() CLASS RightOrientationInputToGameKeyEventAction_jstatics
        IF ( JR_Eq( RightOrientationInputToGameKeyEventAction_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            RightOrientationInputToGameKeyEventAction_jcls():f_instance := RightOrientationInputToGameKeyEventAction():jinit_RightOrientationInputToGam_1d44c7003b()
        ENDIF
        RETURN RightOrientationInputToGameKeyEventAction_jcls():f_instance

    
METHOD jm2() CLASS RightOrientationInputToGameKeyEventAction
        ::GameKeyCompleteMotionGestureInputEvent:jinit_GameKeyCompleteMotionGestu_1e0ff30f9b( e"Right Action", OrientationMotionGestureFactory_jcls():getInstance_0():f_RIGHT, PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0() )
        ::initFields_RightOrientationInput_1d8ed8d1a3()
   RETURN Self



