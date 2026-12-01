// Generated Code Do Not Modify
// package org.allbinary.input.motion.trackball.action
#include "hbclass.ch"

CREATE CLASS RightTrackballInputToGameKeyEventAction INHERIT GameKeyCompleteMotionGestureInputEvent
   MESSAGE initFields_RightTrackballInputTo_fa95ada9a9 METHOD jm1()
   MESSAGE jinit_RightTrackballInputToGameK_d8683fac81 METHOD jm2()
ENDCLASS

CREATE CLASS RightTrackballInputToGameKeyEventAction_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RightTrackballInputToGameKeyEventAction_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RightTrackballInputToGameKeyEventAction_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RightTrackballInputToGameKeyEventAction_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS RightTrackballInputToGameKeyEventAction
   RightTrackballInputToGameKeyEventAction_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS RightTrackballInputToGameKeyEventAction_jstatics
        IF ( JR_Eq( RightTrackballInputToGameKeyEventAction_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            RightTrackballInputToGameKeyEventAction_jcls():f_instance := RightTrackballInputToGameKeyEventAction():jinit_RightTrackballInputToGameK_d8683fac81()
        ENDIF
        RETURN RightTrackballInputToGameKeyEventAction_jcls():f_instance

    
METHOD jm2() CLASS RightTrackballInputToGameKeyEventAction
        ::GameKeyCompleteMotionGestureInputEvent:jinit_GameKeyCompleteMotionGestu_1e0ff30f9b( e"Right Action", TrackballMotionGestureFactory_jcls():getInstance_0():f_RIGHT, PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0() )
        ::initFields_RightTrackballInputTo_fa95ada9a9()
   RETURN Self



