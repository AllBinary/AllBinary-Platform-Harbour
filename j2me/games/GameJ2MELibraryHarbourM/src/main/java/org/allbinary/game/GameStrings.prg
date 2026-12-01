// Generated Code Do Not Modify
// package org.allbinary.game
#include "hbclass.ch"

CREATE CLASS GameStrings INHERIT JObject
   VAR f_PROCESS_TICK
   VAR f_ON_GAME_INITIALIZED
   VAR f_UPDATESURFACE
   VAR f_ON_SET_DISPLAYABLE
   VAR f_UNPAUSE
   VAR f_TOGGLE_MENU
   VAR f_SET_GAME_OVER
   VAR f_GAME_STATE
   VAR f_SET_GAME_STATE
   VAR f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE
   METHOD initFields_GameStrings()
   METHOD jinit_GameStrings_0()
ENDCLASS

CREATE CLASS GameStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameStrings_jstatics
    ::f_instance := GameStrings():jinit_GameStrings_0()
   RETURN Self

METHOD initFields_GameStrings() CLASS GameStrings
   GameStrings_jcls()
    ::f_PROCESS_TICK := e"processTick"
    ::f_ON_GAME_INITIALIZED := e"onGameInitialized"
    ::f_UPDATESURFACE := e"updateSurface"
    ::f_ON_SET_DISPLAYABLE := e"onSetDisplayable"
    ::f_UNPAUSE := e"unPause"
    ::f_TOGGLE_MENU := e"toggleMenu"
    ::f_SET_GAME_OVER := e"setGameOver"
    ::f_GAME_STATE := e"Game State: "
    ::f_SET_GAME_STATE := e"setGameState"
    ::f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE := e"stopGameCanvasRunnableInterface"
   RETURN Self

METHOD jinit_GameStrings_0() CLASS GameStrings
   ::JObject:jinit_JObject_0()
   ::initFields_GameStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS GameStrings_jstatics
        RETURN GameStrings_jcls():f_instance



