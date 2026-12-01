// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS PlayerGameInput INHERIT GameInput
   VAR f_gameInputStrings
   VAR f_playerInputId INIT 0
   METHOD initFields_PlayerGameInput()
   METHOD jifaces()
   METHOD jinit_PlayerGameInput_3(l_gameKeyEventList, l_removalGameKeyEventList, l_playerInputId)
   METHOD onPressGameKeyEvent_1(l_gameKeyEvent)
   METHOD onDownGameKeyEvent_1(l_gameKeyEvent)
   METHOD onDownKeyEvent_1(l_gameKeyEvent)
   METHOD onDownKey_1(l_gameKeyEvent)
   METHOD onUpGameKeyEvent_1(l_gameKeyEvent)
   METHOD onUpKeyEvent_1(l_gameKeyEvent)
   METHOD onEvent_1(l_eventObject)
   METHOD getPlayerInputId_0()
ENDCLASS

CREATE CLASS PlayerGameInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PlayerGameInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlayerGameInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlayerGameInput_jstatics
   RETURN Self

METHOD initFields_PlayerGameInput() CLASS PlayerGameInput
   PlayerGameInput_jcls()
    ::f_gameInputStrings := GameInputStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS PlayerGameInput
   RETURN " GameKeyEventListenerInterface " + ::GameInput:jifaces()

    
METHOD jinit_PlayerGameInput_3(l_gameKeyEventList, l_removalGameKeyEventList, l_playerInputId) CLASS PlayerGameInput
        ::GameInput:jinit_GameInput_2( l_gameKeyEventList, l_removalGameKeyEventList )
        ::initFields_PlayerGameInput()
        Self:f_playerInputId := l_playerInputId
   RETURN Self

    
METHOD onPressGameKeyEvent_1(l_gameKeyEvent) CLASS PlayerGameInput
        ::add_1( l_gameKeyEvent )
        ::addForRemoval_1( l_gameKeyEvent )
    RETURN NIL

    
METHOD onDownGameKeyEvent_1(l_gameKeyEvent) CLASS PlayerGameInput
        ::add_1( l_gameKeyEvent )
    RETURN NIL

    
METHOD onDownKeyEvent_1(l_gameKeyEvent) CLASS PlayerGameInput
        ::add_1( l_gameKeyEvent )
        ::addForRemoval_1( l_gameKeyEvent )
    RETURN NIL

    
METHOD onDownKey_1(l_gameKeyEvent) CLASS PlayerGameInput
        PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_START_LABEL ):append_1( l_gameKeyEvent:toString_0() ):toString_0(), Self, Self:f_gameInputStrings:f_ON_DOWN_GAME_KEY )
    RETURN NIL

    
METHOD onUpGameKeyEvent_1(l_gameKeyEvent) CLASS PlayerGameInput
        ::addForRemoval_1( l_gameKeyEvent )
    RETURN NIL

    
METHOD onUpKeyEvent_1(l_gameKeyEvent) CLASS PlayerGameInput
    RETURN NIL

    
METHOD onEvent_1(l_eventObject) CLASS PlayerGameInput
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD getPlayerInputId_0() CLASS PlayerGameInput
        RETURN Self:f_playerInputId



