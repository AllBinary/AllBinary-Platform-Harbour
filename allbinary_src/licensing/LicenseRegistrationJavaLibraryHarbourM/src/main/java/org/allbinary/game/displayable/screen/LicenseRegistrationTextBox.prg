// Generated Code Do Not Modify
// package org.allbinary.game.displayable.screen
#include "hbclass.ch"

CREATE CLASS LicenseRegistrationTextBox INHERIT CustomTextBox
   VAR f_logUtil
   VAR f_pleaseWaitPaintable
   VAR f_paintable
   MESSAGE initFields_LicenseRegistrationTextBox METHOD jm1()
   METHOD jinit_LicenseRegistrationTextBox_3(l_cmdListener, l_backgrounBasicColor, l_foregroundBasicColor)
   METHOD initCommands_1(l_cmdListener)
   METHOD open_0()
   METHOD close_0()
   METHOD paint_1(l_graphics)
   METHOD submit_0()
ENDCLASS

CREATE CLASS LicenseRegistrationTextBox_jstatics
   VAR f_DISPLAY_COMMAND
   VAR f_SUBMIT_COMMAND
   METHOD jclinit()
ENDCLASS

FUNCTION LicenseRegistrationTextBox_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LicenseRegistrationTextBox_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LicenseRegistrationTextBox_jstatics
    ::f_DISPLAY_COMMAND := Command():jinit_Command_4( e"Register", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 3 )
    ::f_SUBMIT_COMMAND := Command():jinit_Command_4( e"Submit", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 3 )
   RETURN Self

METHOD jm1() CLASS LicenseRegistrationTextBox
   LicenseRegistrationTextBox_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_pleaseWaitPaintable := SimpleTextPaintable():jinit_SimpleTextPaintable_2( ::f_commonStrings:f_PLEASE_WAIT, BasicColorFactory_jcls():getInstance_0():f_WHITE )
    ::f_paintable := NullPaintable_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_LicenseRegistrationTextBox_3(l_cmdListener, l_backgrounBasicColor, l_foregroundBasicColor) CLASS LicenseRegistrationTextBox
        ::CustomTextBox:jinit_CustomTextBox_8( l_cmdListener, e"Enter Registration Code:", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, 60, TextField_jcls():f_ANY, Font_jcls():getDefaultFont_0(), l_backgrounBasicColor, l_foregroundBasicColor )
        ::initFields_LicenseRegistrationTextBox()
   RETURN Self

    
METHOD initCommands_1(l_cmdListener) CLASS LicenseRegistrationTextBox
        ::removeAllCommands_0()
        ::addCommand_1( GameCommandsFactory_jcls():getInstance_0():f_CLOSE_AND_SHOW_GAME_CANVAS )
        ::addCommand_1( GameCommandsFactory_jcls():getInstance_0():f_TOGGLE_KEYBOARD )
        ::addCommand_1( LicenseRegistrationTextBox_jcls():f_SUBMIT_COMMAND )
        ::setCommandListener_1( l_cmdListener )
    RETURN NIL

    
METHOD open_0() CLASS LicenseRegistrationTextBox
   LOCAL l_virtualKeyboardEventHandler, jvcN84886, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_virtualKeyboardEventHandler := VirtualKeyboardEventHandler_jcls():getInstance_0()
            l_virtualKeyboardEventHandler:fireEvent_1( l_virtualKeyboardEventHandler:f_SHOW_EVENT )
        RECOVER USING jvcN84886
            IF ValType( jvcN84886 ) != "C"
                jvcN84886 := JR_Caught( jvcN84886 )
                IF JR_InstanceOf( jvcN84886, "Exception" )
                l_e := jvcN84886
            Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, e"open", l_e )
                ELSE
                    Break( jvcN84886 )
                ENDIF
            ENDIF
        END SEQUENCE
        ::CustomTextBox:open_0()
        Self:f_paintable := NullPaintable_jcls():getInstance_0()
        ::repaint_0()
    RETURN NIL

    
METHOD close_0() CLASS LicenseRegistrationTextBox
   LOCAL l_virtualKeyboardEventHandler, jvcN85159, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_virtualKeyboardEventHandler := VirtualKeyboardEventHandler_jcls():getInstance_0()
            l_virtualKeyboardEventHandler:fireEvent_1( l_virtualKeyboardEventHandler:f_HIDE_EVENT )
        RECOVER USING jvcN85159
            IF ValType( jvcN85159 ) != "C"
                jvcN85159 := JR_Caught( jvcN85159 )
                IF JR_InstanceOf( jvcN85159, "Exception" )
                l_e := jvcN85159
            Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, e"open", l_e )
                ELSE
                    Break( jvcN85159 )
                ENDIF
            ENDIF
        END SEQUENCE
        Self:f_paintable := Self:f_pleaseWaitPaintable
        ::repaint_0()
        ::CustomTextBox:close_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS LicenseRegistrationTextBox
        ::CustomTextBox:paint_1( l_graphics )
        Self:f_paintable:paint_1( l_graphics )
    RETURN NIL

    
METHOD submit_0() CLASS LicenseRegistrationTextBox
   LOCAL l_commandListener
        l_commandListener := ::getCustomCommandListener_0()
        l_commandListener:commandAction_2( LicenseRegistrationTextBox_jcls():f_SUBMIT_COMMAND, Self )
    RETURN NIL



