// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS DemoCanvas INHERIT RunnableCanvas
   VAR f_basicColorFactory
   VAR f_myCommandsFactory
   VAR f_gameAdStateFactory
   VAR f_gameInputStrings
   VAR f_gameStateFactory
   VAR f_threadFactoryUtil
   VAR f_formUtil
   VAR f_fullscreenPaintable
   VAR f_basicGameDemoPaintable
   VAR f_specialAnimationInterface
   VAR f_paintedSpecialAnimationInterface
   VAR f_fullScreenUtil
   VAR f_gameCanvas
   VAR f_highScoresHelper
   VAR f_realHighScoresPaintable
   VAR f_highScoresPaintable
   VAR f_state INIT 0
   VAR f_canvasThread
   VAR f_timeDelayHelper
   VAR f_basicColor
   VAR f_abeClientInformation
   VAR f_highScoresFactoryInterface
   VAR f_menuInputProcessor
   VAR f_menuForm
   VAR f_gameInitializationInterfaceFac_4b5f18ab78
   VAR f_initialized INIT .F.
   VAR f_demoGameRunnable
   VAR f_defaultPaintableInterface
   VAR f_paintableInterface
   VAR f_overlayPaintable
   VAR f_progressPaintable
   VAR f_tempWait INIT 0
   VAR f_inputToGameKeyMapping
   VAR f_gameRunnable
   VAR f_isSingleKeyRepeatableProcessing INIT .F.
   VAR f_NONE
   VAR f_gameKeyEventFactory
   VAR f_lastKeyNotMapped INIT 0
   VAR f_SET_STATE
   VAR f_baseGameStatistics
   METHOD initFields_DemoCanvas()
   METHOD jifaces()
   METHOD jinit_DemoCanvas_7(l_abeClientInformation, l_commandListener, l_highScoresFactoryInterface, l_paintable, l_overlayPaintable, l_gameInitializationInterfaceFac_58fedd3a7e, l_isContinue)
   METHOD onEvent_1(l_eventObject)
   METHOD onDisplayChangeEvent_1(l_displayChangeEvent)
   METHOD getCustomCommands_0()
   METHOD initCommands_1(l_cmdListener)
   METHOD initPostPaint_0()
   METHOD mediaInit_0()
   METHOD itemStateChanged_1(l_item)
   METHOD initMenu_0()
   METHOD open_0()
   METHOD close_0()
   METHOD getSourceId_0()
   METHOD keyPressed_1(l_keyCode)
   METHOD keyReleased_1(l_keyCode)
   METHOD keyRepeated_1(l_keyCode)
   METHOD keyPressedByDevice_2(l_keyCode, l_deviceId)
   METHOD keyReleasedByDevice_2(l_keyCode, l_deviceId)
   METHOD keyRepeatedByDevice_2(l_keyCode, l_deviceId)
   METHOD addGameKeyEvent_2(l_keyCode, l_repeated)
   METHOD removeGameKeyEvent_2(l_keyCode, l_repeated)
   METHOD pause_0()
   METHOD unPause_0()
   METHOD isPausable_0()
   METHOD isGameOver_0()
   METHOD setLoadStateHashtable_1(l_hashtable)
   METHOD getLoadStateHashtable_0()
   METHOD getCurrentStateHashtable_0()
   METHOD setHighScoreSubmitted_1(l_isNotUsed)
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
   METHOD processGameOver_0()
   METHOD demoStateChange_0()
   METHOD updateDemoState_0()
   METHOD getNextRandom_0()
   METHOD createGameLayerManager_1(l_randomValue)
   METHOD createRunnable_1(l_randomLevel)
   METHOD create_0()
   METHOD start_0()
   METHOD preDemoProcess_0()
   METHOD process_0()
   METHOD startDemoGame_0()
   METHOD stopGameDemo_0()
   METHOD showGamePaintable_0()
   METHOD isReadyForStateChange_0()
   METHOD processGame_0()
   METHOD run_0()
   METHOD run3_0()
   METHOD setRunning_1(l_running)
   METHOD end_0()
   METHOD setGameState_1(l_gameState)
   METHOD getGameState_0()
   METHOD getGameCanvasRunnableInterface_0()
   METHOD isDemoLoading_0()
   METHOD getState_0()
   METHOD setState_1(l_state)
   METHOD isHighScoreSubmitted_0()
   METHOD getRealHighScoresPaintable_0()
   METHOD setSpecialAnimationInterface_1(l_specialAnimationInterface)
   METHOD getSpecialAnimationInterface_0()
   METHOD setPaintableInterface_1(l_paintableInterface)
   METHOD getPaintableInterface_0()
   METHOD setDefaultPaintableInterface_1(l_defaultPaintableInterface)
   METHOD getDefaultPaintableInterface_0()
   METHOD getHighScoresFactoryInterface_0()
   METHOD setMenuInputProcessor_1(l_menuInputProcessor)
   METHOD getMenuInputProcessor_0()
   METHOD getMenuForm_0()
   METHOD setMenuForm_1(l_menuForm)
   METHOD isInitialized_0()
   METHOD getOverlayPaintable_0()
   METHOD setBasicGameDemoPaintable_1(l_basicGameDemoPaintable)
   METHOD getBasicGameDemoPaintable_0()
   METHOD setTempWait_1(l_tempWait)
   METHOD getTempWait_0()
   METHOD isSingleThread_0()
   METHOD isRunningInAnotherThread_0()
   METHOD getGameInitializationInterfaceFa_cece3ad5f6()
   METHOD getType_0()
   METHOD getTitle_0()
   METHOD isPaused_0()
ENDCLASS

CREATE CLASS DemoCanvas_jstatics
   VAR f_id INIT 0
   VAR f_BOT_GAME_STATS INIT e"Bot Game Statistics: "
   VAR f_TYPE INIT 3
   METHOD jclinit()
ENDCLASS

FUNCTION DemoCanvas_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DemoCanvas_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DemoCanvas_jstatics
   RETURN Self

METHOD initFields_DemoCanvas() CLASS DemoCanvas
   DemoCanvas_jcls()
    ::f_basicColorFactory := BasicColorFactory_jcls():getInstance_0()
    ::f_myCommandsFactory := MyCommandsFactory_jcls():getInstance_0()
    ::f_gameAdStateFactory := GameAdStateFactory_jcls():getInstance_0()
    ::f_gameInputStrings := GameInputStrings_jcls():getInstance_0()
    ::f_gameStateFactory := GameStateFactory_jcls():getInstance_0()
    ::f_threadFactoryUtil := ThreadFactoryUtil_jcls():getInstance_0()
    ::f_formUtil := FormUtil_jcls():getInstance_0()
    ::f_fullscreenPaintable := FullScreenPaintableFactory_jcls():getInstance_0():f_paintable
    ::f_basicGameDemoPaintable := StatePaintableFactory_jcls():getInstance_0()
    ::f_specialAnimationInterface := SpecialAnimation_jcls():getInstance_0()
    ::f_paintedSpecialAnimationInterface := SpecialAnimation_jcls():getInstance_0()
    ::f_fullScreenUtil := FullScreenUtil_jcls():getInstance_0()
    ::f_gameCanvas := NullGameCanvas_jcls():getInstance_0()
    ::f_highScoresHelper := HighScoresHelper():jinit_HighScoresHelper_0()
    ::f_realHighScoresPaintable := HighScoresPaintable():jinit_HighScoresPaintable_0()
    ::f_highScoresPaintable := NullPaintable_jcls():getInstance_0()
    ::f_state := 0
    ::f_canvasThread := NullThread_jcls():f_NULL_THREAD
    ::f_timeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 6000 )
    ::f_basicColor := Self:f_basicColorFactory:f_RED
    ::f_menuInputProcessor := NoMenuInputProcessor_jcls():getInstance_0()
    ::f_menuForm := ScrollSelectionForm_jcls():getNullScrollSelectionForm_0()
    ::f_defaultPaintableInterface := NullPaintable_jcls():getInstance_0()
    ::f_paintableInterface := NullPaintable_jcls():getInstance_0()
    ::f_progressPaintable := ProgressCanvasFactory_jcls():getLazyInstance_0()
    ::f_tempWait := NullWaitGameRunnable_jcls():getInstance_0():f_WAIT
    ::f_inputToGameKeyMapping := PlatformInputMappingFactory_jcls():getInstance_0():getPersistentInputMappingInstance_0():getInputMapping_0()
    ::f_gameRunnable := NullWaitGameRunnable_jcls():getInstance_0()
    ::f_isSingleKeyRepeatableProcessing := Features_jcls():getInstance_0():isFeature_1( InputFeatureFactory_jcls():getInstance_0():f_SINGLE_KEY_REPEAT_PRESS )
    ::f_NONE := GameKeyFactory_jcls():getInstance_0():f_NONE
    ::f_gameKeyEventFactory := GameKeyEventFactory_jcls():getInstance_0()
    ::f_lastKeyNotMapped := JR_I32( - ( 1 ) )
    ::f_SET_STATE := e"setState"
    ::f_baseGameStatistics := GameStatisticsFactory_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS DemoCanvas
   RETURN " GameCanvasRunnableInterface MenuListener DisplayChangeEventListener DemoPaintableInterface " + ::RunnableCanvas:jifaces()

    
METHOD jinit_DemoCanvas_7(l_abeClientInformation, l_commandListener, l_highScoresFactoryInterface, l_paintable, l_overlayPaintable, l_gameInitializationInterfaceFac_58fedd3a7e, l_isContinue) CLASS DemoCanvas
        ::RunnableCanvas:jinit_RunnableCanvas_3( l_commandListener, CurrentDisplayableFactory_jcls():getInstance_0():f_DEFAULT_CHILD_NAME_LIST, .T. )
        ::initFields_DemoCanvas()
        Self:f_abeClientInformation := l_abeClientInformation
        ::setWait_1( NullWaitGameRunnable_jcls():getInstance_0():f_WAIT )
        Self:f_gameInitializationInterfaceFac_4b5f18ab78 := l_gameInitializationInterfaceFac_58fedd3a7e
        GameInitializationUtil_jcls():getInstance_0():initDemo_3( l_abeClientInformation, Self, l_gameInitializationInterfaceFac_58fedd3a7e )
        ResizableListenerHandler_jcls():getInstance_0():fireEvent_1( .F. )
        Self:f_overlayPaintable := l_overlayPaintable
        Self:f_highScoresFactoryInterface := l_highScoresFactoryInterface
        ::setDefaultPaintableInterface_1( l_paintable )
        ::setPaintableInterface_1( ::getDefaultPaintableInterface_0() )
        IF l_isContinue
            ::addCommand_1( GameCommandsFactory_jcls():getInstance_0():f_CONTINUE_COMMAND )
        ENDIF
        IF ChangedGameFeatureListener_jcls():getInstance_0():isChangedFeature_1( GameFeatureFactory_jcls():getInstance_0():f_SOUND )
            ::mediaInit_0()
        ENDIF
        Self:f_demoGameRunnable := DemoGameStartupRunnable():jinit_DemoGameStartupRunnable_1( Self )
        DisplayChangeEventHandler_jcls():getInstance_0():addListenerInterface_1( Self )
   RETURN Self

    
METHOD onEvent_1(l_eventObject) CLASS DemoCanvas
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onDisplayChangeEvent_1(l_displayChangeEvent) CLASS DemoCanvas
   LOCAL l_scrollSelectionForm, l_formType, l_rectangle, jvcN104494, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_commonLabels:f_START_LABEL ):append_1( Self:f_displayInfo:toString_0() ):toString_0(), Self, Self:f_canvasStrings:f_ON_DISPLAY_CHANGE_EVENT )
            l_scrollSelectionForm := ::getMenuForm_0()
            IF ( l_scrollSelectionForm != NIL )
                l_formType := FormTypeFactory_jcls():getInstance_0():getFormType_0()
                l_rectangle := Self:f_formUtil:createFormRectangle_0()
                l_scrollSelectionForm:init_2( l_rectangle, l_formType )
            ENDIF
            Self:f_overlayPaintable:init_0()
        RECOVER USING jvcN104494
            IF ValType( jvcN104494 ) != "C"
                jvcN104494 := JR_Caught( jvcN104494 )
                IF JR_InstanceOf( jvcN104494, "Exception" )
                l_e := jvcN104494
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_canvasStrings:f_ON_DISPLAY_CHANGE_EVENT, l_e )
                ELSE
                    Break( jvcN104494 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getCustomCommands_0() CLASS DemoCanvas
   LOCAL l_gameCommandsFactory, l_commandArray, l_commandList, l_inApplicationPurchaseFactory, l_list, l_isOverScan, jvcN105525, l_e
        l_gameCommandsFactory := GameCommandsFactory_jcls():getInstance_0()
        IF J2MEUtil_jcls():isHTML_0()
            l_commandArray := { l_gameCommandsFactory:f_START_COMMAND, HighScoreCommands_jcls():getInstance_0():f_DISPLAY, GameInputMappingCanvas_jcls():f_DISPLAY, l_gameCommandsFactory:f_DISPLAY_ABOUT }
            RETURN l_commandArray
        ELSE
            l_commandList := BasicArrayListD():jinit_BasicArrayListD_0()
            l_commandList:add_1( l_gameCommandsFactory:f_START_COMMAND )
            l_inApplicationPurchaseFactory := InApplicationPurchaseFactory_jcls():getInstance_0()
            IF l_inApplicationPurchaseFactory:isEnabled_0()
                l_list := LockableFeatureFactory_jcls():getInstance_0():getList_0()
                IF ( ( l_list:size_0() > 0 ) .AND. ( ! l_inApplicationPurchaseFactory:isPurchased_1( l_list:get_1( 0 ) ) ) )
                    l_commandList:add_1( l_gameCommandsFactory:f_BUY_COMMAND )
                ENDIF
            ENDIF
            l_commandList:add_1( HighScoreCommands_jcls():getInstance_0():f_DISPLAY )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_isOverScan := OperatingSystemFactory_jcls():getInstance_0():getOperatingSystemInstance_0():isOverScan_0()
                IF SWTUtil_jcls():f_isSWT
                    l_commandList:add_1( GameInputMappingCanvas_jcls():f_DISPLAY )
                ELSEIF ( ! l_isOverScan )
                    l_commandList:add_1( l_gameCommandsFactory:f_DISPLAY_OPTIONS )
                    l_commandList:add_1( l_gameCommandsFactory:f_DISPLAY_LOAD_FORM )
                    l_commandList:add_1( GameInputMappingCanvas_jcls():f_DISPLAY )
                ENDIF
            RECOVER USING jvcN105525
                IF ValType( jvcN105525 ) != "C"
                    jvcN105525 := JR_Caught( jvcN105525 )
                    IF JR_InstanceOf( jvcN105525, "Exception" )
                    l_e := jvcN105525
                    ELSE
                        Break( jvcN105525 )
                    ENDIF
                ENDIF
            END SEQUENCE
            l_commandList:add_1( l_gameCommandsFactory:f_DISPLAY_ABOUT )
            l_commandArray := l_commandList:toArray_0()
            RETURN l_commandArray
        ENDIF
    RETURN NIL

    
METHOD initCommands_1(l_cmdListener) CLASS DemoCanvas
   LOCAL l_commandArray, l_size, l_index, jvforN106233
        ::removeAllCommands_0()
        l_commandArray := ::getCustomCommands_0()
        l_size := Len( l_commandArray )
        l_index := 0
        jvforN106233 := .T.
        DO WHILE IIF( jvforN106233, ( jvforN106233 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            ::addCommand_1( l_commandArray[ l_index + 1 ] )
        ENDDO
        CustomGameMenuUtil_jcls():add_1( Self )
        ::setCommandListener_1( l_cmdListener )
    RETURN NIL

    
METHOD initPostPaint_0() CLASS DemoCanvas
    RETURN NIL

    
METHOD mediaInit_0() CLASS DemoCanvas
        AllBinaryMediaManager_jcls():init_1( EarlySoundsFactory_jcls():getInstance_0() )
    RETURN NIL

    
METHOD itemStateChanged_1(l_item) CLASS DemoCanvas
        ForcedLogUtil_jcls():log_2( Self:f_commonStrings:f_NOT_IMPLEMENTED, Self )
    RETURN NIL

    
METHOD initMenu_0() CLASS DemoCanvas
   LOCAL l_commandTextItemArrayFactory, l_items, l_formType, l_rectangle, l_scrollSelectionForm, l_formType2, l_rectangle2
        ::close_0()
        l_commandTextItemArrayFactory := DemoLimitedCommandTextItemArrayFactory_jcls():getInstance_0():getCommandTextItemArrayFactory_0()
        l_items := l_commandTextItemArrayFactory:getInstance_3( ::getCommandStack_0(), Self:f_basicColorFactory:f_BLACK, Self:f_basicColorFactory:f_WHITE )
        l_formType := FormTypeFactory_jcls():getInstance_0():getFormType_0()
        l_rectangle := Self:f_formUtil:createFormRectangle_0()
        PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_commonLabels:f_START_LABEL ):append_1( Self:f_displayInfo:toString_0() ):toString_0(), Self, e"initMenu" )
        l_scrollSelectionForm := CommandCurrentSelectionFormFactory_jcls():getInstance_8( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, l_items, l_rectangle, l_formType, 15, .T., Self:f_basicColorFactory:f_BLACK, Self:f_basicColorFactory:f_WHITE )
        ::setMenuForm_1( l_scrollSelectionForm )
        l_formType2 := FormTypeFactory_jcls():getInstance_0():getFormType_0()
        l_rectangle2 := Self:f_formUtil:createFormRectangle_0()
        l_scrollSelectionForm:init_2( l_rectangle2, l_formType2 )
        IF ( ! JR_Eq( ::getMenuForm_0(), ScrollSelectionFormNoneFactory_jcls():getInstance_0() ) )
            ::setMenuInputProcessor_1( CommandFormInputProcessor():jinit_CommandFormInputProcessor_4( BasicArrayListD():jinit_BasicArrayListD_0(), JR_I32( - ( 1 ) ), Self, ::getMenuForm_0() ) )
        ENDIF
        ::open_0()
    RETURN NIL

    
METHOD open_0() CLASS DemoCanvas
        BasicMotionGesturesHandler_jcls():getInstance_0():addListenerInterface_1( ::getMenuInputProcessor_0() )
        GameKeyEventHandler_jcls():getInstance_0():addListener_1( ::getMenuInputProcessor_0() )
    RETURN NIL

    
METHOD close_0() CLASS DemoCanvas
        BasicMotionGesturesHandler_jcls():getInstance_0():removeListener_1( ::getMenuInputProcessor_0() )
        GameKeyEventHandler_jcls():getInstance_0():removeListener_1( ::getMenuInputProcessor_0() )
    RETURN NIL

    
METHOD getSourceId_0() CLASS DemoCanvas
        RETURN DemoCanvas_jcls():f_id

    
METHOD keyPressed_1(l_keyCode) CLASS DemoCanvas
        ::keyPressedByDevice_2( l_keyCode, 0 )
    RETURN NIL

    
METHOD keyReleased_1(l_keyCode) CLASS DemoCanvas
        ::keyReleasedByDevice_2( l_keyCode, 0 )
    RETURN NIL

    
METHOD keyRepeated_1(l_keyCode) CLASS DemoCanvas
        ::keyRepeatedByDevice_2( l_keyCode, 0 )
    RETURN NIL

    
METHOD keyPressedByDevice_2(l_keyCode, l_deviceId) CLASS DemoCanvas
        ::addGameKeyEvent_2( l_keyCode, .F. )
    RETURN NIL

    
METHOD keyReleasedByDevice_2(l_keyCode, l_deviceId) CLASS DemoCanvas
        ::removeGameKeyEvent_2( l_keyCode, .F. )
    RETURN NIL

    
METHOD keyRepeatedByDevice_2(l_keyCode, l_deviceId) CLASS DemoCanvas
        IF Self:f_isSingleKeyRepeatableProcessing
            ::addGameKeyEvent_2( l_keyCode, .T. )
        ENDIF
    RETURN NIL

    
METHOD addGameKeyEvent_2(l_keyCode, l_repeated) CLASS DemoCanvas
   LOCAL l_gameKey, l_gameKeyEvent, jvcN108712, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_gameKey := Self:f_inputToGameKeyMapping:getInstanceForCanvas_2( Self, l_keyCode )
            IF ( ! JR_Eq( l_gameKey, Self:f_NONE ) )
                l_gameKeyEvent := Self:f_gameKeyEventFactory:getInstanceForInput_2( Self, l_gameKey )
                DownGameKeyEventHandler_jcls():getInstance_0():fireEvent_1( l_gameKeyEvent )
            ELSE
                IF ( Self:f_lastKeyNotMapped != l_keyCode )
                    Self:f_lastKeyNotMapped := l_keyCode
                    Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_gameInputStrings:f_NO_KEY ):appendint_1( l_keyCode ):toString_0(), Self, Self:f_gameInputStrings:f_ADD_KEY_EVENT )
                ENDIF
            ENDIF
        RECOVER USING jvcN108712
            IF ValType( jvcN108712 ) != "C"
                jvcN108712 := JR_Caught( jvcN108712 )
                IF JR_InstanceOf( jvcN108712, "Exception" )
                l_e := jvcN108712
            Self:f_logUtil:put_4( e"Key Event Error", Self, Self:f_gameInputStrings:f_ADD_KEY_EVENT, l_e )
                ELSE
                    Break( jvcN108712 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD removeGameKeyEvent_2(l_keyCode, l_repeated) CLASS DemoCanvas
   LOCAL l_gameKey, l_gameKeyEvent, jvcN109262, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_gameKey := Self:f_inputToGameKeyMapping:getInstanceForCanvas_2( Self, l_keyCode )
            IF ( ! JR_Eq( l_gameKey, Self:f_NONE ) )
                l_gameKeyEvent := Self:f_gameKeyEventFactory:getInstanceForInput_2( Self, l_gameKey )
                UpGameKeyEventHandler_jcls():getInstance_0():fireEvent_1( l_gameKeyEvent )
            ELSE
                Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_gameInputStrings:f_NO_KEY ):appendint_1( l_keyCode ):toString_0(), Self, Self:f_gameInputStrings:f_REMOVE_KEY_EVENT )
            ENDIF
        RECOVER USING jvcN109262
            IF ValType( jvcN109262 ) != "C"
                jvcN109262 := JR_Caught( jvcN109262 )
                IF JR_InstanceOf( jvcN109262, "Exception" )
                l_e := jvcN109262
            Self:f_logUtil:put_4( e"Key Event Error", Self, Self:f_gameInputStrings:f_REMOVE_KEY_EVENT, l_e )
                ELSE
                    Break( jvcN109262 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD pause_0() CLASS DemoCanvas
        ::close_0()
        ::setPaused_1( .T. )
        Self:f_gameRunnable := NullWaitGameRunnable_jcls():getInstance_0()
        Self:f_gameCanvas:pause_0()
    RETURN NIL

    
METHOD unPause_0() CLASS DemoCanvas
        ::open_0()
        Self:f_gameCanvas:unPause_0()
        Self:f_gameRunnable := Self:f_gameCanvas:f_gameRunnable
        ::setPaused_1( .F. )
    RETURN NIL

    
METHOD isPausable_0() CLASS DemoCanvas
        IF ( JR_Eq( CurrentDisplayableFactory_jcls():getInstance_0():getUsedRunnable_0(), NullWaitGameRunnable_jcls():getInstance_0() ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD isGameOver_0() CLASS DemoCanvas
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ):append_1( e" since not a game" ):toString_0(), Self, e"isGameOver" )
        RETURN .F.

    
METHOD setLoadStateHashtable_1(l_hashtable) CLASS DemoCanvas
        Self:f_logUtil:putF_3( e"Trying to continue a demo lol - only continue a game canvas not the demo", Self, e"setLoadStateHashtable" )
    RETURN NIL

    
METHOD getLoadStateHashtable_0() CLASS DemoCanvas
        Self:f_logUtil:putF_3( e"Trying to continue a demo lol - only continue a game canvas not the demo", Self, e"getLoadStateHashtable" )
        RETURN Self:f_stdUtil:f_NULL_TABLE

    
METHOD getCurrentStateHashtable_0() CLASS DemoCanvas
        Self:f_logUtil:putF_3( e"Trying to save the AI lol", Self, e"getCurrentStateHashtable" )
        RETURN Self:f_stdUtil:f_NULL_TABLE

    
METHOD setHighScoreSubmitted_1(l_isNotUsed) CLASS DemoCanvas
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS DemoCanvas
        Self:f_paintableInterface:paint_1( l_graphics )
        Self:f_paintedSpecialAnimationInterface:paintXY_3( l_graphics, 0, 0 )
        Self:f_highScoresPaintable:paint_1( l_graphics )
        ::getBasicGameDemoPaintable_0():paint_1( l_graphics )
        Self:f_overlayPaintable:paint_1( l_graphics )
        Self:f_fullscreenPaintable:paint_1( l_graphics )
        Self:f_progressPaintable:paint_1( l_graphics )
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS DemoCanvas
        Self:f_paintableInterface:paintThreed_1( l_graphics )
        Self:f_paintedSpecialAnimationInterface:paintThreedXYZ_4( l_graphics, 0, 0, 0 )
    RETURN NIL

    
METHOD processGameOver_0() CLASS DemoCanvas
        Self:f_logUtil:putF_3( e"Not Implemented since not a game", Self, e"setGameOver" )
    RETURN NIL

    
METHOD demoStateChange_0() CLASS DemoCanvas
   LOCAL l_newState, l_highScores
        l_newState := JR_I32( Self:f_state + 1 )
        IF ( l_newState > 2 )
            l_newState := 0
        ELSEIF ( l_newState == 2 )
            IF ( ! Self:f_highScoresHelper:isAnyHighScores_0() )
                l_newState := 0
            ELSE
                l_highScores := Self:f_highScoresHelper:getNextHighScores_0()
                IF ( JR_Eq( l_highScores, NullHighScoresSingletonFactory_jcls():getInstance_0() ) )
                    l_newState := 0
                ELSE
                    ::getRealHighScoresPaintable_0():setHighScores_1( l_highScores )
                ENDIF
            ENDIF
        ENDIF
        ::setState_1( l_newState )
        ::updateDemoState_0()
    RETURN NIL

    
METHOD updateDemoState_0() CLASS DemoCanvas
   LOCAL l_gameAdState
        PreLogUtil_jcls():put_3( SmallIntegerSingletonFactory_jcls():getInstance_0():createInstance_1( Self:f_state ):toString_0(), Self, Self:f_SET_STATE )
        ::getBasicGameDemoPaintable_0():setState_1( Self:f_state )
        IF ( Self:f_state == 0 )
            Self:f_highScoresPaintable := NullPaintable_jcls():getInstance_0()
            Self:f_paintedSpecialAnimationInterface := ::getSpecialAnimationInterface_0()
            IF ( ( ! Self:f_demoGameRunnable:isRunning_0() ) .AND. Self:f_gameCanvas:isInitialized_0() )
                ::getSpecialAnimationInterface_0():reset_0()
            ENDIF
        ELSEIF ( Self:f_state == 1 )
            Self:f_paintedSpecialAnimationInterface := SpecialAnimation_jcls():getInstance_0()
        ELSEIF ( Self:f_state == 2 )
            Self:f_highScoresPaintable := ::getRealHighScoresPaintable_0()
        ENDIF
        l_gameAdState := Self:f_gameAdStateFactory:getCurrentInstance_0()
        l_gameAdState:processPageAdState_0()
    RETURN NIL

    
METHOD getNextRandom_0() CLASS DemoCanvas
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD createGameLayerManager_1(l_randomValue) CLASS DemoCanvas
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD createRunnable_1(l_randomLevel) CLASS DemoCanvas
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD create_0() CLASS DemoCanvas
   LOCAL l_randomLevel, l_gameInfo
        PreLogUtil_jcls():put_3( Self:f_commonStrings:f_START, Self, e"create" )
        Self:f_highScoresPaintable := NullPaintable_jcls():getInstance_0()
        l_randomLevel := ::getNextRandom_0()
        Self:f_gameCanvas := ::createRunnable_1( l_randomLevel )
        Self:f_basicColor := Self:f_gameCanvas:getLayerManager_0():getForegroundBasicColor_0()
        ::getRealHighScoresPaintable_0():setBasicColorP_1( Self:f_basicColor )
        Self:f_gameCanvas:setGameCanvasStartListener_1( Self )
        l_gameInfo := Self:f_gameCanvas:getLayerManager_0():getGameInfo_0()
        ::getHighScoresFactoryInterface_0():fetchHighScores_2( l_gameInfo, Self:f_highScoresHelper )
    RETURN NIL

    
METHOD start_0() CLASS DemoCanvas
   LOCAL l_gameCanvas
        l_gameCanvas := Self:f_gameCanvas
        PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( e"Game Thread in DemoCanvas: " ):append_1( Self:f_stringUtil:toString_1( l_gameCanvas ) ):toString_0(), Self, Self:f_commonStrings:f_START )
        Self:f_canvasThread := Self:f_threadFactoryUtil:getInstanceGameCanvasRunnable_1( l_gameCanvas )
        Self:f_gameCanvas:setThread_1( Self:f_canvasThread )
        Self:f_threadFactoryUtil:start_1( Self:f_canvasThread )
        IF ( ::getWait_0() == NullWaitGameRunnable_jcls():getInstance_0():f_WAIT )
            ::setWait_1( ::getTempWait_0() )
        ENDIF
    RETURN NIL

    
METHOD preDemoProcess_0() CLASS DemoCanvas
        IF ( ( ! Self:f_gameCanvas:isInitialized_0() ) .OR. ( JR_Eq( Self:f_gameCanvas:getTitle_0(), NullGameCanvas_jcls():f_NO_GAME ) ) )
            IF AllBinaryMediaManager_jcls():update_0()
                IF ( ! PrimaryPlayerQueueFactory_jcls():getInstance_0():process_0() )
                    SecondaryPlayerQueueFactory_jcls():getInstance_0():process_0()
                ENDIF
            ENDIF
        ENDIF
        Self:f_overlayPaintable:update_0()
    RETURN NIL

    
METHOD process_0() CLASS DemoCanvas
   LOCAL l_indexedAnimationBehavior, l_demoGameMidlet, l_randomLevel, l_gameInfo, l_thread
        ::RunnableCanvas:process_0()
        ::getMenuInputProcessor_0():processInputList_0()
        ::preDemoProcess_0()
        IF ( Self:f_state == 0 )
            l_indexedAnimationBehavior := (::getSpecialAnimationInterface_0():getAnimationBehavior_0())
            IF ( l_indexedAnimationBehavior:f_loopIndex < 1 )
                Self:f_timeDelayHelper:setStartTimeTNT_0()
            ENDIF
            l_demoGameMidlet := ::getCustomCommandListener_0()
            IF ( ( ! JR_Eq( Self:f_gameCanvas, NullGameCanvas_jcls():getInstance_0() ) ) .AND. Self:f_gameCanvas:isGameOver_0() )
                ::stopGameDemo_0()
                l_randomLevel := ::getNextRandom_0()
                l_gameInfo := Self:f_gameCanvas:getLayerManager_0():getGameInfo_0()
                l_gameInfo:setCurrentLevel_1( l_randomLevel )
                Self:f_gameCanvas:setGameOver_1( .F. )
                ::start_0()
            ELSEIF ( ( JR_Eq( Self:f_gameCanvas, NullGameCanvas_jcls():getInstance_0() ) ) .AND. l_demoGameMidlet:isReady_0() )
                IF ( ! Self:f_demoGameRunnable:isRunning_0() )
                    ::startDemoGame_0()
                    Self:f_demoGameRunnable:setRunning_1( .T. )
                    l_thread := Self:f_threadFactoryUtil:getInstanceForRunnable_1( Self:f_demoGameRunnable )
                    Self:f_demoGameRunnable:setThread_1( l_thread )
                    Self:f_threadFactoryUtil:start_1( l_thread )
                ENDIF
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD startDemoGame_0() CLASS DemoCanvas
        DemoCanvasProgressUtil_jcls():showProgress_1( Self )
    RETURN NIL

    
METHOD stopGameDemo_0() CLASS DemoCanvas
        IF ( ! JR_Eq( Self:f_gameCanvas, NullGameCanvas_jcls():getInstance_0() ) )
            Self:f_logUtil:putF_3( e"Set Running False", Self, e"stopGameDemo" )
            Self:f_gameCanvas:setRunning_1( .F. )
        ENDIF
        ThreadUtil_jcls():getInstance_0():join_1( Self:f_canvasThread )
    RETURN NIL

    
METHOD showGamePaintable_0() CLASS DemoCanvas
   LOCAL l_METHOD_NAME, l_isDefault
        l_METHOD_NAME := e"showGamePaintable"
        PreLogUtil_jcls():put_3( Self:f_commonStrings:f_START, Self, l_METHOD_NAME )
        l_isDefault := J2MEUtil_jcls():isHTML_0()
        IF ( ( ( ! JR_Eq( Self:f_gameCanvas, NullGameCanvas_jcls():getInstance_0() ) ) .AND. (( ( Self:f_gameCanvas:isRunning_0() .OR. l_isDefault ) .OR. SWTUtil_jcls():f_isSWT )) ) .AND. ( ! (( JR_Eq( Self:f_gameCanvas:getType_0(), NullGameCanvas_jcls():f_TYPE ) )) ) )
            Self:f_gameRunnable := Self:f_gameCanvas:f_gameRunnable
            PreLogUtil_jcls():put_3( e"Showing Game", Self, l_METHOD_NAME )
            ::setPaintableInterface_1( Self:f_gameCanvas )
        ELSE
            Self:f_gameRunnable := NullWaitGameRunnable_jcls():getInstance_0()
            PreLogUtil_jcls():put_3( e"Not Showing Game", Self, l_METHOD_NAME )
            ::setPaintableInterface_1( ::getDefaultPaintableInterface_0() )
        ENDIF
    RETURN NIL

    
METHOD isReadyForStateChange_0() CLASS DemoCanvas
        RETURN ( ( ! Self:f_demoGameRunnable:isRunning_0() ) .AND. Self:f_gameCanvas:isInitialized_0() )

    
METHOD processGame_0() CLASS DemoCanvas
        Self:f_gameRunnable:run_0()
        IF ( ( ! Self:f_specialAnimationInterface:isComplete_0() ) .AND. ::isReadyForStateChange_0() )
            Self:f_specialAnimationInterface:nextFrame_0()
        ENDIF
        IF ( Self:f_timeDelayHelper:isTimeTNT_0() .AND. ::isReadyForStateChange_0() )
            ::demoStateChange_0()
        ELSE
            ::process_0()
        ENDIF
    RETURN NIL

    
METHOD run_0() CLASS DemoCanvas
   LOCAL l_progressCanvas, l_features, l_openGLFeatureFactory, l_demoGameRunnable, l_currentDisplayableFactory, jvcN115663, l_e
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START_RUNNABLE, Self, Self:f_commonStrings:f_RUN )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
            l_features := Features_jcls():getInstance_0()
            l_openGLFeatureFactory := OpenGLFeatureFactory_jcls():getInstance_0()
            l_progressCanvas:addNormalPortion_2( 50, e"Demo Thread" )
            ::setCurrentThread_0()
            ::setRunning_1( .T. )
            IF l_features:isFeature_1( MainFeatureFactory_jcls():getInstance_0():f_LOAD_ONDEMAND )
                l_progressCanvas:end_0()
            ELSE
                l_progressCanvas:addNormalPortion_2( 50, e"Demo Thread Running" )
            ENDIF
            Self:f_fullScreenUtil:initOnRun_2( Self, ::getCustomCommandListener_0() )
            ::initMenu_0()
            ::initPostPaint_0()
            ::updateDemoState_0()
            IF l_features:isDefault_1( l_openGLFeatureFactory:f_OPENGL_AS_GAME_THREAD )
                DO WHILE ( ( JR_Eq( Self:f_gameCanvas, NullGameCanvas_jcls():getInstance_0() ) ) .OR. ( ! Self:f_gameCanvas:isInitialized_0() ) )
                    Self:f_loopTimeHelper:setStartTimeTNT_0()
                    ::processGame_0()
                    ::processLoopSleep_0()
                ENDDO
                l_demoGameRunnable := DemoGameRunnable():jinit_DemoGameRunnable_1( Self )
                l_currentDisplayableFactory := CurrentDisplayableFactory_jcls():getInstance_0()
                l_currentDisplayableFactory:setRunnable_1( l_demoGameRunnable )
                l_currentDisplayableFactory:setMyCanvas_1( Self )
                OpenGLThreadUtil_jcls():getInstance_0():onResume_0()
            ENDIF
            IF ( l_features:isDefault_1( l_openGLFeatureFactory:f_OPENGL_AS_GAME_THREAD ) .OR. J2MEUtil_jcls():isHTML_0() )
                l_demoGameRunnable := DemoGameRunnable():jinit_DemoGameRunnable_1( Self )
                l_currentDisplayableFactory := CurrentDisplayableFactory_jcls():getInstance_0()
                l_currentDisplayableFactory:setRunnable_1( l_demoGameRunnable )
                l_currentDisplayableFactory:setMyCanvas_1( Self )
            ELSE
                DO WHILE ::isRunning_0()
                    ::run3_0()
                ENDDO
                ::end_0()
            ENDIF
        RECOVER USING jvcN115663
            IF ValType( jvcN115663 ) != "C"
                jvcN115663 := JR_Caught( jvcN115663 )
                IF JR_InstanceOf( jvcN115663, "Exception" )
                l_e := jvcN115663
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN115663 )
                ENDIF
            ENDIF
        END SEQUENCE
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_END_RUNNABLE, Self, Self:f_commonStrings:f_RUN )
    RETURN NIL

    
METHOD run3_0() CLASS DemoCanvas
        Self:f_loopTimeHelper:setStartTimeTNT_0()
        ::processGame_0()
        ::processLoopSleep_0()
    RETURN NIL

    
METHOD setRunning_1(l_running) CLASS DemoCanvas
   LOCAL l_features, l_openGLFeatureFactory, l_currentDisplayableFactory, jvcN117090, l_e
        ::RunnableCanvas:setRunning_1( l_running )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_features := Features_jcls():getInstance_0()
            l_openGLFeatureFactory := OpenGLFeatureFactory_jcls():getInstance_0()
            IF l_running
            ELSE
                IF ( (( l_features:isDefault_1( l_openGLFeatureFactory:f_OPENGL ) .OR. J2MEUtil_jcls():isHTML_0() )) .OR. SWTUtil_jcls():f_isSWT )
                    l_currentDisplayableFactory := CurrentDisplayableFactory_jcls():getInstance_0()
                    l_currentDisplayableFactory:clearRunnable_0()
                    ::end_0()
                ENDIF
            ENDIF
        RECOVER USING jvcN117090
            IF ValType( jvcN117090 ) != "C"
                jvcN117090 := JR_Caught( jvcN117090 )
                IF JR_InstanceOf( jvcN117090, "Exception" )
                l_e := jvcN117090
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_SET_RUNNING, l_e )
                ELSE
                    Break( jvcN117090 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD end_0() CLASS DemoCanvas
   LOCAL l_progressCanvas, l_features
        l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
        l_features := Features_jcls():getInstance_0()
        Self:f_baseGameStatistics:add_1( StringMaker():jinit_StringMaker_0():append_1( DemoCanvas_jcls():f_BOT_GAME_STATS ):append_1( Self:f_baseGameStatistics:toString_0() ):append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE ):toString_0() )
        Self:f_baseGameStatistics:init_0()
        IF l_features:isFeature_1( MainFeatureFactory_jcls():getInstance_0():f_LOAD_ONDEMAND )
            l_progressCanvas:start_0()
        ENDIF
        Self:f_logUtil:putF_3( e"Demo End", Self, Self:f_commonStrings:f_RUN )
        ::close_0()
        DisplayChangeEventHandler_jcls():getInstance_0():removeListener_1( Self )
        ::stopGameDemo_0()
    RETURN NIL

    
METHOD setGameState_1(l_gameState) CLASS DemoCanvas
    RETURN NIL

    
METHOD getGameState_0() CLASS DemoCanvas
        RETURN Self:f_gameStateFactory:f_PLAYING_GAME_STATE

    
METHOD getGameCanvasRunnableInterface_0() CLASS DemoCanvas
        RETURN Self:f_gameCanvas

    
METHOD isDemoLoading_0() CLASS DemoCanvas
   LOCAL l_gameCanvas
        l_gameCanvas := Self:f_gameCanvas
        IF ( JR_Eq( l_gameCanvas, NullGameCanvas_jcls():getInstance_0() ) )
            RETURN .T.
        ELSEIF l_gameCanvas:isInitialized_0()
            RETURN .F.
        ENDIF
        RETURN .T.

    
METHOD getState_0() CLASS DemoCanvas
        RETURN Self:f_state

    
METHOD setState_1(l_state) CLASS DemoCanvas
        Self:f_state := l_state
    RETURN NIL

    
METHOD isHighScoreSubmitted_0() CLASS DemoCanvas
        Self:f_logUtil:putF_3( e"Wow the AI got a high score!", Self, e"isHighScoreSubmitted" )
        RETURN .F.

    
METHOD getRealHighScoresPaintable_0() CLASS DemoCanvas
        RETURN Self:f_realHighScoresPaintable

    
METHOD setSpecialAnimationInterface_1(l_specialAnimationInterface) CLASS DemoCanvas
        l_specialAnimationInterface:setFrame_1( 0 )
        Self:f_specialAnimationInterface := l_specialAnimationInterface
    RETURN NIL

    
METHOD getSpecialAnimationInterface_0() CLASS DemoCanvas
        RETURN Self:f_specialAnimationInterface

    
METHOD setPaintableInterface_1(l_paintableInterface) CLASS DemoCanvas
        Self:f_paintableInterface := l_paintableInterface
    RETURN NIL

    
METHOD getPaintableInterface_0() CLASS DemoCanvas
        RETURN Self:f_paintableInterface

    
METHOD setDefaultPaintableInterface_1(l_defaultPaintableInterface) CLASS DemoCanvas
        Self:f_defaultPaintableInterface := l_defaultPaintableInterface
    RETURN NIL

    
METHOD getDefaultPaintableInterface_0() CLASS DemoCanvas
        RETURN Self:f_defaultPaintableInterface

    
METHOD getHighScoresFactoryInterface_0() CLASS DemoCanvas
        RETURN Self:f_highScoresFactoryInterface

    
METHOD setMenuInputProcessor_1(l_menuInputProcessor) CLASS DemoCanvas
        Self:f_menuInputProcessor := l_menuInputProcessor
    RETURN NIL

    
METHOD getMenuInputProcessor_0() CLASS DemoCanvas
        RETURN Self:f_menuInputProcessor

    
METHOD getMenuForm_0() CLASS DemoCanvas
        RETURN Self:f_menuForm

    
METHOD setMenuForm_1(l_menuForm) CLASS DemoCanvas
        Self:f_menuForm := l_menuForm
    RETURN NIL

    
METHOD isInitialized_0() CLASS DemoCanvas
        RETURN Self:f_initialized

    
METHOD getOverlayPaintable_0() CLASS DemoCanvas
        RETURN Self:f_overlayPaintable

    
METHOD setBasicGameDemoPaintable_1(l_basicGameDemoPaintable) CLASS DemoCanvas
        Self:f_basicGameDemoPaintable := l_basicGameDemoPaintable
    RETURN NIL

    
METHOD getBasicGameDemoPaintable_0() CLASS DemoCanvas
        RETURN Self:f_basicGameDemoPaintable

    
METHOD setTempWait_1(l_tempWait) CLASS DemoCanvas
        Self:f_tempWait := l_tempWait
    RETURN NIL

    
METHOD getTempWait_0() CLASS DemoCanvas
        RETURN Self:f_tempWait

    
METHOD isSingleThread_0() CLASS DemoCanvas
        RETURN ( OpenGLFeatureUtil_jcls():getInstance_0():isAnyThreed_0() .OR. SWTUtil_jcls():f_isSWT )

    
METHOD isRunningInAnotherThread_0() CLASS DemoCanvas
   LOCAL l_features, l_openGLFeatureFactory
        l_features := Features_jcls():getInstance_0()
        l_openGLFeatureFactory := OpenGLFeatureFactory_jcls():getInstance_0()
        IF l_features:isDefault_1( l_openGLFeatureFactory:f_OPENGL_AS_GAME_THREAD )
            RETURN .T.
        ELSE
            RETURN ::isRunning_0()
        ENDIF
    RETURN NIL

    
METHOD getGameInitializationInterfaceFa_cece3ad5f6() CLASS DemoCanvas
        RETURN Self:f_gameInitializationInterfaceFac_4b5f18ab78

    
METHOD getType_0() CLASS DemoCanvas
        RETURN DemoCanvas_jcls():f_TYPE

    
METHOD getTitle_0() CLASS DemoCanvas
        RETURN ::RunnableCanvas:getTitle_0()

    
METHOD isPaused_0() CLASS DemoCanvas
        RETURN ::RunnableCanvas:isPaused_0()



