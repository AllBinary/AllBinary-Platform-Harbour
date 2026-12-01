// Generated Code Do Not Modify
// package org.allbinary.game.configuration
#include "hbclass.ch"

CREATE CLASS InGameOptionsForm INHERIT CommandForm
   METHOD initFields_InGameOptionsForm()
   METHOD jinit_InGameOptionsForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor)
   METHOD initCommands_1(l_cmdListener)
ENDCLASS

CREATE CLASS InGameOptionsForm_jstatics
   VAR f_DISPLAY
   VAR f_SAVE
   VAR f_DEFAULT
   METHOD jclinit()
ENDCLASS

FUNCTION InGameOptionsForm_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InGameOptionsForm_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InGameOptionsForm_jstatics
    ::f_DISPLAY := Command():jinit_Command_4( e"Options In Game", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
    ::f_SAVE := Command():jinit_Command_4( e"Save", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
    ::f_DEFAULT := Command():jinit_Command_4( e"Default", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
   RETURN Self

METHOD initFields_InGameOptionsForm() CLASS InGameOptionsForm
   InGameOptionsForm_jcls()
   RETURN Self

    
METHOD jinit_InGameOptionsForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor) CLASS InGameOptionsForm
   LOCAL l_gameFeatureFormUtil
        ::CommandForm:jinit_CommandForm_4( l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor )
        ::initFields_InGameOptionsForm()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        l_gameFeatureFormUtil := GameFeatureFormUtil_jcls():getInstance_0()
        l_gameFeatureFormUtil:addChoiceGroup_3( Self, InGameFeatureChoiceGroups_jcls():getExclusiveInstance_0():get_0(), Choice_jcls():f_EXCLUSIVE )
        l_gameFeatureFormUtil:addChoiceGroup_3( Self, InGameFeatureChoiceGroups_jcls():getMultipleInstance_0():get_0(), Choice_jcls():f_MULTIPLE )
        ::initCommands_1( l_commandListener )
   RETURN Self

    
METHOD initCommands_1(l_cmdListener) CLASS InGameOptionsForm
        ::removeAllCommands_0()
        ::addCommand_1( GameCommandsFactory_jcls():getInstance_0():f_CLOSE_AND_SHOW_GAME_CANVAS )
        ::addCommand_1( InGameOptionsForm_jcls():f_DEFAULT )
        ::setCommandListener_1( l_cmdListener )
    RETURN NIL



