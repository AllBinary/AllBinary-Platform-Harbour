// Generated Code Do Not Modify
// package org.allbinary.game.input.motion.action
#include "hbclass.ch"

CREATE CLASS GameKeyCompleteMotionGestureInputEvent INHERIT CompleteMotionGestureInputEvent
   VAR f_gameKey
   VAR f_gameKeyEvent
   MESSAGE initFields_GameKeyCompleteMotion_5d3fb23dae METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GameKeyCompleteMotionGestu_1e0ff30f9b METHOD jm2(l_name, l_motionGestureInput, l_inputToGameKeyMapping)
   METHOD getSourceId_0()
   METHOD update_0()
   METHOD setGameKeyEvent_1(l_gameKeyEvent)
   METHOD getGameKeyEvent_0()
   METHOD setGameKey_1(l_gameKey)
   METHOD getGameKey_0()
ENDCLASS

CREATE CLASS GameKeyCompleteMotionGestureInputEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameKeyCompleteMotionGestureInputEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameKeyCompleteMotionGestureInputEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameKeyCompleteMotionGestureInputEvent_jstatics
   RETURN Self

METHOD jm1() CLASS GameKeyCompleteMotionGestureInputEvent
   GameKeyCompleteMotionGestureInputEvent_jcls()
    ::f_gameKey := GameKey_jcls():f_NULL_GAME_KEY
    ::f_gameKeyEvent := GameKeyEvent_jcls():f_NONE
   RETURN Self

METHOD jifaces() CLASS GameKeyCompleteMotionGestureInputEvent
   RETURN " GameKeyEventSourceInterface " + ::CompleteMotionGestureInputEvent:jifaces()

    
METHOD jm2(l_name, l_motionGestureInput, l_inputToGameKeyMapping) CLASS GameKeyCompleteMotionGestureInputEvent
        ::CompleteMotionGestureInputEvent:jinit_CompleteMotionGestureInputEvent_2( l_name, l_motionGestureInput )
        ::initFields_GameKeyCompleteMotion_5d3fb23dae()
   RETURN Self

    
METHOD getSourceId_0() CLASS GameKeyCompleteMotionGestureInputEvent
        RETURN 0

    
METHOD update_0() CLASS GameKeyCompleteMotionGestureInputEvent
    RETURN NIL

    
METHOD setGameKeyEvent_1(l_gameKeyEvent) CLASS GameKeyCompleteMotionGestureInputEvent
        Self:f_gameKeyEvent := l_gameKeyEvent
    RETURN NIL

    
METHOD getGameKeyEvent_0() CLASS GameKeyCompleteMotionGestureInputEvent
        RETURN Self:f_gameKeyEvent

    
METHOD setGameKey_1(l_gameKey) CLASS GameKeyCompleteMotionGestureInputEvent
        Self:f_gameKey := l_gameKey
    RETURN NIL

    
METHOD getGameKey_0() CLASS GameKeyCompleteMotionGestureInputEvent
        RETURN Self:f_gameKey



