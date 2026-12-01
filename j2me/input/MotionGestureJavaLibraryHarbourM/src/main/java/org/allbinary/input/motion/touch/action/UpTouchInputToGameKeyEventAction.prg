// Generated Code Do Not Modify
// package org.allbinary.input.motion.touch.action
#include "hbclass.ch"

CREATE CLASS UpTouchInputToGameKeyEventAction INHERIT GameKeyCompleteMotionGestureInputEvent
   MESSAGE initFields_UpTouchInputToGameKeyEventAction METHOD jm1()
   MESSAGE jinit_UpTouchInputToGameKeyEventAction_0 METHOD jm2()
ENDCLASS

CREATE CLASS UpTouchInputToGameKeyEventAction_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION UpTouchInputToGameKeyEventAction_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpTouchInputToGameKeyEventAction_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpTouchInputToGameKeyEventAction_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS UpTouchInputToGameKeyEventAction
   UpTouchInputToGameKeyEventAction_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS UpTouchInputToGameKeyEventAction_jstatics
        IF ( JR_Eq( UpTouchInputToGameKeyEventAction_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            UpTouchInputToGameKeyEventAction_jcls():f_instance := UpTouchInputToGameKeyEventAction():jinit_UpTouchInputToGameKeyEventAction_0()
        ENDIF
        RETURN UpTouchInputToGameKeyEventAction_jcls():f_instance

    
METHOD jm2() CLASS UpTouchInputToGameKeyEventAction
        ::GameKeyCompleteMotionGestureInputEvent:jinit_GameKeyCompleteMotionGestu_1e0ff30f9b( e"Up Action", TouchMotionGestureFactory_jcls():getInstance_0():f_UP, PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0() )
        ::initFields_UpTouchInputToGameKeyEventAction()
   RETURN Self



