// Generated Code Do Not Modify
// package org.allbinary.input.motion.trackball.action
#include "hbclass.ch"

CREATE CLASS DownTrackballInputToGameKeyEventAction INHERIT GameKeyCompleteMotionGestureInputEvent
   MESSAGE initFields_DownTrackballInputToG_781b666c71 METHOD jm1()
   MESSAGE jinit_DownTrackballInputToGameKe_f0cf56999b METHOD jm2()
ENDCLASS

CREATE CLASS DownTrackballInputToGameKeyEventAction_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DownTrackballInputToGameKeyEventAction_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownTrackballInputToGameKeyEventAction_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownTrackballInputToGameKeyEventAction_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS DownTrackballInputToGameKeyEventAction
   DownTrackballInputToGameKeyEventAction_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS DownTrackballInputToGameKeyEventAction_jstatics
        IF ( JR_Eq( DownTrackballInputToGameKeyEventAction_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            DownTrackballInputToGameKeyEventAction_jcls():f_instance := DownTrackballInputToGameKeyEventAction():jinit_DownTrackballInputToGameKe_f0cf56999b()
        ENDIF
        RETURN DownTrackballInputToGameKeyEventAction_jcls():f_instance

    
METHOD jm2() CLASS DownTrackballInputToGameKeyEventAction
        ::GameKeyCompleteMotionGestureInputEvent:jinit_GameKeyCompleteMotionGestu_1e0ff30f9b( e"Down Action", TrackballMotionGestureFactory_jcls():getInstance_0():f_DOWN, PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0() )
        ::initFields_DownTrackballInputToG_781b666c71()
   RETURN Self



