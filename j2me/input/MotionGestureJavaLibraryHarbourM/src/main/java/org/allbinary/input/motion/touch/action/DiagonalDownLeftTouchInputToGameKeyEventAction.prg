// Generated Code Do Not Modify
// package org.allbinary.input.motion.touch.action
#include "hbclass.ch"

CREATE CLASS DiagonalDownLeftTouchInputToGame_32a8f4c66c INHERIT GameKeyCompleteMotionGestureInputEvent
   MESSAGE initFields_DiagonalDownLeftTouch_be4c64c218 METHOD jm1()
   MESSAGE jinit_DiagonalDownLeftTouchInput_634f015882 METHOD jm2()
ENDCLASS

CREATE CLASS DiagonalDownLeftTouchInputToGame_32a8f4c66c_jstatics
   VAR f_instance
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION DiagonalDownLeftTouchInputToGame_32a8f4c66c_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DiagonalDownLeftTouchInputToGame_32a8f4c66c_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DiagonalDownLeftTouchInputToGame_32a8f4c66c_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS DiagonalDownLeftTouchInputToGame_32a8f4c66c
   DiagonalDownLeftTouchInputToGame_32a8f4c66c_jcls()
   RETURN Self

    
METHOD jm1() CLASS DiagonalDownLeftTouchInputToGame_32a8f4c66c_jstatics
        IF ( JR_Eq( DiagonalDownLeftTouchInputToGame_32a8f4c66c_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            DiagonalDownLeftTouchInputToGame_32a8f4c66c_jcls():f_instance := DiagonalDownLeftTouchInputToGame_32a8f4c66c():jinit_DiagonalDownLeftTouchInput_634f015882()
        ENDIF
        RETURN DiagonalDownLeftTouchInputToGame_32a8f4c66c_jcls():f_instance

    
METHOD jm2() CLASS DiagonalDownLeftTouchInputToGame_32a8f4c66c
        ::GameKeyCompleteMotionGestureInputEvent:jinit_GameKeyCompleteMotionGestu_1e0ff30f9b( e"Diagonal Down Left Action", TouchMotionGestureFactory_jcls():getInstance_0():f_DIAGONAL_DOWN_LEFT, PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0() )
        ::initFields_DiagonalDownLeftTouch_be4c64c218()
   RETURN Self



