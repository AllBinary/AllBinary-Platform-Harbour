// Generated Code Do Not Modify
// package org.allbinary.game.configuration
#include "hbclass.ch"

CREATE CLASS GameDifficultyOptions INHERIT CommandForm
   VAR f_meUtil
   VAR f_list
   METHOD initFields_GameDifficultyOptions()
   METHOD jinit_GameDifficultyOptions_5(l_commandListener, l_title, l_list, l_backgrounBasicColor, l_foregroundBasicColor)
   METHOD open_0()
   METHOD close_0()
   METHOD save_0()
   METHOD initCommands_1(l_cmdListener)
   METHOD update_0()
   METHOD add_3(l_list, l_name, l_option)
   METHOD getChoiceGroup_3(l_list, l_name, l_option)
   METHOD setSelectedId_1(l_id)
   METHOD getSelectedId_0()
   METHOD getSelectedText_0()
ENDCLASS

CREATE CLASS GameDifficultyOptions_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameDifficultyOptions_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameDifficultyOptions_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameDifficultyOptions_jstatics
   RETURN Self

METHOD initFields_GameDifficultyOptions() CLASS GameDifficultyOptions
   GameDifficultyOptions_jcls()
    ::f_meUtil := MIDPUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_GameDifficultyOptions_5(l_commandListener, l_title, l_list, l_backgrounBasicColor, l_foregroundBasicColor) CLASS GameDifficultyOptions
   LOCAL l_gameDifficultyFactory
        ::CommandForm:jinit_CommandForm_4( l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor )
        ::initFields_GameDifficultyOptions()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        Self:f_list := l_list
        ::update_0()
        ::initCommands_1( l_commandListener )
        l_gameDifficultyFactory := GameDifficultyFactory_jcls():getInstance_0()
        ::setSelectedId_1( l_gameDifficultyFactory:getLevel_0() )
   RETURN Self

    
METHOD open_0() CLASS GameDifficultyOptions
        ::CommandForm:open_0()
    RETURN NIL

    
METHOD close_0() CLASS GameDifficultyOptions
        ::CommandForm:close_0()
        ::save_0()
    RETURN NIL

    
METHOD save_0() CLASS GameDifficultyOptions
   LOCAL l_gameDifficultyFactory
        l_gameDifficultyFactory := GameDifficultyFactory_jcls():getInstance_0()
        l_gameDifficultyFactory:setLevel_1( ::getSelectedId_0() )
    RETURN NIL

    
METHOD initCommands_1(l_cmdListener) CLASS GameDifficultyOptions
   LOCAL l_gameCommandsFactory
        l_gameCommandsFactory := GameCommandsFactory_jcls():getInstance_0()
        ::removeAllCommands_0()
        ::addCommand_1( l_gameCommandsFactory:f_CLOSE_AND_SHOW_GAME_CANVAS )
        ::setCommandListener_1( l_cmdListener )
    RETURN NIL

    
METHOD update_0() CLASS GameDifficultyOptions
        ::deleteAll_0()
        ::add_3( Self:f_list, e"Difficulty", Choice_jcls():f_EXCLUSIVE )
        ::CommandForm:update_0()
    RETURN NIL

    
METHOD add_3(l_list, l_name, l_option) CLASS GameDifficultyOptions
   LOCAL l_choiceGroup
        l_choiceGroup := ::getChoiceGroup_3( l_list, l_name, l_option )
        IF ( l_list:size_0() > 0 )
            l_choiceGroup:setSelectedIndex_2( 0, .T. )
        ENDIF
        Self:f_meUtil:appendItem_2( Self, l_choiceGroup )
    RETURN NIL

    
METHOD getChoiceGroup_3(l_list, l_name, l_option) CLASS GameDifficultyOptions
   LOCAL l_METHOD_NAME, l_choiceGroup, l_size, l_anyType, l_index, jvforN80080
        l_METHOD_NAME := e"addChoiceGroup"
        l_NAME := e"Adding Choice: "
        l_choiceGroup := ChoiceGroup():jinit_ChoiceGroup_4( l_name, l_option, StringUtil_jcls():getInstance_0():getArrayInstance_0(), NullImage_jcls():f_NULL_IMAGE_ARRAY )
        l_size := l_list:size_0()
        l_anyType := NIL
        l_index := 0
        jvforN80080 := .T.
        DO WHILE IIF( jvforN80080, ( jvforN80080 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_anyType := l_list:f_objectArray[ l_index + 1 ]
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_NAME ):append_1( l_anyType:toString_0() ):toString_0(), Self, l_METHOD_NAME )
            l_choiceGroup:append_2( l_anyType:toString_0(), NullImage_jcls():f_NULL_IMAGE )
        ENDDO
        RETURN l_choiceGroup

    
METHOD setSelectedId_1(l_id) CLASS GameDifficultyOptions
   LOCAL l_choiceGroup
        l_choiceGroup := ::get_1( 0 )
        l_choiceGroup:setSelectedIndex_2( l_id, .T. )
    RETURN NIL

    
METHOD getSelectedId_0() CLASS GameDifficultyOptions
   LOCAL l_choiceGroup
        l_choiceGroup := ::get_1( 0 )
        RETURN l_choiceGroup:getSelectedIndex_0()

    
METHOD getSelectedText_0() CLASS GameDifficultyOptions
   LOCAL l_choiceGroup, l_value
        l_choiceGroup := ::get_1( 0 )
        l_value := Integer_jcls():valueOf_1( l_choiceGroup:getString_1( l_choiceGroup:getSelectedIndex_0() ) ):intValue_0()
        RETURN l_value



