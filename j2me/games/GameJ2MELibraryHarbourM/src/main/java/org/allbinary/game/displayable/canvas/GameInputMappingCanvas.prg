// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS GameInputMappingCanvas INHERIT GameCommandCanvas
   VAR f_paintable
   VAR f_helpPaintable
   VAR f_colorFillPaintable
   VAR f_inputMapping
   VAR f_NONE
   VAR f_abeClientInformation
   VAR f_selectedGameKey
   VAR f_selectedInput
   VAR f_inputFactory
   METHOD initFields_GameInputMappingCanvas()
   METHOD jifaces()
   METHOD jinit_GameInputMappingCanvas_4(l_abeClientInformation, l_commandListener, l_allBinaryGameLayerManager, l_helpPaintable)
   METHOD close_0()
   METHOD initCommands_1(l_cmdListener)
   METHOD keyPressed_1(l_keyCode)
   METHOD keyReleased_1(l_keyCode)
   METHOD keyRepeated_1(l_keyCode)
   METHOD keyPressedByDevice_2(l_keyCode, l_deviceId)
   METHOD addGameKey_2(l_keyCode, l_repeated)
   METHOD processInputMapping_2(l_gameKey, l_input)
   METHOD setSelectedAction_1(l_gameKey)
   METHOD gameActionCrud_2(l_gameKey, l_input)
   METHOD addNewMapping_2(l_gameKey, l_input)
   METHOD deleteCurrentMapping_0()
   METHOD setDefault_0()
   METHOD update_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS GameInputMappingCanvas_jstatics
   VAR f_NAME INIT e"GameInputMappingCanvas"
   VAR f_DISPLAY
   VAR f_DEFAULT
   METHOD jclinit()
ENDCLASS

FUNCTION GameInputMappingCanvas_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInputMappingCanvas_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInputMappingCanvas_jstatics
    ::f_DISPLAY := Command():jinit_Command_4( e"Controls", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 2 )
    ::f_DEFAULT := Command():jinit_Command_4( e"Default", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 2 )
   RETURN Self

METHOD initFields_GameInputMappingCanvas() CLASS GameInputMappingCanvas
   GameInputMappingCanvas_jcls()
    ::f_NONE := GameKeyFactory_jcls():getInstance_0():f_NONE
    ::f_selectedGameKey := Self:f_NONE
    ::f_selectedInput := Self:f_NONE
    ::f_inputFactory := InputFactory_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS GameInputMappingCanvas
   RETURN " InputMappingInterface " + ::GameCommandCanvas:jifaces()

    
METHOD jinit_GameInputMappingCanvas_4(l_abeClientInformation, l_commandListener, l_allBinaryGameLayerManager, l_helpPaintable) CLASS GameInputMappingCanvas
        ::GameCommandCanvas:jinit_GameCommandCanvas_4( l_commandListener, GameInputMappingCanvas_jcls():f_NAME, l_allBinaryGameLayerManager:getBackgroundBasicColor_0(), l_allBinaryGameLayerManager:getForegroundBasicColor_0() )
        ::initFields_GameInputMappingCanvas()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        IF ( l_helpPaintable == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Help Paintable Exception" ) ) )
        ENDIF
        Self:f_abeClientInformation := l_abeClientInformation
        Self:f_helpPaintable := l_helpPaintable
        Self:f_inputMapping := PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0()
        Self:f_paintable := ProcessPaintable():jinit_ProcessPaintable_0()
        Self:f_colorFillPaintable := ColorFillPaintableFactory_jcls():getInstance_0():getInstance_2( l_allBinaryGameLayerManager:getBackgroundBasicColor_0(), .F. )
   RETURN Self

    
METHOD close_0() CLASS GameInputMappingCanvas
        ::GameCommandCanvas:close_0()
        Self:f_paintable:process_0()
        Self:f_selectedGameKey := Self:f_NONE
        Self:f_selectedInput := Self:f_NONE
        ::update_0()
    RETURN NIL

    
METHOD initCommands_1(l_cmdListener) CLASS GameInputMappingCanvas
        ::removeAllCommands_0()
        ::addCommand_1( GameCommandsFactory_jcls():getInstance_0():f_CLOSE_AND_SHOW_GAME_CANVAS )
        ::addCommand_1( GameInputMappingCanvas_jcls():f_DEFAULT )
        ::addCommand_1( GameInputMappingInstructionsCanvas_jcls():f_DISPLAY )
        ::setCommandListener_1( l_cmdListener )
    RETURN NIL

    
METHOD keyPressed_1(l_keyCode) CLASS GameInputMappingCanvas
        ::keyPressedByDevice_2( l_keyCode, 0 )
    RETURN NIL

    
METHOD keyReleased_1(l_keyCode) CLASS GameInputMappingCanvas
        ::keyReleasedByDevice_2( l_keyCode, 0 )
    RETURN NIL

    
METHOD keyRepeated_1(l_keyCode) CLASS GameInputMappingCanvas
        ::keyRepeatedByDevice_2( l_keyCode, 0 )
    RETURN NIL

    
METHOD keyPressedByDevice_2(l_keyCode, l_deviceId) CLASS GameInputMappingCanvas
        ::addGameKey_2( l_keyCode, .F. )
        ::GameCommandCanvas:keyPressedByDevice_2( l_keyCode, 0 )
    RETURN NIL

    
METHOD addGameKey_2(l_keyCode, l_repeated) CLASS GameInputMappingCanvas
   LOCAL l_gameKey, l_input, jvcN85301, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Raw Device Key Code: " ):append_1( Integer_jcls():toHexString_1( l_keyCode ) ):toString_0(), Self, Self:f_gameInputStrings:f_ADD_KEY_EVENT )
            l_gameKey := Self:f_inputToGameKeyMapping:getInstanceForCanvas_2( Self, l_keyCode )
            l_input := Self:f_inputFactory:getInstanceById_1( l_keyCode )
            ::processInputMapping_2( l_gameKey, l_input )
        RECOVER USING jvcN85301
            IF ValType( jvcN85301 ) != "C"
                jvcN85301 := JR_Caught( jvcN85301 )
                IF JR_InstanceOf( jvcN85301, "Exception" )
                l_e := jvcN85301
            Self:f_logUtil:put_4( e"Key Event Error", Self, Self:f_gameInputStrings:f_ADD_KEY_EVENT, l_e )
                ELSE
                    Break( jvcN85301 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD processInputMapping_2(l_gameKey, l_input) CLASS GameInputMappingCanvas
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"Start Passed GameKey: " )
        l_stringBuffer:append_1( Self:f_stringUtil:toString_1( l_gameKey ) )
        l_stringBuffer:append_1( e" Input: " )
        l_stringBuffer:append_1( Self:f_stringUtil:toString_1( l_input ) )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_PROCESS )
        IF ( ! JR_Eq( Self:f_selectedGameKey, Self:f_NONE ) )
            ::gameActionCrud_2( l_gameKey, l_input )
        ELSE
            ::setSelectedAction_1( l_gameKey )
        ENDIF
    RETURN NIL

    
METHOD setSelectedAction_1(l_gameKey) CLASS GameInputMappingCanvas
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Selected GameKey: " ):append_1( Self:f_stringUtil:toString_1( l_gameKey ) ):toString_0(), Self, e"setSelectedAction" )
        Self:f_selectedGameKey := l_gameKey
        Self:f_selectedInput := Self:f_NONE
        Self:f_helpPaintable:update_2( Self:f_selectedGameKey, Self:f_selectedInput )
        Self:f_repaintBehavior:onChangeRepaint_1( Self )
    RETURN NIL

    
METHOD gameActionCrud_2(l_gameKey, l_input) CLASS GameInputMappingCanvas
   LOCAL l_stringBuffer, l_list, l_isInputAlreadyMappedToSelectedAction
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"Start GameKey: " )
        l_stringBuffer:append_1( Self:f_stringUtil:toString_1( Self:f_selectedGameKey ) )
        l_stringBuffer:append_1( e" Input: " )
        l_stringBuffer:append_1( Self:f_stringUtil:toString_1( Self:f_selectedInput ) )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"gameActionCrud" )
        IF ( JR_Eq( Self:f_selectedInput, Self:f_NONE ) )
            l_list := Self:f_inputMapping:getInputMapping_0():getMappedInput_1( Self:f_selectedGameKey )
            l_isInputAlreadyMappedToSelectedAction := l_list:contains_1( l_input )
            IF l_isInputAlreadyMappedToSelectedAction
                Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Already Mapped Input: " ):append_1( Self:f_stringUtil:toString_1( l_input ) ):toString_0(), Self, e"gameActionCrud" )
                Self:f_selectedInput := l_input
                Self:f_helpPaintable:update_2( Self:f_selectedGameKey, Self:f_selectedInput )
                Self:f_repaintBehavior:onChangeRepaint_1( Self )
            ELSE
                ::addNewMapping_2( l_gameKey, l_input )
            ENDIF
        ELSEIF Self:f_inputMapping:isDelete_1( l_input )
            ::deleteCurrentMapping_0()
        ELSE
            ::setSelectedAction_1( l_gameKey )
        ENDIF
    RETURN NIL

    
METHOD addNewMapping_2(l_gameKey, l_input) CLASS GameInputMappingCanvas
   LOCAL l_METHOD_NAME, l_isInputAlreadyMapped, l_stringBuffer
        l_METHOD_NAME := e"addNewMapping"
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, l_METHOD_NAME )
        l_isInputAlreadyMapped := Self:f_inputMapping:getInputMapping_0():isMapped_1( l_input )
        IF ( ( ! l_isInputAlreadyMapped ) .AND. ( ! Self:f_inputMapping:isSystemInput_1( l_input ) ) )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Add Key Mapping : GameKey: " )
            l_stringBuffer:append_1( Self:f_stringUtil:toString_1( Self:f_selectedGameKey ) )
            l_stringBuffer:append_1( e" Input: " )
            l_stringBuffer:append_1( Self:f_stringUtil:toString_1( Self:f_selectedInput ) )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, l_METHOD_NAME )
            Self:f_inputMapping:getInputMapping_0():add_2( Self:f_selectedGameKey, l_input )
            Self:f_selectedInput := l_input
            ::update_0()
        ELSE
            Self:f_logUtil:putF_3( e"Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to", Self, l_METHOD_NAME )
            ::setSelectedAction_1( l_gameKey )
        ENDIF
    RETURN NIL

    
METHOD deleteCurrentMapping_0() CLASS GameInputMappingCanvas
   LOCAL l_METHOD_NAME, l_list, l_stringBuffer
        l_METHOD_NAME := e"deleteCurrentMapping"
        l_list := Self:f_inputMapping:getInputMapping_0():getMappedInput_1( Self:f_selectedGameKey )
        IF ( l_list:size_0() > 1 )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Start GameKey: " )
            l_stringBuffer:append_1( e"Remove Key Mapping: GameKey: " )
            l_stringBuffer:append_1( Self:f_stringUtil:toString_1( Self:f_selectedGameKey ) )
            l_stringBuffer:append_1( e" Input: " )
            l_stringBuffer:append_1( Self:f_stringUtil:toString_1( Self:f_selectedInput ) )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, l_METHOD_NAME )
            Self:f_inputMapping:getInputMapping_0():remove_2( Self:f_selectedGameKey, Self:f_selectedInput )
            Self:f_selectedInput := Self:f_NONE
            ::update_0()
        ELSE
            Self:f_logUtil:putF_3( e"Can't Remove Last Key Mapping", Self, l_METHOD_NAME )
        ENDIF
    RETURN NIL

    
METHOD setDefault_0() CLASS GameInputMappingCanvas
        Self:f_inputMapping:setDefault_1( Self:f_abeClientInformation )
        Self:f_helpPaintable:update_2( Self:f_NONE, Self:f_NONE )
        Self:f_repaintBehavior:onChangeRepaint_1( Self )
    RETURN NIL

    
METHOD update_0() CLASS GameInputMappingCanvas
        Self:f_inputMapping:update_1( Self:f_abeClientInformation )
        Self:f_helpPaintable:update_2( Self:f_selectedGameKey, Self:f_selectedInput )
        Self:f_repaintBehavior:onChangeRepaint_1( Self )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS GameInputMappingCanvas
        Self:f_colorFillPaintable:paint_1( l_graphics )
        Self:f_helpPaintable:paint_1( l_graphics )
        Self:f_paintable:paint_1( l_graphics )
        ::GameCommandCanvas:paint_1( l_graphics )
    RETURN NIL



