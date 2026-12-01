// Generated Code Do Not Modify
// package org.allbinary.input.motion.trackball.action
#include "hbclass.ch"

CREATE CLASS LeftTrackballInputToGameKeyEventAction INHERIT GameKeyCompleteMotionGestureInputEvent
   MESSAGE initFields_LeftTrackballInputToG_e0124ece96 METHOD jm1()
   MESSAGE jinit_LeftTrackballInputToGameKe_36adaf0680 METHOD jm2()
ENDCLASS

CREATE CLASS LeftTrackballInputToGameKeyEventAction_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LeftTrackballInputToGameKeyEventAction_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LeftTrackballInputToGameKeyEventAction_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LeftTrackballInputToGameKeyEventAction_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS LeftTrackballInputToGameKeyEventAction
   LeftTrackballInputToGameKeyEventAction_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS LeftTrackballInputToGameKeyEventAction_jstatics
        IF ( JR_Eq( LeftTrackballInputToGameKeyEventAction_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            LeftTrackballInputToGameKeyEventAction_jcls():f_instance := LeftTrackballInputToGameKeyEventAction():jinit_LeftTrackballInputToGameKe_36adaf0680()
        ENDIF
        RETURN LeftTrackballInputToGameKeyEventAction_jcls():f_instance

    
METHOD jm2() CLASS LeftTrackballInputToGameKeyEventAction
        ::GameKeyCompleteMotionGestureInputEvent:jinit_GameKeyCompleteMotionGestu_1e0ff30f9b( e"Left Action", TrackballMotionGestureFactory_jcls():getInstance_0():f_LEFT, PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0() )
        ::initFields_LeftTrackballInputToG_e0124ece96()
   RETURN Self



