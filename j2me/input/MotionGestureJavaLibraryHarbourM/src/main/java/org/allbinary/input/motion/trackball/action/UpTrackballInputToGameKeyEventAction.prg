// Generated Code Do Not Modify
// package org.allbinary.input.motion.trackball.action
#include "hbclass.ch"

CREATE CLASS UpTrackballInputToGameKeyEventAction INHERIT GameKeyCompleteMotionGestureInputEvent
   MESSAGE initFields_UpTrackballInputToGam_fc4670e06a METHOD jm1()
   MESSAGE jinit_UpTrackballInputToGameKeyEventAction_0 METHOD jm2()
ENDCLASS

CREATE CLASS UpTrackballInputToGameKeyEventAction_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION UpTrackballInputToGameKeyEventAction_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpTrackballInputToGameKeyEventAction_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpTrackballInputToGameKeyEventAction_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS UpTrackballInputToGameKeyEventAction
   UpTrackballInputToGameKeyEventAction_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS UpTrackballInputToGameKeyEventAction_jstatics
        IF ( JR_Eq( UpTrackballInputToGameKeyEventAction_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            UpTrackballInputToGameKeyEventAction_jcls():f_instance := UpTrackballInputToGameKeyEventAction():jinit_UpTrackballInputToGameKeyEventAction_0()
        ENDIF
        RETURN UpTrackballInputToGameKeyEventAction_jcls():f_instance

    
METHOD jm2() CLASS UpTrackballInputToGameKeyEventAction
        ::GameKeyCompleteMotionGestureInputEvent:jinit_GameKeyCompleteMotionGestu_1e0ff30f9b( e"Up Action", TrackballMotionGestureFactory_jcls():getInstance_0():f_UP, PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0() )
        ::initFields_UpTrackballInputToGam_fc4670e06a()
   RETURN Self



