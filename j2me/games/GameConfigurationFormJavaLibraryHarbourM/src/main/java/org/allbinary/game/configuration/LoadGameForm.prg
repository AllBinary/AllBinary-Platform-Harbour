// Generated Code Do Not Modify
// package org.allbinary.game.configuration
#include "hbclass.ch"

CREATE CLASS LoadGameForm INHERIT CommandForm
   VAR f_meUtil
   VAR f_areChoices INIT .F.
   METHOD initFields_LoadGameForm()
   METHOD jinit_LoadGameForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor)
   METHOD initCommands_1(l_cmdListener)
   METHOD update_0()
   METHOD add_3(l_list, l_name, l_option)
   METHOD getChoiceGroup_3(l_list, l_name, l_option)
   METHOD getSelectedId_0()
   METHOD getSelectedText_0()
ENDCLASS

CREATE CLASS LoadGameForm_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LoadGameForm_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LoadGameForm_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LoadGameForm_jstatics
   RETURN Self

METHOD initFields_LoadGameForm() CLASS LoadGameForm
   LoadGameForm_jcls()
    ::f_meUtil := MIDPUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_LoadGameForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor) CLASS LoadGameForm
        ::CommandForm:jinit_CommandForm_4( l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor )
        ::initFields_LoadGameForm()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ::update_0()
        ::initCommands_1( l_commandListener )
   RETURN Self

    
METHOD initCommands_1(l_cmdListener) CLASS LoadGameForm
   LOCAL l_gameCommandsFactory
        l_gameCommandsFactory := GameCommandsFactory_jcls():getInstance_0()
        ::removeAllCommands_0()
        ::addCommand_1( l_gameCommandsFactory:f_LOAD_FILE )
        ::addCommand_1( l_gameCommandsFactory:f_DELETE_FILE )
        ::addCommand_1( l_gameCommandsFactory:f_CLOSE_AND_SHOW_GAME_CANVAS )
        ::setCommandListener_1( l_cmdListener )
    RETURN NIL

    
METHOD update_0() CLASS LoadGameForm
   LOCAL l_list
        l_list := GamePersistanceSingleton_jcls():getInstance_0():getIds_0()
        ::deleteAll_0()
        IF ( l_list:size_0() > 0 )
            ::add_3( l_list, e"Select A Saved Game", Choice_jcls():f_EXCLUSIVE )
            Self:f_areChoices := .T.
        ELSE
            Self:f_meUtil:appendItem_2( Self, StringItem():jinit_StringItem_3( e"No Saved Games", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, LcduiItem_jcls():f_PLAIN ) )
            Self:f_areChoices := .F.
        ENDIF
        ::CommandForm:update_0()
    RETURN NIL

    
METHOD add_3(l_list, l_name, l_option) CLASS LoadGameForm
   LOCAL l_choiceGroup
        l_choiceGroup := ::getChoiceGroup_3( l_list, l_name, l_option )
        IF ( l_list:size_0() > 0 )
            l_choiceGroup:setSelectedIndex_2( 0, .T. )
        ENDIF
        Self:f_meUtil:appendItem_2( Self, l_choiceGroup )
    RETURN NIL

    
METHOD getChoiceGroup_3(l_list, l_name, l_option) CLASS LoadGameForm
   LOCAL l_METHOD_NAME, l_ADDING_CHOICE, l_choiceGroup, l_size, l_index, jvforN80755, l_anyType
        l_METHOD_NAME := e"getChoiceGroup"
        l_ADDING_CHOICE := e"Adding Choice: "
        l_choiceGroup := ChoiceGroup():jinit_ChoiceGroup_4( l_name, l_option, StringUtil_jcls():getInstance_0():getArrayInstance_0(), NullImage_jcls():f_NULL_IMAGE_ARRAY )
        l_size := l_list:size_0()
        l_index := 0
        jvforN80755 := .T.
        DO WHILE IIF( jvforN80755, ( jvforN80755 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_anyType := l_list:f_objectArray[ l_index + 1 ]
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_ADDING_CHOICE ):append_1( l_anyType:toString_0() ):toString_0(), Self, l_METHOD_NAME )
            l_choiceGroup:append_2( l_anyType:toString_0(), NullImage_jcls():f_NULL_IMAGE )
        ENDDO
        RETURN l_choiceGroup

    
METHOD getSelectedId_0() CLASS LoadGameForm
   LOCAL l_choiceGroup
        IF Self:f_areChoices
            l_choiceGroup := ::get_1( 0 )
            RETURN l_choiceGroup:getSelectedIndex_0()
        ELSE
            RETURN JR_I32( - ( 1 ) )
        ENDIF
    RETURN NIL

    
METHOD getSelectedText_0() CLASS LoadGameForm
   LOCAL l_choiceGroup, l_value
        IF Self:f_areChoices
            l_choiceGroup := ::get_1( 0 )
            l_value := Integer_jcls():valueOf_1( l_choiceGroup:getString_1( l_choiceGroup:getSelectedIndex_0() ) ):intValue_0()
            RETURN l_value
        ELSE
            RETURN JR_I32( - ( 1 ) )
        ENDIF
    RETURN NIL



