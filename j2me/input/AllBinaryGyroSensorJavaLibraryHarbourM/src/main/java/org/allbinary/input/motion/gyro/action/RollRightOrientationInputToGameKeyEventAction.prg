// Generated Code Do Not Modify
// package org.allbinary.input.motion.gyro.action
#include "hbclass.ch"

CREATE CLASS RollRightOrientationInputToGameK_58c6623352 INHERIT GameKeyCompleteMotionGestureInputEvent
   MESSAGE initFields_RollRightOrientationI_d0e46e1226 METHOD jm1()
   MESSAGE jinit_RollRightOrientationInputT_29b728007e METHOD jm2()
ENDCLASS

CREATE CLASS RollRightOrientationInputToGameK_58c6623352_jstatics
   VAR f_instance
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION RollRightOrientationInputToGameK_58c6623352_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RollRightOrientationInputToGameK_58c6623352_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RollRightOrientationInputToGameK_58c6623352_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS RollRightOrientationInputToGameK_58c6623352
   RollRightOrientationInputToGameK_58c6623352_jcls()
   RETURN Self

    
METHOD jm1() CLASS RollRightOrientationInputToGameK_58c6623352_jstatics
        IF ( JR_Eq( RollRightOrientationInputToGameK_58c6623352_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            RollRightOrientationInputToGameK_58c6623352_jcls():f_instance := RollRightOrientationInputToGameK_58c6623352():jinit_RollRightOrientationInputT_29b728007e()
        ENDIF
        RETURN RollRightOrientationInputToGameK_58c6623352_jcls():f_instance

    
METHOD jm2() CLASS RollRightOrientationInputToGameK_58c6623352
        ::GameKeyCompleteMotionGestureInputEvent:jinit_GameKeyCompleteMotionGestu_1e0ff30f9b( e"Roll Right Action", OrientationMotionGestureFactory_jcls():getInstance_0():f_ROLL_RIGHT, PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0() )
        ::initFields_RollRightOrientationI_d0e46e1226()
   RETURN Self



