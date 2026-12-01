// Generated Code Do Not Modify
// package org.allbinary.input.motion.gyro.action
#include "hbclass.ch"

CREATE CLASS UpOrientationInputToGameKeyEventAction INHERIT GameKeyCompleteMotionGestureInputEvent
   MESSAGE initFields_UpOrientationInputToG_761ba95c24 METHOD jm1()
   MESSAGE jinit_UpOrientationInputToGameKe_6fca9c688e METHOD jm2()
ENDCLASS

CREATE CLASS UpOrientationInputToGameKeyEventAction_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION UpOrientationInputToGameKeyEventAction_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpOrientationInputToGameKeyEventAction_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpOrientationInputToGameKeyEventAction_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS UpOrientationInputToGameKeyEventAction
   UpOrientationInputToGameKeyEventAction_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS UpOrientationInputToGameKeyEventAction_jstatics
        IF ( JR_Eq( UpOrientationInputToGameKeyEventAction_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            UpOrientationInputToGameKeyEventAction_jcls():f_instance := UpOrientationInputToGameKeyEventAction():jinit_UpOrientationInputToGameKe_6fca9c688e()
        ENDIF
        RETURN UpOrientationInputToGameKeyEventAction_jcls():f_instance

    
METHOD jm2() CLASS UpOrientationInputToGameKeyEventAction
        ::GameKeyCompleteMotionGestureInputEvent:jinit_GameKeyCompleteMotionGestu_1e0ff30f9b( e"Up Action", OrientationMotionGestureFactory_jcls():getInstance_0():f_UP, PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0() )
        ::initFields_UpOrientationInputToG_761ba95c24()
   RETURN Self



