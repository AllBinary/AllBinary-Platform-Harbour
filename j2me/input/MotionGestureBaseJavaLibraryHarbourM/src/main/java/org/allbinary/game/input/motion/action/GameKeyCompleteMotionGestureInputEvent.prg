// Generated Code Do Not Modify
// package org.allbinary.game.input.motion.action
#include "hbclass.ch"

CREATE CLASS GameKeyCompleteMotionGestureInputEvent INHERIT CompleteMotionGestureInputEvent
   VAR f_gameKeyEventFactory
   VAR f_SOURCE_ID INIT 0
   VAR f_gameKey
   VAR f_gameKeyEvent
   VAR f_inputToGameKeyMapping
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
    ::f_gameKeyEventFactory := GameKeyEventFactory_jcls():getInstance_0()
    ::f_SOURCE_ID := Self:f_gameKeyEventFactory:f_MOTION_GESTURE_SOURCE_ID
    ::f_gameKey := GameKey_jcls():f_NULL_GAME_KEY
    ::f_gameKeyEvent := GameKeyEvent_jcls():f_NONE
   RETURN Self

METHOD jifaces() CLASS GameKeyCompleteMotionGestureInputEvent
   RETURN " GameKeyEventSourceInterface " + ::CompleteMotionGestureInputEvent:jifaces()

    
METHOD jm2(l_name, l_motionGestureInput, l_inputToGameKeyMapping) CLASS GameKeyCompleteMotionGestureInputEvent
        ::CompleteMotionGestureInputEvent:jinit_CompleteMotionGestureInputEvent_2( l_name, l_motionGestureInput )
        ::initFields_GameKeyCompleteMotion_5d3fb23dae()
        Self:f_inputToGameKeyMapping := l_inputToGameKeyMapping
        GameKeyCompleteMotionGestureInpu_515ae38ca8_jcls():getInstance_0():add_1( Self )
        ::update_0()
   RETURN Self

    
METHOD getSourceId_0() CLASS GameKeyCompleteMotionGestureInputEvent
        RETURN Self:f_SOURCE_ID

    
METHOD update_0() CLASS GameKeyCompleteMotionGestureInputEvent
   LOCAL jvcN68483, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::setGameKey_1( Self:f_inputToGameKeyMapping:getInstance_1( ::getMotionGestureInput_0():getId_0() ) )
            ::setGameKeyEvent_1( Self:f_gameKeyEventFactory:getInstanceForInput_2( Self, ::getGameKey_0() ) )
        RECOVER USING jvcN68483
            IF ValType( jvcN68483 ) != "C"
                jvcN68483 := JR_Caught( jvcN68483 )
                IF JR_InstanceOf( jvcN68483, "Exception" )
                l_e := jvcN68483
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_UPDATE, l_e )
                ELSE
                    Break( jvcN68483 )
                ENDIF
            ENDIF
        END SEQUENCE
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



