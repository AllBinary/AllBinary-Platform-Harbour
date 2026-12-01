// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS GameInputStrings INHERIT JObject
   VAR f_PROCESS_INPUT
   VAR f_KEY_PRESSED
   VAR f_KEY_RELEASED
   VAR f_KEY_REPEATED
   VAR f_ON_PRESS_GAME_KEY
   VAR f_ON_DOWN_GAME_KEY
   VAR f_ON_UP_GAME_KEY
   VAR f_NO_KEY
   VAR f_ADD_KEY_EVENT
   VAR f_REMOVE_KEY_EVENT
   VAR f_STRAFE_LEFT
   VAR f_STRAFE_RIGHT
   VAR f_PROCESS_MOTION_INPUT
   VAR f_UDPATE_CURRENT_TOUCH_INPUT_FACTORY
   VAR f_ENABLE_PLAYER_GAME_INPUTS
   VAR f_ENABLE_PLAYER_GAME_INPUT
   METHOD initFields_GameInputStrings()
   METHOD jinit_GameInputStrings_0()
ENDCLASS

CREATE CLASS GameInputStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameInputStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInputStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInputStrings_jstatics
    ::f_instance := GameInputStrings():jinit_GameInputStrings_0()
   RETURN Self

METHOD initFields_GameInputStrings() CLASS GameInputStrings
   GameInputStrings_jcls()
    ::f_PROCESS_INPUT := e"processInput"
    ::f_KEY_PRESSED := e"keyPressed"
    ::f_KEY_RELEASED := e"keyReleased"
    ::f_KEY_REPEATED := e"keyRepeated"
    ::f_ON_PRESS_GAME_KEY := e"onPressGameKeyEvent"
    ::f_ON_DOWN_GAME_KEY := e"onDownGameKeyEvent"
    ::f_ON_UP_GAME_KEY := e"onUpGameKeyEvent"
    ::f_NO_KEY := e"Key Code Not Mapped For Game: "
    ::f_ADD_KEY_EVENT := e"addGameKeyEvent"
    ::f_REMOVE_KEY_EVENT := e"removeGameKeyEvent"
    ::f_STRAFE_LEFT := e"strafeLeft"
    ::f_STRAFE_RIGHT := e"strafeRight"
    ::f_PROCESS_MOTION_INPUT := e"processMotionInput"
    ::f_UDPATE_CURRENT_TOUCH_INPUT_FACTORY := e"updateCurrentTouchInputFactory"
    ::f_ENABLE_PLAYER_GAME_INPUTS := e"Enabling PlayerGameInputs: "
    ::f_ENABLE_PLAYER_GAME_INPUT := e"Enabling PlayerGameInput: "
   RETURN Self

METHOD jinit_GameInputStrings_0() CLASS GameInputStrings
   ::JObject:jinit_JObject_0()
   ::initFields_GameInputStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS GameInputStrings_jstatics
        RETURN GameInputStrings_jcls():f_instance



