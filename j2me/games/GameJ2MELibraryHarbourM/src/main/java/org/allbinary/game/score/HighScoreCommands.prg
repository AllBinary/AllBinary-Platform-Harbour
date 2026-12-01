// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS HighScoreCommands INHERIT JObject
   VAR f_DISPLAY
   VAR f_PERSONAL
   VAR f_WORLD
   METHOD initFields_HighScoreCommands()
   METHOD jinit_HighScoreCommands_0()
ENDCLASS

CREATE CLASS HighScoreCommands_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION HighScoreCommands_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoreCommands_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoreCommands_jstatics
    ::f_instance := HighScoreCommands():jinit_HighScoreCommands_0()
   RETURN Self

METHOD initFields_HighScoreCommands() CLASS HighScoreCommands
   HighScoreCommands_jcls()
    ::f_DISPLAY := Command():jinit_Command_4( e"Scores", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
    ::f_PERSONAL := Command():jinit_Command_4( e"Personal", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
    ::f_WORLD := Command():jinit_Command_4( e"World", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
   RETURN Self

METHOD jinit_HighScoreCommands_0() CLASS HighScoreCommands
   ::JObject:jinit_JObject_0()
   ::initFields_HighScoreCommands()
   RETURN Self

    
METHOD getInstance_0() CLASS HighScoreCommands_jstatics
        RETURN HighScoreCommands_jcls():f_instance



