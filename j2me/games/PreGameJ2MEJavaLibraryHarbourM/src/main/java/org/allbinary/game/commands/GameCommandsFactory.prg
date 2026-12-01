// Generated Code Do Not Modify
// package org.allbinary.game.commands
#include "hbclass.ch"

CREATE CLASS GameCommandsFactory INHERIT JObject
   VAR f_TOGGLE_FULLSCREEN
   VAR f_TOGGLE_KEYBOARD
   VAR f_SET_MENU_DISPLAYABLE
   VAR f_APPLICATION_UPDATE
   VAR f_DISPLAY_ABOUT
   VAR f_OPEN_WEB_URL
   VAR f_CLOSE_OPTIONS
   VAR f_DISPLAY_OPTIONS
   VAR f_START_TRACE
   VAR f_STOP_TRACE
   VAR f_DEFAULT_OPTIONS
   VAR f_SHOW_GAME_CANVAS
   VAR f_CLOSE_AND_SHOW_GAME_CANVAS
   VAR f_QUIT_COMMAND
   VAR f_RESTART_COMMAND
   VAR f_DISPLAY_SAVE_FORM
   VAR f_SAVE
   VAR f_DISPLAY_LOAD_FORM
   VAR f_LOAD_FILE
   VAR f_DELETE_FILE
   VAR f_EXIT_COMMAND
   VAR f_EXIT_WITHOUT_PROGRESS_COMMAND
   VAR f_START_COMMAND
   VAR f_CONTINUE_COMMAND
   VAR f_SELECT_COMMAND
   VAR f_FEATURE_UPDATE
   VAR f_BUY_COMMAND
   METHOD initFields_GameCommandsFactory()
   METHOD jinit_GameCommandsFactory_0()
ENDCLASS

CREATE CLASS GameCommandsFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameCommandsFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameCommandsFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameCommandsFactory_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_GameCommandsFactory() CLASS GameCommandsFactory
   GameCommandsFactory_jcls()
    ::f_TOGGLE_FULLSCREEN := Command():jinit_Command_4( e"Toggle FullScreen", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
    ::f_TOGGLE_KEYBOARD := Command():jinit_Command_4( e"Keyboard", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
    ::f_SET_MENU_DISPLAYABLE := Command():jinit_Command_4( e"Set Menu Displayable", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
    ::f_APPLICATION_UPDATE := Command():jinit_Command_4( CommonStrings_jcls():getInstance_0():f_UPDATE, StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
    ::f_DISPLAY_ABOUT := Command():jinit_Command_4( CanvasStrings_jcls():getInstance_0():f_ABOUT, StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 2 )
    ::f_OPEN_WEB_URL := Command():jinit_Command_4( e"Open Web URL", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 2 )
    ::f_CLOSE_OPTIONS := Command():jinit_Command_4( e"Back", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
    ::f_DISPLAY_OPTIONS := Command():jinit_Command_4( CanvasStrings_jcls():getInstance_0():f_OPTIONS, StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 2 )
    ::f_START_TRACE := Command():jinit_Command_4( e"Start Trace", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
    ::f_STOP_TRACE := Command():jinit_Command_4( e"Stop Trace", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
    ::f_DEFAULT_OPTIONS := Command():jinit_Command_4( e"Default", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
    ::f_SHOW_GAME_CANVAS := Command():jinit_Command_4( e"Back to Game", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
    ::f_CLOSE_AND_SHOW_GAME_CANVAS := Command():jinit_Command_4( e"Back", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
    ::f_QUIT_COMMAND := Command():jinit_Command_4( e"Quit", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_STOP, 1 )
    ::f_RESTART_COMMAND := Command():jinit_Command_4( e"Restart", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 0 )
    ::f_DISPLAY_SAVE_FORM := Command():jinit_Command_4( e"Save To", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 3 )
    ::f_SAVE := Command():jinit_Command_4( e"Save", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 3 )
    ::f_DISPLAY_LOAD_FORM := Command():jinit_Command_4( e"Load", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 3 )
    ::f_LOAD_FILE := Command():jinit_Command_4( e"Load File", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 3 )
    ::f_DELETE_FILE := Command():jinit_Command_4( e"Delete File", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
    ::f_EXIT_COMMAND := Command():jinit_Command_4( e"Exit", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_EXIT, 2 )
    ::f_EXIT_WITHOUT_PROGRESS_COMMAND := Command():jinit_Command_4( e"Exit Without Progress", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_EXIT, 2 )
    ::f_START_COMMAND := Command():jinit_Command_4( CommonStrings_jcls():getInstance_0():f_START, StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
    ::f_CONTINUE_COMMAND := Command():jinit_Command_4( e"Continue", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
    ::f_SELECT_COMMAND := Command():jinit_Command_4( e"Select", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
    ::f_FEATURE_UPDATE := Command():jinit_Command_4( e"Feature Update", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
    ::f_BUY_COMMAND := Command():jinit_Command_4( e"BUY", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
   RETURN Self

    
METHOD getInstance_0() CLASS GameCommandsFactory_jstatics
        IF ( JR_Eq( GameCommandsFactory_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            GameCommandsFactory_jcls():f_instance := GameCommandsFactory():jinit_GameCommandsFactory_0()
        ENDIF
        RETURN GameCommandsFactory_jcls():f_instance

    
METHOD jinit_GameCommandsFactory_0() CLASS GameCommandsFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GameCommandsFactory()
   RETURN Self



