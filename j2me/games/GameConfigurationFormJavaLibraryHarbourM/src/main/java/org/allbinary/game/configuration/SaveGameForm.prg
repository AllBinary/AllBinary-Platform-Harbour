// Generated Code Do Not Modify
// package org.allbinary.game.configuration
#include "hbclass.ch"

CREATE CLASS SaveGameForm INHERIT CommandForm
   VAR f_meUtil
   METHOD initFields_SaveGameForm()
   METHOD jinit_SaveGameForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor)
   METHOD initCommands_1(l_cmdListener)
ENDCLASS

CREATE CLASS SaveGameForm_jstatics
   VAR f_FORM
   METHOD jclinit()
   METHOD createForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor)
   METHOD getInstance_0()
ENDCLASS

FUNCTION SaveGameForm_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SaveGameForm_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SaveGameForm_jstatics
    ::f_FORM := CommandForm_jcls():getNullCommandForm_0()
   RETURN Self

METHOD initFields_SaveGameForm() CLASS SaveGameForm
   SaveGameForm_jcls()
    ::f_meUtil := MIDPUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD createForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor) CLASS SaveGameForm_jstatics
        SaveGameForm_jcls():f_FORM := SaveGameForm():jinit_SaveGameForm_4( l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor )
        RETURN SaveGameForm_jcls():f_FORM

    
METHOD getInstance_0() CLASS SaveGameForm_jstatics
        RETURN SaveGameForm_jcls():f_FORM

    
METHOD jinit_SaveGameForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor) CLASS SaveGameForm
   LOCAL l_timeString
        ::CommandForm:jinit_CommandForm_4( l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor )
        ::initFields_SaveGameForm()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        l_timeString := Long_jcls():toString_1( ABSystemWrapper_jcls():getInstance_0():currentTimeMillis_0() )
        Self:f_meUtil:appendItem_2( Self, TextField():jinit_TextField_4( e"Name: ", l_timeString, 30, TextField_jcls():f_ANY ) )
        ::initCommands_1( l_commandListener )
   RETURN Self

    
METHOD initCommands_1(l_cmdListener) CLASS SaveGameForm
   LOCAL l_gameCommandsFactory
        l_gameCommandsFactory := GameCommandsFactory_jcls():getInstance_0()
        ::removeAllCommands_0()
        ::addCommand_1( l_gameCommandsFactory:f_SAVE )
        ::addCommand_1( l_gameCommandsFactory:f_CLOSE_AND_SHOW_GAME_CANVAS )
        ::setCommandListener_1( l_cmdListener )
    RETURN NIL



