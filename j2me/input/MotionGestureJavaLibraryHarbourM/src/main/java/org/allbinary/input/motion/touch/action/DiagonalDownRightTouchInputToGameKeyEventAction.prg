// Generated Code Do Not Modify
// package org.allbinary.input.motion.touch.action
#include "hbclass.ch"

CREATE CLASS DiagonalDownRightTouchInputToGam_57a136b109 INHERIT GameKeyCompleteMotionGestureInputEvent
   MESSAGE initFields_DiagonalDownRightTouc_406bc62add METHOD jm1()
   MESSAGE jinit_DiagonalDownRightTouchInpu_9f22b859b5 METHOD jm2()
ENDCLASS

CREATE CLASS DiagonalDownRightTouchInputToGam_57a136b109_jstatics
   VAR f_instance
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION DiagonalDownRightTouchInputToGam_57a136b109_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DiagonalDownRightTouchInputToGam_57a136b109_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DiagonalDownRightTouchInputToGam_57a136b109_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS DiagonalDownRightTouchInputToGam_57a136b109
   DiagonalDownRightTouchInputToGam_57a136b109_jcls()
   RETURN Self

    
METHOD jm1() CLASS DiagonalDownRightTouchInputToGam_57a136b109_jstatics
        IF ( JR_Eq( DiagonalDownRightTouchInputToGam_57a136b109_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            DiagonalDownRightTouchInputToGam_57a136b109_jcls():f_instance := DiagonalDownRightTouchInputToGam_57a136b109():jinit_DiagonalDownRightTouchInpu_9f22b859b5()
        ENDIF
        RETURN DiagonalDownRightTouchInputToGam_57a136b109_jcls():f_instance

    
METHOD jm2() CLASS DiagonalDownRightTouchInputToGam_57a136b109
        ::GameKeyCompleteMotionGestureInputEvent:jinit_GameKeyCompleteMotionGestu_1e0ff30f9b( e"Diagonal Down Right Action", TouchMotionGestureFactory_jcls():getInstance_0():f_DIAGONAL_DOWN_RIGHT, PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0() )
        ::initFields_DiagonalDownRightTouc_406bc62add()
   RETURN Self



