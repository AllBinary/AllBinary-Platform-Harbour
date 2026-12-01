// Generated Code Do Not Modify
// package org.allbinary.input.motion.gyro.action
#include "hbclass.ch"

CREATE CLASS DownOrientationInputToGameKeyEventAction INHERIT GameKeyCompleteMotionGestureInputEvent
   MESSAGE initFields_DownOrientationInputT_50896c026b METHOD jm1()
   MESSAGE jinit_DownOrientationInputToGame_b841d70ed5 METHOD jm2()
ENDCLASS

CREATE CLASS DownOrientationInputToGameKeyEventAction_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DownOrientationInputToGameKeyEventAction_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownOrientationInputToGameKeyEventAction_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownOrientationInputToGameKeyEventAction_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS DownOrientationInputToGameKeyEventAction
   DownOrientationInputToGameKeyEventAction_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS DownOrientationInputToGameKeyEventAction_jstatics
        IF ( JR_Eq( DownOrientationInputToGameKeyEventAction_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            DownOrientationInputToGameKeyEventAction_jcls():f_instance := DownOrientationInputToGameKeyEventAction():jinit_DownOrientationInputToGame_b841d70ed5()
        ENDIF
        RETURN DownOrientationInputToGameKeyEventAction_jcls():f_instance

    
METHOD jm2() CLASS DownOrientationInputToGameKeyEventAction
        ::GameKeyCompleteMotionGestureInputEvent:jinit_GameKeyCompleteMotionGestu_1e0ff30f9b( e"Down Action", OrientationMotionGestureFactory_jcls():getInstance_0():f_DOWN, PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0() )
        ::initFields_DownOrientationInputT_50896c026b()
   RETURN Self



