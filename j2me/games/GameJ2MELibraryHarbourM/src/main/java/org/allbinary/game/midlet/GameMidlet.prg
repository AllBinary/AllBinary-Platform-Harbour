// Generated Code Do Not Modify
// package org.allbinary.game.midlet
#include "hbclass.ch"

CREATE CLASS GameMidlet INHERIT ProgressMidlet
   VAR f_enumerationUtil
   VAR f_basicColorFactory
   VAR f_features
   VAR f_midletStrings
   VAR f_myCommandsFactory
   VAR f_gameStrings
   VAR f_gameAdStateFactory
   VAR f_gameStateFactory
   VAR f_tsUtil
   VAR f_DISPLAYABLE
   VAR f_COMMAND_NAME
   VAR f_NO_COMMAND
   VAR f_NO_DISPLAYABLE
   VAR f_COMMAND_ACTION
   VAR f_PAUSE_APP_BACKGROUND
   VAR f_UN_PAUSE_APP_BACKGROUND
   VAR f_aboutCommandProcessor
   VAR f_webCommandProcessor
   VAR f_gameMidletStateFactory
   VAR f_gameStartTimeHelper
   VAR f_fullScreenUtil
   VAR f_debugInterface
   VAR f_allbinaryGameCanvasRunnableInterface
   VAR f_thread
   VAR f_loadGameForm
   VAR f_isFullScreen INIT .F.
   VAR f_resized INIT .F.
   VAR f_startedBefore INIT .F.
   METHOD initFields_GameMidlet()
   METHOD jifaces()
   METHOD jinit_GameMidlet_1(l_clientInformationFactory)
   METHOD init_0()
   METHOD setDemo_0()
   METHOD createGame_0()
   METHOD mediaShutdown_0()
   METHOD stopAll_0()
   METHOD pauseApp_0()
   METHOD pauseAppBackground_1(l_background)
   METHOD unPauseApp_0()
   METHOD unPauseAppBackground_1(l_background)
   METHOD destroyAppInRunnable_2(l_unconditional, l_isProgress)
   METHOD destroyApp_1(l_unconditional)
   METHOD startApp_0()
   METHOD commandAction_2(l_command, l_displayable)
   METHOD updateFullScreen_0()
   METHOD onEvent_1(l_eventObject)
   METHOD getInputMappingInstructionsCanvas_0()
   METHOD getInputMappingCanvas_0()
   METHOD getAboutCanvas_0()
   METHOD getHelpPaintable_0()
   METHOD createHighScoresCanvas_0()
   METHOD startGameCanvasRunnableInterface_0()
   METHOD stopGameCanvasRunnableInterface_0()
   METHOD getGameCanvasRunnableInterface_0()
   METHOD setGameCanvasRunnableInterface_1(l_gameCanvasRunnableInterface)
   METHOD createGameLayerManager_0()
   METHOD getGameOptionsForm_0()
   METHOD save_0()
   METHOD getCurrentStateHashtable_0()
   METHOD setLoadGameForm_1(l_loadGameForm)
   METHOD getLoadGameForm_0()
   METHOD setResized_1(l_resized)
   METHOD isResized_0()
   METHOD isDemoLoading_0()
ENDCLASS

CREATE CLASS GameMidlet_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameMidlet_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameMidlet_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameMidlet_jstatics
   RETURN Self

METHOD initFields_GameMidlet() CLASS GameMidlet
   GameMidlet_jcls()
    ::f_enumerationUtil := EnumerationUtil_jcls():getInstance_0()
    ::f_basicColorFactory := BasicColorFactory_jcls():getInstance_0()
    ::f_features := Features_jcls():getInstance_0()
    ::f_midletStrings := MidletStrings_jcls():getInstance_0()
    ::f_myCommandsFactory := MyCommandsFactory_jcls():getInstance_0()
    ::f_gameStrings := GameStrings_jcls():getInstance_0()
    ::f_gameAdStateFactory := GameAdStateFactory_jcls():getInstance_0()
    ::f_gameStateFactory := GameStateFactory_jcls():getInstance_0()
    ::f_tsUtil := TsUtil_jcls():getInstance_0()
    ::f_DISPLAYABLE := e" Displayable: "
    ::f_COMMAND_NAME := e"command Name/Label: "
    ::f_NO_COMMAND := e"No Command"
    ::f_NO_DISPLAYABLE := e"No Displayable"
    ::f_COMMAND_ACTION := StringMaker():jinit_StringMaker_0():append_1( e"GameMidlet::" ):append_1( Self:f_midletStrings:f_COMMAND_ACTION ):toString_0()
    ::f_PAUSE_APP_BACKGROUND := e"pauseAppBackground"
    ::f_UN_PAUSE_APP_BACKGROUND := e"unPauseAppBackground"
    ::f_aboutCommandProcessor := AboutCommandProcessor_jcls():getInstance_0()
    ::f_webCommandProcessor := WebCommandProcessor_jcls():getInstance_0()
    ::f_gameMidletStateFactory := GameMidletStateFactory_jcls():getInstance_0()
    ::f_gameStartTimeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 240 )
    ::f_fullScreenUtil := FullScreenUtil_jcls():getInstance_0()
    ::f_allbinaryGameCanvasRunnableInterface := NullGameCanvasRunnable_jcls():f_NULL_GAME_CANVAS_RUNNABLE
    ::f_thread := NullThread_jcls():f_NULL_THREAD
    ::f_startedBefore := .F.
   RETURN Self

METHOD jifaces() CLASS GameMidlet
   RETURN " CommandListener " + ::ProgressMidlet:jifaces()

    
METHOD jinit_GameMidlet_1(l_clientInformationFactory) CLASS GameMidlet
   LOCAL l_progressCanvas
        ::ProgressMidlet:jinit_ProgressMidlet_1( l_clientInformationFactory )
        ::initFields_GameMidlet()
        SmallIntegerSingletonFactory_jcls():getInstance_0():initWithRange_2( 0x291, 6 )
        Self:f_loadGameForm := CommandForm_jcls():getNullCommandForm_0()
        l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
        l_progressCanvas:init_1( Self )
        GameFeatureEventHandler_jcls():getInstance_0():addListenerInterface_1( ChangedGameFeatureListener_jcls():getInstance_0() )
        GamePersistanceSingleton_jcls():getInstance_0():clear_0()
        Self:f_debugInterface := DebugFactory_jcls():getInstance_0()
        ::init_0()
   RETURN Self

    
METHOD init_0() CLASS GameMidlet
    RETURN NIL

    
METHOD setDemo_0() CLASS GameMidlet
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD createGame_0() CLASS GameMidlet
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD mediaShutdown_0() CLASS GameMidlet
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD stopAll_0() CLASS GameMidlet
    RETURN NIL

    
METHOD pauseApp_0() CLASS GameMidlet
   LOCAL l_gameAdState
        ::pauseAppBackground_1( .T. )
        l_gameAdState := Self:f_gameAdStateFactory:getCurrentInstance_0()
        l_gameAdState:getAdvertisements_0():stopAll_0()
    RETURN NIL

    
METHOD pauseAppBackground_1(l_background) CLASS GameMidlet
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_PAUSE_APP_BACKGROUND )
        IF ( ! JR_Eq( Self:f_allbinaryGameCanvasRunnableInterface, NullGameCanvasRunnable_jcls():f_NULL_GAME_CANVAS_RUNNABLE ) )
            Self:f_allbinaryGameCanvasRunnableInterface:pause_0()
        ELSE
            Self:f_logUtil:putF_3( e"<<<<<< Null", Self, Self:f_PAUSE_APP_BACKGROUND )
        ENDIF
        AllBinarySensorManager_jcls():getInstance_0():shutdown_0()
    RETURN NIL

    
METHOD unPauseApp_0() CLASS GameMidlet
   LOCAL l_gameAdState
        ::unPauseAppBackground_1( .T. )
        l_gameAdState := Self:f_gameAdStateFactory:getCurrentInstance_0()
        l_gameAdState:getAdvertisements_0():startAll_0()
    RETURN NIL

    
METHOD unPauseAppBackground_1(l_background) CLASS GameMidlet
   LOCAL l_gameCanvasRunnableInterface
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_UN_PAUSE_APP_BACKGROUND )
        AllBinarySensorManager_jcls():getInstance_0():init_0()
        l_gameCanvasRunnableInterface := Self:f_allbinaryGameCanvasRunnableInterface
        IF ( ! JR_Eq( l_gameCanvasRunnableInterface, NullGameCanvasRunnable_jcls():f_NULL_GAME_CANVAS_RUNNABLE ) )
            l_gameCanvasRunnableInterface:unPause_0()
        ELSE
            Self:f_logUtil:putF_3( e"<<<<<< Null", Self, Self:f_UN_PAUSE_APP_BACKGROUND )
        ENDIF
    RETURN NIL

    
METHOD destroyAppInRunnable_2(l_unconditional, l_isProgress) CLASS GameMidlet
   LOCAL l_progressCanvas
        l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
        IF l_isProgress
            l_progressCanvas:start_0()
            ::commandAction_2( Self:f_myCommandsFactory:f_SET_DISPLAYABLE, l_progressCanvas )
        ENDIF
        ::destroyApp_1( l_unconditional )
        IF l_isProgress
            l_progressCanvas:end_0()
        ENDIF
    RETURN NIL

    
METHOD destroyApp_1(l_unconditional) CLASS GameMidlet
   LOCAL l_METHOD_NAME, l_gameAdState, jvcN103448, l_e
        l_METHOD_NAME := e"GameMidlet::destroyApp"
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            PreLogUtil_jcls():put_3( GameStatisticsFactory_jcls():getInstance_0():toString_0(), Self, l_METHOD_NAME )
            l_gameAdState := Self:f_gameAdStateFactory:getCurrentInstance_0()
            l_gameAdState:getAdvertisements_0():stopAll_0()
            IF ( ! ::isDestroyed_0() )
                ::stopGameCanvasRunnableInterface_0()
                ::setGameCanvasRunnableInterface_1( NullGameCanvasRunnable_jcls():f_NULL_GAME_CANVAS_RUNNABLE )
                ::mediaShutdown_0()
            ELSE
                Self:f_logUtil:putF_3( e"Midlet Managment Error: Midlet Should Only Be Destroyed Once", Self, l_METHOD_NAME )
            ENDIF
            ::ProgressMidlet:destroyApp_1( .T. )
            PreLogUtil_jcls():put_3( Self:f_commonStrings:f_END, Self, l_METHOD_NAME )
        RECOVER USING jvcN103448
            IF ValType( jvcN103448 ) != "C"
                jvcN103448 := JR_Caught( jvcN103448 )
                IF JR_InstanceOf( jvcN103448, "Exception" )
                l_e := jvcN103448
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, l_METHOD_NAME, l_e )
                ELSE
                    Break( jvcN103448 )
                ENDIF
            ENDIF
        END SEQUENCE
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_END, Self, l_METHOD_NAME )
    RETURN NIL

    
METHOD startApp_0() CLASS GameMidlet
   LOCAL l_gameAdState, l_START_APP, l_gameCanvasRunnableInterface, jvcN104028, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_gameAdState := Self:f_gameAdStateFactory:getCurrentInstance_0()
            l_gameAdState:getAdvertisements_0():startAll_0()
            l_START_APP := e"startApp"
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, l_START_APP )
            l_gameCanvasRunnableInterface := Self:f_allbinaryGameCanvasRunnableInterface
            IF ( JR_Eq( l_gameCanvasRunnableInterface, NullGameCanvasRunnable_jcls():f_NULL_GAME_CANVAS_RUNNABLE ) )
                Self:f_gameMidletStateFactory:setCurrentGameState_1( Self:f_gameStateFactory:f_NO_GAME_STATE )
                ::setDemo_0()
            ELSE
                Self:f_logUtil:putF_3( e"GameCanvasRunnableInterface is available", Self, l_START_APP )
                IF ( JR_Eq( l_gameCanvasRunnableInterface, ::getCurrentDisplayable_0() ) )
                    ::unPauseAppBackground_1( .F. )
                ELSE
                    Self:f_logUtil:putF_3( e"GameCanvasRunnableInterface is not current displayable", Self, l_START_APP )
                ENDIF
            ENDIF
        RECOVER USING jvcN104028
            IF ValType( jvcN104028 ) != "C"
                jvcN104028 := JR_Caught( jvcN104028 )
                IF JR_InstanceOf( jvcN104028, "Exception" )
                l_e := jvcN104028
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"startApp", l_e )
            ::destroyApp_1( .F. )
            ::notifyDestroyed_0()
                ELSE
                    Break( jvcN104028 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD commandAction_2(l_command, l_displayable) CLASS GameMidlet
   LOCAL l_displayableAsString, l_label, l_gameCommandsFactory, l_allbinaryGameCanvasRunnableInterface, l_gameCanvasRunnableInterface, l_menuListener, l_inApplicationPurchaseFactory, l_list, l_lockableFeature, l_gameCanvas, l_tempDisplayable, l_gameInputMappingCanvas, l_highScoresCanvas, l_progressCanvas, l_layerManager, l_inGameOptionsFormFactory, l_inGameOptionsForm, l_mainFeatureFactory, l_stringBuffer, l_keyValuePersistance, l_loadGameForm, l_index, l_highScoreTextBox, l_virtualKeyboardEventHandler, l_isFullScreen, jvcN104704, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_displayableAsString := Self:f_NO_DISPLAYABLE
            IF ( l_displayable != NIL )
                l_displayableAsString := l_displayable:toString_0()
            ENDIF
            l_label := Self:f_NO_COMMAND
            IF ( l_command != NIL )
                l_label := l_command:getLabel_0()
            ENDIF
            PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_COMMAND_NAME ):append_1( l_label ):append_1( Self:f_DISPLAYABLE ):append_1( l_displayableAsString ):toString_0(), Self, Self:f_COMMAND_ACTION )
            l_gameCommandsFactory := GameCommandsFactory_jcls():getInstance_0()
            l_allbinaryGameCanvasRunnableInterface := Self:f_allbinaryGameCanvasRunnableInterface
            l_gameCanvasRunnableInterface := l_allbinaryGameCanvasRunnableInterface
            IF ( JR_Eq( l_command, l_gameCommandsFactory:f_SHOW_GAME_CANVAS ) )
                IF ( ( ! JR_Eq( ::getDisplay_0():getCurrent_0(), l_gameCanvasRunnableInterface ) ) .AND. ( ! JR_Eq( l_allbinaryGameCanvasRunnableInterface:getType_0(), NullGameCanvasRunnable_jcls():f_NULL_GAME_CANVAS_RUNNABLE:getType_0() ) ) )
                    ::setDisplay_1( l_gameCanvasRunnableInterface )
                ENDIF
                ::unPauseAppBackground_1( .F. )
            ELSEIF ( JR_Eq( l_command, l_gameCommandsFactory:f_CLOSE_AND_SHOW_GAME_CANVAS ) )
                l_menuListener := l_displayable
                l_menuListener:close_0()
                ::setDisplay_1( l_gameCanvasRunnableInterface )
                ::unPauseAppBackground_1( .F. )
            ELSEIF ( JR_Eq( l_command, l_gameCommandsFactory:f_EXIT_COMMAND ) )
                IF ( GameMidletEventHandler_jcls():getInstance_0():getEventListenerInterfaceListP_0():size_0() == 0 )
                    ::exitProgress_1( .T. )
                ENDIF
                GameMidletEventHandler_jcls():getInstance_0():fireEvent_1( DemoGameMidletEvent():jinit_DemoGameMidletEvent_2( Self, DemoGameMidletStateFactory_jcls():getInstance_0():f_NONE ) )
            ELSEIF ( JR_Eq( l_command, l_gameCommandsFactory:f_EXIT_WITHOUT_PROGRESS_COMMAND ) )
                ::exitProgress_1( .F. )
            ELSEIF ( ( ( JR_Eq( l_command, l_gameCommandsFactory:f_START_COMMAND ) ) .OR. ( JR_Eq( l_command, l_gameCommandsFactory:f_RESTART_COMMAND ) ) ) .OR. ( JR_Eq( l_command, l_gameCommandsFactory:f_CONTINUE_COMMAND ) ) )
                IF ( ( ! JR_Eq( Self:f_gameMidletStateFactory:getCurrentGameState_0(), Self:f_gameStateFactory:f_PLAYING_GAME_STATE ) ) .OR. ( JR_Eq( l_command, l_gameCommandsFactory:f_RESTART_COMMAND ) ) )
                    IF Self:f_gameStartTimeHelper:isTimeTNT_0()
                        IF ( ( JR_Eq( l_command, l_gameCommandsFactory:f_START_COMMAND ) ) .AND. ::isDemoLoading_0() )
                            Self:f_logUtil:putF_3( e"Trying to Start Game Before Loading Complete", Self, Self:f_midletStrings:f_COMMAND_ACTION )
                        ELSE
                            Self:f_startedBefore := .T.
                            ::createGame_0()
                            Self:f_gameMidletStateFactory:setCurrentGameState_1( Self:f_gameStateFactory:f_PLAYING_GAME_STATE )
                        ENDIF
                    ELSE
                        Self:f_logUtil:putF_3( e"Starting Game Too Often", Self, Self:f_midletStrings:f_COMMAND_ACTION )
                    ENDIF
                ELSE
                    Self:f_logUtil:putF_3( e"Already in playing state", Self, Self:f_COMMAND_ACTION )
                ENDIF
            ELSEIF ( JR_Eq( l_command, l_gameCommandsFactory:f_BUY_COMMAND ) )
                l_inApplicationPurchaseFactory := InApplicationPurchaseFactory_jcls():getInstance_0()
                l_list := LockableFeatureFactory_jcls():getInstance_0():getList_0()
                l_lockableFeature := l_list:get_1( 0 )
                IF ( ( l_list:size_0() > 0 ) .AND. ( ! l_inApplicationPurchaseFactory:isPurchased_1( l_lockableFeature ) ) )
                    l_inApplicationPurchaseFactory:purchase_1( l_lockableFeature )
                ELSE
                    TextNotificationUtil_jcls():getInstance_0():fireSuccess_1( e"Already Purchased" )
                ENDIF
            ELSEIF ( JR_Eq( l_command, l_gameCommandsFactory:f_QUIT_COMMAND ) )
                IF Self:f_gameStartTimeHelper:isTimeTNT_0()
                    IF JR_InstanceOf( l_displayable, "HighScoreTextBox" )
                        l_menuListener := l_displayable
                        l_menuListener:close_0()
                    ENDIF
                    ::stopGameCanvasRunnableInterface_0()
                    Self:f_gameMidletStateFactory:setCurrentGameState_1( Self:f_gameStateFactory:f_NO_GAME_STATE )
                    ::setDemo_0()
                ENDIF
            ELSEIF ( JR_Eq( l_command, Self:f_myCommandsFactory:f_RESUME_COMMAND ) )
                ::unPauseAppBackground_1( .F. )
            ELSEIF ( JR_Eq( l_command, Self:f_myCommandsFactory:f_PAUSE_COMMAND ) )
                ::pauseAppBackground_1( .F. )
            ELSEIF ( JR_Eq( l_command, Self:f_myCommandsFactory:f_SET_DISPLAYABLE ) )
                ::pauseAppBackground_1( .F. )
                ::setDisplay_1( l_displayable )
            ELSEIF ( JR_Eq( l_command, l_gameCommandsFactory:f_SET_MENU_DISPLAYABLE ) )
                ::pauseAppBackground_1( .F. )
                l_menuListener := l_displayable
                l_menuListener:open_0()
                ::setDisplay_1( l_displayable )
            ELSEIF ( JR_Eq( l_command, l_gameCommandsFactory:f_START_TRACE ) )
                Self:f_debugInterface:start_0()
                l_gameCanvas := l_allbinaryGameCanvasRunnableInterface
                l_gameCanvas:addCommand_1( l_gameCommandsFactory:f_STOP_TRACE )
                l_gameCanvas:removeCommand_1( l_gameCommandsFactory:f_START_TRACE )
            ELSEIF ( JR_Eq( l_command, l_gameCommandsFactory:f_STOP_TRACE ) )
                ::pauseAppBackground_1( .F. )
                Self:f_debugInterface:stop_0()
                ::unPauseAppBackground_1( .F. )
                l_gameCanvas := l_allbinaryGameCanvasRunnableInterface
                l_gameCanvas:addCommand_1( l_gameCommandsFactory:f_START_TRACE )
                l_gameCanvas:removeCommand_1( l_gameCommandsFactory:f_STOP_TRACE )
            ELSEIF ( JR_Eq( l_command, l_gameCommandsFactory:f_DEFAULT_OPTIONS ) )
                l_tempDisplayable := l_displayable
                IF JR_InstanceOf( l_tempDisplayable, "GameOptionsForm" )
                    GameFeatureFormUtil_jcls():getInstance_0():setDefault_1( l_tempDisplayable )
                ENDIF
            ELSEIF ( JR_Eq( l_command, GameInputMappingInstructionsCanvas_jcls():f_DISPLAY ) )
                l_tempDisplayable := l_displayable
                IF JR_InstanceOf( l_tempDisplayable, "GameInputMappingCanvas" )
                    l_gameInputMappingCanvas := l_tempDisplayable
                    l_gameInputMappingCanvas:update_0()
                ENDIF
                ::commandAction_2( l_gameCommandsFactory:f_SET_MENU_DISPLAYABLE, ::getInputMappingInstructionsCanvas_0() )
            ELSEIF HighScoreCommandsFactory_jcls():getInstance_0():isHighScoreCommand_1( l_command )
                l_tempDisplayable := l_displayable
                IF JR_InstanceOf( l_tempDisplayable, "HighScoresCanvas" )
                    l_highScoresCanvas := l_tempDisplayable
                    l_highScoresCanvas:updateCommand_1( l_command )
                ENDIF
            ELSEIF ( JR_Eq( l_command, HighScoreCommands_jcls():getInstance_0():f_DISPLAY ) )
                ::commandAction_2( l_gameCommandsFactory:f_SET_MENU_DISPLAYABLE, ::createHighScoresCanvas_0() )
            ELSEIF ( JR_Eq( l_command, GameInputMappingInstructionsCanvas_jcls():f_CLOSE ) )
                l_menuListener := l_displayable
                l_menuListener:close_0()
                ::commandAction_2( GameInputMappingCanvas_jcls():f_DISPLAY, NullCanvas_jcls():f_NULL_CANVAS )
            ELSEIF ( JR_Eq( l_command, GameInputMappingCanvas_jcls():f_DISPLAY ) )
                IF J2MEUtil_jcls():isHTML_0()
                    ::pauseAppBackground_1( .F. )
                ENDIF
                ::commandAction_2( l_gameCommandsFactory:f_SET_MENU_DISPLAYABLE, ::getInputMappingCanvas_0() )
            ELSEIF ( JR_Eq( l_command, GameInputMappingCanvas_jcls():f_DEFAULT ) )
                l_tempDisplayable := l_displayable
                IF JR_InstanceOf( l_tempDisplayable, "GameInputMappingCanvas" )
                    l_gameInputMappingCanvas := l_tempDisplayable
                    l_gameInputMappingCanvas:setDefault_0()
                ENDIF
            ELSEIF ( JR_Eq( l_command, InGameOptionsForm_jcls():f_DISPLAY ) )
                ::pauseAppBackground_1( .F. )
                l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
                l_progressCanvas:addNormalPortion_2( 50, e"In Game Options" )
                l_layerManager := ::createGameLayerManager_0()
                l_inGameOptionsFormFactory := InGameOptionsFormFactory_jcls():getInstance_0()
                l_inGameOptionsFormFactory:init_5( Self, InGameFeatures():jinit_InGameFeatures_0(), e"Options In Game", l_layerManager:getBackgroundBasicColor_0(), l_layerManager:getForegroundBasicColor_0() )
                l_inGameOptionsForm := l_inGameOptionsFormFactory:get_0()
                l_inGameOptionsForm:setItemStateListener_1( l_allbinaryGameCanvasRunnableInterface )
                ::commandAction_2( l_gameCommandsFactory:f_SET_MENU_DISPLAYABLE, l_inGameOptionsForm )
            ELSEIF ( JR_Eq( l_command, InGameOptionsForm_jcls():f_DEFAULT ) )
                l_inGameOptionsForm := InGameOptionsFormFactory_jcls():getInstance_0():get_0()
                GameFeatureFormUtil_jcls():getInstance_0():setDefault_1( l_inGameOptionsForm )
            ELSEIF ( JR_Eq( l_command, l_gameCommandsFactory:f_DISPLAY_OPTIONS ) )
                AllBinaryMediaManager_jcls():setMuted_1( .T. )
                ::stopAll_0()
                l_mainFeatureFactory := MainFeatureFactory_jcls():getInstance_0()
                Self:f_isFullScreen := Self:f_features:isFeature_1( l_mainFeatureFactory:f_FULL_SCREEN )
                ResizableListenerHandler_jcls():getInstance_0():fireEvent_1( .T. )
                ::setResized_1( .F. )
                ::commandAction_2( l_gameCommandsFactory:f_SET_MENU_DISPLAYABLE, ::getGameOptionsForm_0() )
            ELSEIF ( JR_Eq( l_command, l_gameCommandsFactory:f_CLOSE_OPTIONS ) )
                ResizableListenerHandler_jcls():getInstance_0():fireEvent_1( .F. )
                ::commandAction_2( l_gameCommandsFactory:f_CLOSE_AND_SHOW_GAME_CANVAS, l_displayable )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Close isFullScreen/change: " )
                l_stringBuffer:appendboolean_1( Self:f_isFullScreen )
                l_stringBuffer:appendboolean_1( Self:f_fullScreenUtil:isScreenChange_1( Self:f_isFullScreen ) )
                l_stringBuffer:append_1( e" isResized: " )
                l_stringBuffer:appendboolean_1( ::isResized_0() )
                PreLogUtil_jcls():put_3( l_stringBuffer:toString_0(), Self, Self:f_COMMAND_ACTION )
                IF ( ::isResized_0() .OR. Self:f_fullScreenUtil:isScreenChange_1( Self:f_isFullScreen ) )
                    ::updateFullScreen_0()
                ENDIF
                AllBinaryMediaManager_jcls():setMuted_1( .F. )
            ELSEIF ( JR_Eq( l_command, l_gameCommandsFactory:f_DISPLAY_LOAD_FORM ) )
                ::pauseAppBackground_1( .F. )
                l_keyValuePersistance := GamePersistanceSingleton_jcls():getInstance_0()
                l_keyValuePersistance:clear_0()
                l_keyValuePersistance:loadAll_1( Self:f_abeClientInformation )
                IF ( JR_Eq( ::getLoadGameForm_0(), CommandForm_jcls():getNullCommandForm_0() ) )
                    l_layerManager := ::createGameLayerManager_0()
                    ::setLoadGameForm_1( LoadGameForm():jinit_LoadGameForm_4( Self, e"Load Game", l_layerManager:getBackgroundBasicColor_0(), l_layerManager:getForegroundBasicColor_0() ) )
                ELSE
                    ::getLoadGameForm_0():update_0()
                ENDIF
                ::commandAction_2( l_gameCommandsFactory:f_SET_MENU_DISPLAYABLE, ::getLoadGameForm_0() )
            ELSEIF ( JR_Eq( l_command, l_gameCommandsFactory:f_LOAD_FILE ) )
                l_loadGameForm := ::getLoadGameForm_0()
                l_index := l_loadGameForm:getSelectedId_0()
                IF ( l_index != JR_I32( - ( 1 ) ) )
                    l_keyValuePersistance := GamePersistanceSingleton_jcls():getInstance_0()
                    ::setStartStateHashtable_1( l_keyValuePersistance:get_1( l_index ) )
                    l_menuListener := ::getLoadGameForm_0()
                    l_menuListener:close_0()
                    PreLogUtil_jcls():put_3( BasicMotionGesturesHandler_jcls():getInstance_0():toString_0(), Self, Self:f_COMMAND_ACTION )
                    ::commandAction_2( l_gameCommandsFactory:f_START_COMMAND, NullCanvas_jcls():f_NULL_CANVAS )
                    PreLogUtil_jcls():put_3( BasicMotionGesturesHandler_jcls():getInstance_0():toString_0(), Self, Self:f_COMMAND_ACTION )
                ENDIF
            ELSEIF ( JR_Eq( l_command, l_gameCommandsFactory:f_DELETE_FILE ) )
                l_loadGameForm := ::getLoadGameForm_0()
                l_index := l_loadGameForm:getSelectedText_0()
                IF ( l_index != JR_I32( - ( 1 ) ) )
                    l_keyValuePersistance := GamePersistanceSingleton_jcls():getInstance_0()
                    l_keyValuePersistance:delete_2( Self:f_abeClientInformation, l_index )
                    l_keyValuePersistance:clear_0()
                    l_keyValuePersistance:loadAllSize_2( Self:f_abeClientInformation, 1 )
                    ::getLoadGameForm_0():update_0()
                ENDIF
            ELSEIF ( JR_Eq( l_command, l_gameCommandsFactory:f_SAVE ) )
                l_keyValuePersistance := GamePersistanceSingleton_jcls():getInstance_0()
                ::pauseAppBackground_1( .F. )
                l_keyValuePersistance:save_2( Self:f_abeClientInformation, ::getCurrentStateHashtable_0() )
                ::unPauseAppBackground_1( .F. )
            ELSEIF ( JR_Eq( l_command, HighScoreUtil_jcls():f_SUBMIT_TEXTBOX_COMMAND ) )
                Self:f_logUtil:putF_3( e"Submitted Score", Self, Self:f_COMMAND_ACTION )
                IF JR_InstanceOf( l_displayable, "HighScoreTextBox" )
                    l_highScoreTextBox := l_displayable
                    l_highScoreTextBox:f_submitted := .T.
                ENDIF
                l_allbinaryGameCanvasRunnableInterface:setHighScoreSubmitted_1( .T. )
                ::commandAction_2( l_gameCommandsFactory:f_CLOSE_AND_SHOW_GAME_CANVAS, l_displayable )
            ELSEIF ( JR_Eq( l_command, l_gameCommandsFactory:f_DISPLAY_ABOUT ) )
                Self:f_aboutCommandProcessor:process_3( Self, l_gameCommandsFactory:f_SET_MENU_DISPLAYABLE, ::getAboutCanvas_0() )
            ELSEIF ( JR_Eq( l_command, l_gameCommandsFactory:f_OPEN_WEB_URL ) )
                Self:f_webCommandProcessor:process_3( Self, l_gameCommandsFactory:f_OPEN_WEB_URL, NullCanvas_jcls():f_NULL_CANVAS )
            ELSEIF ( JR_Eq( l_command, l_gameCommandsFactory:f_TOGGLE_KEYBOARD ) )
                l_virtualKeyboardEventHandler := VirtualKeyboardEventHandler_jcls():getInstance_0()
                l_virtualKeyboardEventHandler:fireEvent_1( l_virtualKeyboardEventHandler:f_SHOW_EVENT )
            ELSEIF ( Self:f_tsUtil:compareTo_2( l_command:getLabel_0(), l_gameCommandsFactory:f_TOGGLE_FULLSCREEN:getLabel_0() ) == 0 )
                l_mainFeatureFactory := MainFeatureFactory_jcls():getInstance_0()
                l_isFullScreen := Self:f_features:isFeature_1( l_mainFeatureFactory:f_FULL_SCREEN )
                IF l_isFullScreen
                    Self:f_features:removeDefault_1( l_mainFeatureFactory:f_FULL_SCREEN )
                ELSE
                    Self:f_features:addDefault_1( l_mainFeatureFactory:f_FULL_SCREEN )
                ENDIF
                ::updateFullScreen_0()
            ENDIF
        RECOVER USING jvcN104704
            IF ValType( jvcN104704 ) != "C"
                jvcN104704 := JR_Caught( jvcN104704 )
                IF JR_InstanceOf( jvcN104704, "Exception" )
                l_e := jvcN104704
            Self:f_logUtil:put_4( StringMaker():jinit_StringMaker_0():append_1( Self:f_commonStrings:f_EXCEPTION_LABEL ):append_1( l_command:getLabel_0() ):toString_0(), Self, Self:f_midletStrings:f_COMMAND_ACTION, l_e )
            IF ( ! JR_Eq( l_command, GameCommandsFactory_jcls():getInstance_0():f_EXIT_COMMAND ) )
                ::exitProgress_1( .F. )
            ENDIF
                ELSE
                    Break( jvcN104704 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD updateFullScreen_0() CLASS GameMidlet
   LOCAL l_mainFeatureFactory, l_isFullScreen, l_displayable, l_canvas
        l_mainFeatureFactory := MainFeatureFactory_jcls():getInstance_0()
        l_isFullScreen := Self:f_features:isFeature_1( l_mainFeatureFactory:f_FULL_SCREEN )
        l_displayable := ::getDisplay_0():getCurrent_0()
        IF JR_InstanceOf( l_displayable, "Canvas" )
            l_canvas := l_displayable
            l_canvas:setFullScreenMode_1( l_isFullScreen )
        ENDIF
    RETURN NIL

    
METHOD onEvent_1(l_eventObject) CLASS GameMidlet
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD getInputMappingInstructionsCanvas_0() CLASS GameMidlet
        RETURN GameInputMappingInstructionsCanvas():jinit_GameInputMappingInstructionsCanvas_2( Self, ::createGameLayerManager_0() )

    
METHOD getInputMappingCanvas_0() CLASS GameMidlet
        RETURN GameInputMappingCanvas():jinit_GameInputMappingCanvas_4( Self:f_abeClientInformation, Self, ::createGameLayerManager_0(), ::getHelpPaintable_0() )

    
METHOD getAboutCanvas_0() CLASS GameMidlet
        RETURN BasicPaintablesCanvas():jinit_BasicPaintablesCanvas_4( Self, CanvasStrings_jcls():getInstance_0():f_ABOUT, ::createGameLayerManager_0(), AboutPaintableFactory_jcls():getInstance_0():f_paintableArray )

    
METHOD getHelpPaintable_0() CLASS GameMidlet
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD createHighScoresCanvas_0() CLASS GameMidlet
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD startGameCanvasRunnableInterface_0() CLASS GameMidlet
   LOCAL l_threadFactoryUtil
        l_threadFactoryUtil := ThreadFactoryUtil_jcls():getInstance_0()
        Self:f_thread := l_threadFactoryUtil:getInstanceGameCanvasRunnable_1( Self:f_allbinaryGameCanvasRunnableInterface )
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Thread Priority: " ):appendint_1( Self:f_thread:getPriority_0() ):toString_0(), Self, e"startGameCanvasRunnableInterface" )
        Self:f_allbinaryGameCanvasRunnableInterface:setThread_1( Self:f_thread )
        l_threadFactoryUtil:start_1( Self:f_thread )
    RETURN NIL

    
METHOD stopGameCanvasRunnableInterface_0() CLASS GameMidlet
   LOCAL l_gameCanvasRunnableInterface, l_progressCanvas
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_gameStrings:f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE )
        GameNotificationEventHandler_jcls():getInstance_0():removeAllListeners_0()
        ColorChangeEventHandler_jcls():getInstance_0():removeAllListeners_0()
        GameEventHandlerUtil_jcls():removeAllListeners_0()
        l_gameCanvasRunnableInterface := Self:f_allbinaryGameCanvasRunnableInterface
        IF ( ! JR_Eq( l_gameCanvasRunnableInterface, NullGameCanvasRunnable_jcls():f_NULL_GAME_CANVAS_RUNNABLE ) )
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Set Running False: " ):append_1( l_gameCanvasRunnableInterface:toString_0() ):toString_0(), Self, Self:f_gameStrings:f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE )
            l_gameCanvasRunnableInterface:setRunning_1( .F. )
        ELSE
            Self:f_logUtil:putF_3( e"StopGame - Could Not Stop", Self, Self:f_gameStrings:f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE )
        ENDIF
        ThreadUtil_jcls():getInstance_0():join_1( Self:f_thread )
        l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
        IF Self:f_features:isFeature_1( MainFeatureFactory_jcls():getInstance_0():f_LOAD_ALL )
            l_progressCanvas:addNormalPortion_2( 50, e"Stopped Game Runnable" )
        ELSE
            l_progressCanvas:addNormalPortion_2( 50, e"Stopped Main Runnable" )
        ENDIF
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_END, Self, Self:f_gameStrings:f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE )
    RETURN NIL

    
METHOD getGameCanvasRunnableInterface_0() CLASS GameMidlet
        RETURN Self:f_allbinaryGameCanvasRunnableInterface

    
METHOD setGameCanvasRunnableInterface_1(l_gameCanvasRunnableInterface) CLASS GameMidlet
        Self:f_allbinaryGameCanvasRunnableInterface := l_gameCanvasRunnableInterface
    RETURN NIL

    
METHOD createGameLayerManager_0() CLASS GameMidlet
   LOCAL l_gameInfo
        l_gameInfo := GameInfo():jinit_GameInfo_5( GameTypeFactory_jcls():getInstance_0():f_SINGLE_PLAYER, GameMode_jcls():f_SERVER, PlayerTypesFactory_jcls():getInstance_0():f_PLAYER_TYPE_ONE, 1, 1 )
        RETURN AllBinaryGameLayerManager():jinit_AllBinaryGameLayerManager_3( Self:f_basicColorFactory:f_BLACK, Self:f_basicColorFactory:f_WHITE, l_gameInfo )

    
METHOD getGameOptionsForm_0() CLASS GameMidlet
   LOCAL l_layerManager
        l_layerManager := ::createGameLayerManager_0()
        RETURN GameOptionsFormFactory_jcls():getInstance_0():init_4( Self, e"Game Options", l_layerManager:getBackgroundBasicColor_0(), l_layerManager:getForegroundBasicColor_0() )

    
METHOD save_0() CLASS GameMidlet
   LOCAL l_hashtable
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_SAVE )
        l_hashtable := ::getCurrentStateHashtable_0()
        GamePersistanceSingleton_jcls():getInstance_0():save_2( Self:f_abeClientInformation, l_hashtable )
    RETURN NIL

    
METHOD getCurrentStateHashtable_0() CLASS GameMidlet
   LOCAL l_hashtable, l_currentHashtable, l_enumeration, l_key
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"getCurrentStateHashtable" )
        l_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
        IF ( ! JR_Eq( Self:f_allbinaryGameCanvasRunnableInterface, NullGameCanvasRunnable_jcls():f_NULL_GAME_CANVAS_RUNNABLE ) )
            l_currentHashtable := Self:f_allbinaryGameCanvasRunnableInterface:getCurrentStateHashtable_0()
            l_enumeration := l_currentHashtable:keys_0()
            l_key := NIL
            DO WHILE Self:f_enumerationUtil:hasMoreElements_1( l_enumeration )
                l_key := Self:f_enumerationUtil:nextElement_1( l_enumeration )
                l_hashtable:put_2( l_key, l_currentHashtable:get_1( l_key ) )
            ENDDO
        ENDIF
        RETURN l_hashtable

    
METHOD setLoadGameForm_1(l_loadGameForm) CLASS GameMidlet
        Self:f_loadGameForm := l_loadGameForm
    RETURN NIL

    
METHOD getLoadGameForm_0() CLASS GameMidlet
        RETURN Self:f_loadGameForm

    
METHOD setResized_1(l_resized) CLASS GameMidlet
        Self:f_resized := l_resized
    RETURN NIL

    
METHOD isResized_0() CLASS GameMidlet
        RETURN Self:f_resized

    
METHOD isDemoLoading_0() CLASS GameMidlet
   LOCAL l_displayable, l_demoCanvas
        IF Self:f_startedBefore
            RETURN .F.
        ENDIF
        l_displayable := ::getDisplay_0():getCurrent_0()
        IF JR_InstanceOf( l_displayable, "DemoCanvas" )
            l_demoCanvas := l_displayable
            IF l_demoCanvas:isDemoLoading_0()
                RETURN .T.
            ENDIF
        ENDIF
        RETURN .F.



