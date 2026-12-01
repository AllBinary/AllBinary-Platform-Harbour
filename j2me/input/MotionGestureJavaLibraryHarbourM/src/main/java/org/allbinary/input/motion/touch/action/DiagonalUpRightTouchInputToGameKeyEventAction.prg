// Generated Code Do Not Modify
// package org.allbinary.input.motion.touch.action
#include "hbclass.ch"

CREATE CLASS DiagonalUpRightTouchInputToGameK_ca741f9df0 INHERIT GameKeyCompleteMotionGestureInputEvent
   MESSAGE initFields_DiagonalUpRightTouchI_42922b7cc4 METHOD jm1()
   MESSAGE jinit_DiagonalUpRightTouchInputT_e6eb353b9c METHOD jm2()
ENDCLASS

CREATE CLASS DiagonalUpRightTouchInputToGameK_ca741f9df0_jstatics
   VAR f_instance
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION DiagonalUpRightTouchInputToGameK_ca741f9df0_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DiagonalUpRightTouchInputToGameK_ca741f9df0_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DiagonalUpRightTouchInputToGameK_ca741f9df0_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS DiagonalUpRightTouchInputToGameK_ca741f9df0
   DiagonalUpRightTouchInputToGameK_ca741f9df0_jcls()
   RETURN Self

    
METHOD jm1() CLASS DiagonalUpRightTouchInputToGameK_ca741f9df0_jstatics
        IF ( JR_Eq( DiagonalUpRightTouchInputToGameK_ca741f9df0_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            DiagonalUpRightTouchInputToGameK_ca741f9df0_jcls():f_instance := DiagonalUpRightTouchInputToGameK_ca741f9df0():jinit_DiagonalUpRightTouchInputT_e6eb353b9c()
        ENDIF
        RETURN DiagonalUpRightTouchInputToGameK_ca741f9df0_jcls():f_instance

    
METHOD jm2() CLASS DiagonalUpRightTouchInputToGameK_ca741f9df0
        ::GameKeyCompleteMotionGestureInputEvent:jinit_GameKeyCompleteMotionGestu_1e0ff30f9b( e"Diagonal Up Right Action", TouchMotionGestureFactory_jcls():getInstance_0():f_DIAGONAL_UP_RIGHT, PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0() )
        ::initFields_DiagonalUpRightTouchI_42922b7cc4()
   RETURN Self



