// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS GameCommandCanvas INHERIT MyCanvas
   VAR f_repaintProcessor
   VAR f_gameInputStrings
   VAR f_foregroundBasicColor
   VAR f_backgroundBasicColor
   VAR f_inputToGameKeyMapping
   VAR f_gameKeyFactory
   VAR f_gameKeyEventFactory
   VAR f_downGameKeyEventHandler
   VAR f_upGameKeyEventHandler
   VAR f_repaintBehavior
   VAR f_updateMyFontProcessor
   VAR f_myFontProcessor
   VAR f_foregroundColor INIT 0
   VAR f_backgroundColor INIT 0
   VAR f_menuInputProcessor
   VAR f_menuPaintable
   VAR f_menuForm
   VAR f_isSingleKeyRepeatableProcessing INIT .F.
   VAR f_fontHeight INIT 0
   METHOD initFields_GameCommandCanvas()
   METHOD jifaces()
   METHOD jinit_GameCommandCanvas_4(l_cmdListener, l_name, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD updateMeasurement_1(l_graphics)
   METHOD onEvent_1(l_eventObject)
   METHOD onDisplayChangeEvent_1(l_displayChangeEvent)
   METHOD initCommands_1(l_cmdListener)
   METHOD initMenu_0()
   METHOD createForm_0()
   METHOD createRectangle_1(l_size)
   METHOD open_0()
   METHOD close_0()
   METHOD update_0()
   METHOD getSourceId_0()
   METHOD keyPressed_1(l_keyCode)
   METHOD keyReleased_1(l_keyCode)
   METHOD keyRepeated_1(l_keyCode)
   METHOD keyPressedByDevice_2(l_keyCode, l_deviceId)
   METHOD keyReleasedByDevice_2(l_keyCode, l_deviceId)
   METHOD keyRepeatedByDevice_2(l_keyCode, l_deviceId)
   METHOD addGameKeyEvent_3(l_keyCode, l_deviceId, l_repeated)
   METHOD removeGameKeyEvent_3(l_keyCode, l_deviceId, l_repeated)
   METHOD paint_1(l_graphics)
   METHOD setMenuInputProcessor_1(l_menuInputProcessor)
   METHOD getMenuInputProcessor_0()
ENDCLASS

CREATE CLASS GameCommandCanvas_jstatics
   VAR f_id INIT 0
   METHOD jclinit()
ENDCLASS

FUNCTION GameCommandCanvas_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameCommandCanvas_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameCommandCanvas_jstatics
   RETURN Self

METHOD initFields_GameCommandCanvas() CLASS GameCommandCanvas
   GameCommandCanvas_jcls()
    ::f_repaintProcessor := ScreenRepaintProcessorFactory_jcls():getInstance_0():create_1( Self )
    ::f_gameInputStrings := GameInputStrings_jcls():getInstance_0()
    ::f_inputToGameKeyMapping := PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0()
    ::f_gameKeyFactory := GameKeyFactory_jcls():getInstance_0()
    ::f_gameKeyEventFactory := GameKeyEventFactory_jcls():getInstance_0()
    ::f_downGameKeyEventHandler := DownGameKeyEventHandler_jcls():getInstance_0()
    ::f_upGameKeyEventHandler := UpGameKeyEventHandler_jcls():getInstance_0()
    ::f_updateMyFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_myFontProcessor := Self:f_updateMyFontProcessor
    ::f_menuInputProcessor := NoMenuInputProcessor_jcls():getInstance_0()
    ::f_menuPaintable := NullPaintable_jcls():getInstance_0()
    ::f_menuForm := PaintableForm_jcls():getNullPaintableForm_0()
    ::f_isSingleKeyRepeatableProcessing := Features_jcls():getInstance_0():isFeature_1( InputFeatureFactory_jcls():getInstance_0():f_SINGLE_KEY_REPEAT_PRESS )
    ::f_fontHeight := 0
   RETURN Self

METHOD jifaces() CLASS GameCommandCanvas
   RETURN " MenuListener DisplayChangeEventListener UpdateMyFontInterface " + ::MyCanvas:jifaces()

    
METHOD jinit_GameCommandCanvas_4(l_cmdListener, l_name, l_backgroundBasicColor, l_foregroundBasicColor) CLASS GameCommandCanvas
   LOCAL jvcN86715, l_e
        ::MyCanvas:jinit_MyCanvas_2( l_name, CanvasStrings_jcls():getInstance_0():f_EMPTY_CHILD_NAME_LIST )
        ::initFields_GameCommandCanvas()
        Self:f_repaintBehavior := RepaintBehavior_jcls():getInstance_0()
        Self:f_foregroundBasicColor := l_foregroundBasicColor
        Self:f_backgroundBasicColor := l_backgroundBasicColor
        Self:f_foregroundColor := Self:f_foregroundBasicColor:intValue_0()
        Self:f_backgroundColor := Self:f_backgroundBasicColor:intValue_0()
        ::initCommands_1( l_cmdListener )
        IF ( ! JR_Eq( l_cmdListener, NullCommandListener_jcls():f_NULL_COMMAND_LISTENER ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                ::initMenu_0()
                Self:f_repaintProcessor:process_0()
            RECOVER USING jvcN86715
                IF ValType( jvcN86715 ) != "C"
                    jvcN86715 := JR_Caught( jvcN86715 )
                    IF JR_InstanceOf( jvcN86715, "Exception" )
                    l_e := jvcN86715
                Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )
                    ELSE
                        Break( jvcN86715 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDIF
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS GameCommandCanvas
   LOCAL l_font, l_rectangle, jvcN86936, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_font := l_graphics:getFont_0()
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_commonStrings:f_START ):append_1( Self:f_canvasStrings:f_FD_WIDTH ):appendint_1( MyFontProcessor_jcls():defaultCharWidth_1( l_font ) ):append_1( Self:f_canvasStrings:f_FD_HEIGHT ):appendint_1( l_font:getHeight_0() ):toString_0(), Self, Self:f_canvasStrings:f_UPDATE_MEASUREMENT )
            Self:f_fontHeight := l_font:getHeight_0()
            l_rectangle := ::createRectangle_1( Self:f_menuForm:size_0() )
            Self:f_menuForm:init_2( l_rectangle, FormTypeFactory_jcls():getInstance_0():f_VERTICAL_CENTER_FORM )
            ::update_0()
        RECOVER USING jvcN86936
            IF ValType( jvcN86936 ) != "C"
                jvcN86936 := JR_Caught( jvcN86936 )
                IF JR_InstanceOf( jvcN86936, "Exception" )
                l_e := jvcN86936
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_canvasStrings:f_ON_DISPLAY_CHANGE_EVENT, l_e )
                ELSE
                    Break( jvcN86936 )
                ENDIF
            ENDIF
        END SEQUENCE
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD onEvent_1(l_eventObject) CLASS GameCommandCanvas
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onDisplayChangeEvent_1(l_displayChangeEvent) CLASS GameCommandCanvas
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_commonStrings:f_START ):append_1( DisplayInfoSingleton_jcls():getInstance_0():toString_0() ):toString_0(), Self, Self:f_canvasStrings:f_ON_DISPLAY_CHANGE_EVENT )
        Self:f_myFontProcessor := Self:f_updateMyFontProcessor
    RETURN NIL

    
METHOD initCommands_1(l_cmdListener) CLASS GameCommandCanvas
        ::removeAllCommands_0()
        ::addCommand_1( GameCommandsFactory_jcls():getInstance_0():f_CLOSE_AND_SHOW_GAME_CANVAS )
        ::setCommandListener_1( l_cmdListener )
    RETURN NIL

    
METHOD initMenu_0() CLASS GameCommandCanvas
   LOCAL l_form
        l_form := ::createForm_0()
        Self:f_menuForm := l_form
        IF ( ! JR_Eq( l_form, ScrollSelectionFormNoneFactory_jcls():getInstance_0() ) )
            ::setMenuInputProcessor_1( ImmediateCommandFormInputProcessor():jinit_ImmediateCommandFormInputProcessor_4( BasicArrayListD():jinit_BasicArrayListD_0(), JR_I32( - ( 1 ) ), Self, l_form ) )
            Self:f_menuPaintable := FormPaintable():jinit_FormPaintable_1( l_form )
        ENDIF
        Self:f_repaintBehavior:onChangeRepaint_1( Self )
    RETURN NIL

    
METHOD createForm_0() CLASS GameCommandCanvas
   LOCAL l_items, l_rectangle
        l_items := CommandTextItemArrayFactory():jinit_CommandTextItemArrayFactory_1( AllCommandsVisitor():jinit_AllCommandsVisitor_0() ):getInstance_3( ::getCommandStack_0(), Self:f_backgroundBasicColor, Self:f_foregroundBasicColor )
        l_rectangle := ::createRectangle_1( Len( l_items ) )
        RETURN CommandCurrentSelectionFormFactory_jcls():getInstance_8( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, l_items, l_rectangle, FormTypeFactory_jcls():getInstance_0():f_VERTICAL_CENTER_FORM, 15, .F., Self:f_backgroundBasicColor, Self:f_foregroundBasicColor )

    
METHOD createRectangle_1(l_size) CLASS GameCommandCanvas
   LOCAL l_height, l_startY, l_pointFactory, l_rectangle
        l_height := JR_I32( l_size * Self:f_fontHeight )
        l_startY := JR_I32( (JR_IDiv( JR_I32( Self:f_displayInfo:getLastHeight_0() * 2 ), 3 )) - l_height )
        l_pointFactory := PointFactory_jcls():getInstance_0()
        l_rectangle := Rectangle():jinit_Rectangle_3( l_pointFactory:createXY_2( 30, l_startY ), JR_I32( Self:f_displayInfo:getLastWidth_0() - 30 ), l_startY )
        RETURN l_rectangle

    
METHOD open_0() CLASS GameCommandCanvas
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"open" )
        BasicMotionGesturesHandler_jcls():getInstance_0():addListenerInterface_1( ::getMenuInputProcessor_0() )
        GameKeyEventHandler_jcls():getInstance_0():addListener_1( ::getMenuInputProcessor_0() )
        DisplayChangeEventHandler_jcls():getInstance_0():addListenerInterface_1( Self )
    RETURN NIL

    
METHOD close_0() CLASS GameCommandCanvas
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CLOSE )
        BasicMotionGesturesHandler_jcls():getInstance_0():removeListener_1( ::getMenuInputProcessor_0() )
        GameKeyEventHandler_jcls():getInstance_0():removeListener_1( ::getMenuInputProcessor_0() )
        DisplayChangeEventHandler_jcls():getInstance_0():removeListener_1( Self )
    RETURN NIL

    
METHOD update_0() CLASS GameCommandCanvas
        Self:f_repaintProcessor:process_0()
    RETURN NIL

    
METHOD getSourceId_0() CLASS GameCommandCanvas
        RETURN GameCommandCanvas_jcls():f_id

    
METHOD keyPressed_1(l_keyCode) CLASS GameCommandCanvas
        ::keyPressedByDevice_2( l_keyCode, 0 )
    RETURN NIL

    
METHOD keyReleased_1(l_keyCode) CLASS GameCommandCanvas
        ::keyReleasedByDevice_2( l_keyCode, 0 )
    RETURN NIL

    
METHOD keyRepeated_1(l_keyCode) CLASS GameCommandCanvas
        ::keyRepeatedByDevice_2( l_keyCode, 0 )
    RETURN NIL

    
METHOD keyPressedByDevice_2(l_keyCode, l_deviceId) CLASS GameCommandCanvas
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):appendint_1( l_keyCode ):toString_0(), Self, Self:f_gameInputStrings:f_KEY_PRESSED )
        ::addGameKeyEvent_3( l_keyCode, 0, .F. )
    RETURN NIL

    
METHOD keyReleasedByDevice_2(l_keyCode, l_deviceId) CLASS GameCommandCanvas
        ::removeGameKeyEvent_3( l_keyCode, l_deviceId, .F. )
    RETURN NIL

    
METHOD keyRepeatedByDevice_2(l_keyCode, l_deviceId) CLASS GameCommandCanvas
        IF Self:f_isSingleKeyRepeatableProcessing
            ::addGameKeyEvent_3( l_keyCode, l_deviceId, .T. )
        ENDIF
    RETURN NIL

    
METHOD addGameKeyEvent_3(l_keyCode, l_deviceId, l_repeated) CLASS GameCommandCanvas
   LOCAL l_gameKey, l_gameKeyEvent, jvcN90420, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_gameKey := Self:f_inputToGameKeyMapping:getInstanceForCanvas_2( Self, l_keyCode )
            IF ( ! JR_Eq( l_gameKey, Self:f_gameKeyFactory:f_NONE ) )
                l_gameKeyEvent := Self:f_gameKeyEventFactory:getInstanceForInput_2( Self, l_gameKey )
                Self:f_downGameKeyEventHandler:fireEvent_1( l_gameKeyEvent )
                Self:f_downGameKeyEventHandler:getInstanceForDevice_1( l_deviceId ):fireEvent_1( l_gameKeyEvent )
            ELSE
                Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_gameInputStrings:f_NO_KEY ):appendint_1( l_keyCode ):toString_0(), Self, Self:f_gameInputStrings:f_ADD_KEY_EVENT )
            ENDIF
        RECOVER USING jvcN90420
            IF ValType( jvcN90420 ) != "C"
                jvcN90420 := JR_Caught( jvcN90420 )
                IF JR_InstanceOf( jvcN90420, "Exception" )
                l_e := jvcN90420
            Self:f_logUtil:put_4( e"Key Event Error", Self, Self:f_gameInputStrings:f_ADD_KEY_EVENT, l_e )
                ELSE
                    Break( jvcN90420 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD removeGameKeyEvent_3(l_keyCode, l_deviceId, l_repeated) CLASS GameCommandCanvas
   LOCAL l_gameKey, l_gameKeyEvent, jvcN91011, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_gameKey := Self:f_inputToGameKeyMapping:getInstanceForCanvas_2( Self, l_keyCode )
            IF ( ! JR_Eq( l_gameKey, Self:f_gameKeyFactory:f_NONE ) )
                l_gameKeyEvent := Self:f_gameKeyEventFactory:getInstanceForInput_2( Self, l_gameKey )
                Self:f_upGameKeyEventHandler:fireEvent_1( l_gameKeyEvent )
                Self:f_upGameKeyEventHandler:getInstanceForDevice_1( l_deviceId ):fireEvent_1( l_gameKeyEvent )
            ELSE
                Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_gameInputStrings:f_NO_KEY ):appendint_1( l_keyCode ):toString_0(), Self, Self:f_gameInputStrings:f_REMOVE_KEY_EVENT )
            ENDIF
        RECOVER USING jvcN91011
            IF ValType( jvcN91011 ) != "C"
                jvcN91011 := JR_Caught( jvcN91011 )
                IF JR_InstanceOf( jvcN91011, "Exception" )
                l_e := jvcN91011
            Self:f_logUtil:put_4( e"Key Event Error", Self, Self:f_gameInputStrings:f_REMOVE_KEY_EVENT, l_e )
                ELSE
                    Break( jvcN91011 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS GameCommandCanvas
        Self:f_myFontProcessor:process_1( l_graphics )
        Self:f_menuPaintable:paint_1( l_graphics )
        Self:f_repaintBehavior:repaint_1( Self )
    RETURN NIL

    
METHOD setMenuInputProcessor_1(l_menuInputProcessor) CLASS GameCommandCanvas
        Self:f_menuInputProcessor := l_menuInputProcessor
    RETURN NIL

    
METHOD getMenuInputProcessor_0() CLASS GameCommandCanvas
        RETURN Self:f_menuInputProcessor



