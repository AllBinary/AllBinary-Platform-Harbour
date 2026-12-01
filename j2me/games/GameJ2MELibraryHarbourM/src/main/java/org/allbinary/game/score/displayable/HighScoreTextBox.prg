// Generated Code Do Not Modify
// package org.allbinary.game.score.displayable
#include "hbclass.ch"

CREATE CLASS HighScoreTextBox INHERIT CustomTextBox
   VAR f_virtualKeyboardEventHandler
   VAR f_highScoreUtil
   VAR f_pleaseWait
   VAR f_paintable
   VAR f_submitted INIT .F.
   METHOD initFields_HighScoreTextBox()
   METHOD jinit_HighScoreTextBox_9(l_highScoresFactoryInterface, l_highScoresHelper, l_abeClientInformation, l_gameInfo, l_cmdListener, l_name, l_highScore, l_backgrounBasicColor, l_foregroundBasicColor)
   METHOD initCommands_1(l_cmdListener)
   METHOD open_0()
   METHOD close_0()
   METHOD update_0()
   METHOD paint_1(l_graphics)
   METHOD saveHighScore_0()
   METHOD submit_0()
ENDCLASS

CREATE CLASS HighScoreTextBox_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HighScoreTextBox_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoreTextBox_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoreTextBox_jstatics
   RETURN Self

METHOD initFields_HighScoreTextBox() CLASS HighScoreTextBox
   HighScoreTextBox_jcls()
    ::f_virtualKeyboardEventHandler := VirtualKeyboardEventHandler_jcls():getInstance_0()
    ::f_pleaseWait := SimpleTextPaintable():jinit_SimpleTextPaintable_2( Self:f_commonStrings:f_PLEASE_WAIT, BasicColorFactory_jcls():getInstance_0():f_WHITE )
    ::f_paintable := NullPaintable_jcls():getInstance_0()
    ::f_submitted := .F.
   RETURN Self

    
METHOD jinit_HighScoreTextBox_9(l_highScoresFactoryInterface, l_highScoresHelper, l_abeClientInformation, l_gameInfo, l_cmdListener, l_name, l_highScore, l_backgrounBasicColor, l_foregroundBasicColor) CLASS HighScoreTextBox
   LOCAL l_operatingSystemInterface, l_username
        ::CustomTextBox:jinit_CustomTextBox_8( l_cmdListener, e"New High Score Enter Name:", l_name, 12, TextField_jcls():f_ANY, Font_jcls():getDefaultFont_0(), l_backgrounBasicColor, l_foregroundBasicColor )
        ::initFields_HighScoreTextBox()
        Self:f_highScoreUtil := HighScoreUtil():jinit_HighScoreUtil_7( l_highScoresFactoryInterface, l_highScoresHelper, l_abeClientInformation, l_gameInfo, l_cmdListener, l_name, l_highScore )
        l_operatingSystemInterface := OperatingSystemFactory_jcls():getInstance_0():getOperatingSystemInstance_0()
        IF l_operatingSystemInterface:isOverScan_0()
            l_username := InApplicationPurchaseFactory_jcls():getInstance_0():getUserName_0()
            ::getTextFieldItem_0():setString_1( l_username )
        ENDIF
   RETURN Self

    
METHOD initCommands_1(l_cmdListener) CLASS HighScoreTextBox
        ::removeAllCommands_0()
        PostGameCommandFactory_jcls():getInstance_0():addCommands_1( Self )
        ::addCommand_1( HighScoreUtil_jcls():f_SUBMIT_TEXTBOX_COMMAND )
        ::setCommandListener_1( l_cmdListener )
    RETURN NIL

    
METHOD open_0() CLASS HighScoreTextBox
        Self:f_virtualKeyboardEventHandler:open_0()
        Self:f_paintable := NullPaintable_jcls():getInstance_0()
        ::CustomTextBox:open_0()
    RETURN NIL

    
METHOD close_0() CLASS HighScoreTextBox
        Self:f_virtualKeyboardEventHandler:close_0()
        Self:f_paintable := Self:f_pleaseWait
        Self:f_repaintBehavior:onChangeRepaint_1( Self )
        ::CustomTextBox:close_0()
        ::removeCommand_1( HighScoreUtil_jcls():f_SUBMIT_TEXTBOX_COMMAND )
        ::update_0()
        IF Self:f_submitted
            Self:f_highScoreUtil:saveHighScore_0()
        ELSE
        ENDIF
        Self:f_paintable := NullPaintable_jcls():getInstance_0()
        Self:f_repaintBehavior:onChangeRepaint_1( Self )
    RETURN NIL

    
METHOD update_0() CLASS HighScoreTextBox
   LOCAL l_name
        l_name := ::getTextFieldItem_0():getString_0()
        Self:f_highScoreUtil:update_1( l_name )
        ::CustomTextBox:update_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS HighScoreTextBox
        ::CustomTextBox:paint_1( l_graphics )
        Self:f_paintable:paint_1( l_graphics )
    RETURN NIL

    
METHOD saveHighScore_0() CLASS HighScoreTextBox
        Self:f_highScoreUtil:saveHighScore_0()
    RETURN NIL

    
METHOD submit_0() CLASS HighScoreTextBox
        Self:f_highScoreUtil:submit_1( Self )
    RETURN NIL



