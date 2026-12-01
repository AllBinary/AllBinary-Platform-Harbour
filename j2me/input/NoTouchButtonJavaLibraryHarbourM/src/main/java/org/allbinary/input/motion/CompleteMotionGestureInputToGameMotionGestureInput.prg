// Generated Code Do Not Modify
// package org.allbinary.input.motion
#include "hbclass.ch"

CREATE CLASS CompleteMotionGestureInputToGame_73b7a9af99 INHERIT JObject
   VAR f_commonStrings
   MESSAGE initFields_CompleteMotionGesture_9fe61bf545 METHOD jm1()
   MESSAGE jinit_CompleteMotionGestureInput_95100f6fef METHOD jm2()
   METHOD init_0()
ENDCLASS

CREATE CLASS CompleteMotionGestureInputToGame_73b7a9af99_jstatics
   VAR f_instance
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION CompleteMotionGestureInputToGame_73b7a9af99_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompleteMotionGestureInputToGame_73b7a9af99_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompleteMotionGestureInputToGame_73b7a9af99_jstatics
    ::f_instance := CompleteMotionGestureInputToGame_73b7a9af99():jinit_CompleteMotionGestureInput_95100f6fef()
   RETURN Self

METHOD jm1() CLASS CompleteMotionGestureInputToGame_73b7a9af99
   CompleteMotionGestureInputToGame_73b7a9af99_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jm2() CLASS CompleteMotionGestureInputToGame_73b7a9af99
   ::JObject:jinit_JObject_0()
   ::initFields_CompleteMotionGesture_9fe61bf545()
   RETURN Self

    
METHOD jm1() CLASS CompleteMotionGestureInputToGame_73b7a9af99_jstatics
        RETURN CompleteMotionGestureInputToGame_73b7a9af99_jcls():f_instance

    
METHOD init_0() CLASS CompleteMotionGestureInputToGame_73b7a9af99
        PreLogUtil_jcls():put_3( e"No Touch Button = No Compound Motion Gestures", Self, Self:f_commonStrings:f_INIT )
    RETURN NIL



