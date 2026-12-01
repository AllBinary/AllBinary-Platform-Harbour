// Generated Code Do Not Modify
// package org.allbinary.input.motion.touch.action
#include "hbclass.ch"

CREATE CLASS DownTouchInputToGameKeyEventAction INHERIT GameKeyCompleteMotionGestureInputEvent
   MESSAGE initFields_DownTouchInputToGameK_2d640a961c METHOD jm1()
   MESSAGE jinit_DownTouchInputToGameKeyEventAction_0 METHOD jm2()
ENDCLASS

CREATE CLASS DownTouchInputToGameKeyEventAction_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DownTouchInputToGameKeyEventAction_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownTouchInputToGameKeyEventAction_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownTouchInputToGameKeyEventAction_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS DownTouchInputToGameKeyEventAction
   DownTouchInputToGameKeyEventAction_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS DownTouchInputToGameKeyEventAction_jstatics
        IF ( JR_Eq( DownTouchInputToGameKeyEventAction_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            DownTouchInputToGameKeyEventAction_jcls():f_instance := DownTouchInputToGameKeyEventAction():jinit_DownTouchInputToGameKeyEventAction_0()
        ENDIF
        RETURN DownTouchInputToGameKeyEventAction_jcls():f_instance

    
METHOD jm2() CLASS DownTouchInputToGameKeyEventAction
        ::GameKeyCompleteMotionGestureInputEvent:jinit_GameKeyCompleteMotionGestu_1e0ff30f9b( e"Down Action", TouchMotionGestureFactory_jcls():getInstance_0():f_DOWN, PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0() )
        ::initFields_DownTouchInputToGameK_2d640a961c()
   RETURN Self



