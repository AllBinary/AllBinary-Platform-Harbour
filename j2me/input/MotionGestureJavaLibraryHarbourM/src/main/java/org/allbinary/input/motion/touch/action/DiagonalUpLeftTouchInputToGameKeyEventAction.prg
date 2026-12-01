// Generated Code Do Not Modify
// package org.allbinary.input.motion.touch.action
#include "hbclass.ch"

CREATE CLASS DiagonalUpLeftTouchInputToGameKeyEventAction INHERIT GameKeyCompleteMotionGestureInputEvent
   MESSAGE initFields_DiagonalUpLeftTouchIn_006eaa1751 METHOD jm1()
   MESSAGE jinit_DiagonalUpLeftTouchInputTo_7e65fd1dbb METHOD jm2()
ENDCLASS

CREATE CLASS DiagonalUpLeftTouchInputToGameKeyEventAction_jstatics
   VAR f_instance
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION DiagonalUpLeftTouchInputToGameKeyEventAction_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DiagonalUpLeftTouchInputToGameKeyEventAction_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DiagonalUpLeftTouchInputToGameKeyEventAction_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS DiagonalUpLeftTouchInputToGameKeyEventAction
   DiagonalUpLeftTouchInputToGameKeyEventAction_jcls()
   RETURN Self

    
METHOD jm1() CLASS DiagonalUpLeftTouchInputToGameKeyEventAction_jstatics
        IF ( JR_Eq( DiagonalUpLeftTouchInputToGameKeyEventAction_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            DiagonalUpLeftTouchInputToGameKeyEventAction_jcls():f_instance := DiagonalUpLeftTouchInputToGameKeyEventAction():jinit_DiagonalUpLeftTouchInputTo_7e65fd1dbb()
        ENDIF
        RETURN DiagonalUpLeftTouchInputToGameKeyEventAction_jcls():f_instance

    
METHOD jm2() CLASS DiagonalUpLeftTouchInputToGameKeyEventAction
        ::GameKeyCompleteMotionGestureInputEvent:jinit_GameKeyCompleteMotionGestu_1e0ff30f9b( e"Diagonal Up Left Action", TouchMotionGestureFactory_jcls():getInstance_0():f_DIAGONAL_UP_LEFT, PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0() )
        ::initFields_DiagonalUpLeftTouchIn_006eaa1751()
   RETURN Self



