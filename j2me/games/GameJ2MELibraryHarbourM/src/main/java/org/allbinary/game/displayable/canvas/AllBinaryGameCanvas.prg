// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS AllBinaryGameCanvas INHERIT RunnableCanvas
   VAR f_basicColorFactory
   VAR f_basicSetColorUtil
   VAR f_touchFeatureFactory
   VAR f_openGLFeatureFactory
   VAR f_touchButtonFactory
   VAR f_gameAdStateFactory
   VAR f_gameStrings
   VAR f_gameInputStrings
   VAR f_gameStateFactory
   VAR f_gameTickTimeDelayHelper
   VAR f_gameTickDisplayInfoSingleton
   VAR f_gameRunnable
   VAR f_gamePauseRunnable
   VAR f_formUtil
   VAR f_myFormUtil
   VAR f_updateMyFontProcessor
   VAR f_myFontProcessor
   VAR f_gameSpecificPaintable
   VAR f_sensorGameUpdateProcessor
   VAR f_endGameInfo
   VAR f_startIntermissionInterface
   VAR f_endLevelIntermissionInterface
   VAR f_gameLayerManager
   VAR f_gameState
   VAR f_gameOver INIT .F.
   VAR f_initialized INIT .F.
   VAR f_gameStateTimeHelper
   VAR f_highScoresHelper
   VAR f_highScoreSubmitted INIT .F.
   VAR f_realHighScoresPaintable
   VAR f_highScoresPaintable
   VAR f_localPlayerGameInputList
   VAR f_isCheating INIT .F.
   VAR f_hashtable
   VAR f_isSingleKeyRepeatableProcessing INIT .F.
   VAR f_gameInitializationInterfaceFac_4b5f18ab78
   VAR f_touchButtonsPaintable
   VAR f_touchPaintable
   VAR f_cheatProcessor
   VAR f_gameInputProcessor
   VAR f_endGameProcessor
   VAR f_realEndGameProcessor
   VAR f_startIntermissionProcessor
   VAR f_realStartIntermissionProcessor
   VAR f_endGamePaintable
   VAR f_endGameStatePaintable
   VAR f_nonBotPaintable
   VAR f_intermissionPaintable
   VAR f_startIntermissionPaintable
   VAR f_mainStateProcessor
   VAR f_processGameProcessor
   VAR f_highScoresFactoryInterface
   VAR f_startLevel INIT 0
   VAR f_mainMenuInputProcessor
   VAR f_popupMenuInputProcessor
   VAR f_menuInputProcessor
   VAR f_menuForm
   VAR f_formPaintable
   VAR f_openMenuPaintable
   VAR f_menuPaintable
   VAR f_currentTouchInputFactory
   VAR f_colorFillPaintable
   VAR f_baseGameStatistics
   VAR f_primaryPlayerQueue
   VAR f_secondaryPlayerQueue
   VAR f_BUILD_GAME
   VAR f_gameTypeFactory
   VAR f_screenCapture
   VAR f_basicMotionGesturesHandler
   VAR f_gameKeyEventHandler
   VAR f_gameBehavior
   VAR f_menuBehavior
   VAR f_progressPaintable
   VAR f_fontHeightP INIT 0
   VAR f_gameCanvasStartListener
   VAR f_rawGameInputProcessor
   VAR f_rawInputProcessor
   VAR f_inputProcessor
   VAR f_YIELD_SLEEP INIT 0
   METHOD initFields_AllBinaryGameCanvas()
   METHOD jifaces()
   METHOD jinit_AllBinaryGameCanvas_5(l_commandListener, l_gameLayerManager, l_highScoresFactoryInterface, l_gameInitializationInterfaceFac_58fedd3a7e, l_buffered)
   METHOD updateMeasurement_1(l_graphics)
   METHOD getInGameMenuBehavior_0()
   METHOD setCurrentThread_0()
   METHOD onEvent_1(l_eventObject)
   METHOD onDisplayChangeEvent_1(l_displayChangeEvent)
   METHOD updateMenuFromEvent_1(l_displayChangeEvent)
   METHOD processSleep_0()
   METHOD initPopupMenu_0()
   METHOD initMenu_0()
   METHOD initMenu2_0()
   METHOD updateMenu_0()
   METHOD updateMenu2_0()
   METHOD pause_0()
   METHOD unPause_0()
   METHOD isPausable_0()
   METHOD popupMenu_0()
   METHOD popupMenu2_0()
   METHOD toggleMenu_0()
   METHOD closeMenu_0()
   METHOD closeMenu2_0()
   METHOD open_0()
   METHOD close_0()
   METHOD processorInit_0()
   METHOD setProcessGameProcessorInit_0()
   METHOD initSpecialPaint_0()
   METHOD init_2(l_gameLayerManager, l_buffered)
   METHOD notifyIntermission_1(l_enable)
   METHOD mediaInit_0()
   METHOD initConfigurable_1(l_abeClientInformation)
   METHOD initApp_1(l_abeClientInformation)
   METHOD initTouch_0()
   METHOD updateCurrentTouchInputFactory_1(l_nextTouchInput)
   METHOD updateTouch_0()
   METHOD updateTouch2_0()
   METHOD postInitTouch_0()
   METHOD initCommands_1(l_cmdListener)
   METHOD addCommands_0()
   METHOD itemStateChanged_1(l_item)
   METHOD updateScreenButtonPaintable_0()
   METHOD updateScreenButtonPaintable2_0()
   METHOD getLayerManager_0()
   METHOD setLayerManager_1(l_layerManager)
   METHOD isGameOver_0()
   METHOD setGameOver_1(l_gameOver)
   METHOD processGameOver_0()
   METHOD isHighScoreSubmitted_0()
   METHOD setHighScoreSubmitted_1(l_highScoreSubmitted)
   METHOD getGameState_0()
   METHOD setGameState_1(l_gameState)
   METHOD updateGameState_0()
   METHOD updateGameKeyEventProcessor_0()
   METHOD removeAllGameKeyInputListenersOnBuild_0()
   METHOD removeAllGameKeyInputListeners_0()
   METHOD removeAllGameKeyInputListeners2_0()
   METHOD removeKeyInputListener_1(l_playerGameInput)
   METHOD updateEndGameProcessor_0()
   METHOD updateEndGameProcessor2_0()
   METHOD buildGameInit_1(l_isPortion)
   METHOD cleanupGame_0()
   METHOD loadResourceLoadingLevel_1(l_resourceLoadingLevel)
   METHOD loadResources_1(l_level)
   METHOD updateColor_0()
   METHOD buildGame_1(l_portion)
   METHOD buildGame2_0()
   METHOD addKeyInputListener_1(l_playerGameInput)
   METHOD setGameCanvasStartListener_1(l_gameCanvasStartListener)
   METHOD loadState_0()
   METHOD getLoadStateHashtable_0()
   METHOD setLoadStateHashtable_1(l_hashtable)
   METHOD getCurrentStateHashtable_0()
   METHOD paintGameOver_1(l_graphics)
   METHOD draw_1_Graphics(l_graphics)
   METHOD clear_1(l_graphics)
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
   METHOD processEndLevelIntermissionGameState_0()
   METHOD nonBotPaint_1(l_graphics)
   METHOD paintIntermission_1(l_graphics)
   METHOD keyPressed_1(l_keyCode)
   METHOD keyReleased_1(l_keyCode)
   METHOD keyRepeated_1(l_keyCode)
   METHOD keyPressedByDevice_2(l_keyCode, l_deviceId)
   METHOD keyRepeatedByDevice_2(l_keyCode, l_deviceId)
   METHOD keyReleasedByDevice_2(l_keyCode, l_deviceId)
   METHOD handleRawKey_3(l_keyCode, l_deviceId, l_repeated)
   METHOD endProgress_1(l_isProgress)
   METHOD processPlayingGame_0()
   METHOD threadInit_0()
   METHOD processGame_0()
   METHOD notifyDonePainting_0()
   METHOD shouldWait_0()
   METHOD run_0()
   METHOD run2_0()
   METHOD run3_0()
   METHOD setRunning_1(l_running)
   METHOD end_0()
   METHOD endGameThread_0()
   METHOD createHighScore_1(l_score)
   METHOD setHighScore_5(l_abeClientInformation, l_name, l_score, l_autoSubmit, l_isLast)
   METHOD setHighScore2_5(l_abeClientInformation, l_name, l_score, l_autoSubmit, l_isLast)
   METHOD getGameStateTimeHelper_0()
   METHOD setInitialized_1(l_initialized)
   METHOD isInitialized_0()
   METHOD getSourceId_0()
   METHOD setProgressPaintable_1(l_paintable)
   METHOD getStartIntermissionInterface_0()
   METHOD getEndLevelIntermissionInterface_0()
   METHOD setTouchPaintableP_1(l_paintable)
   METHOD getTouchPaintableP_0()
   METHOD setEndGamePaintable_1(l_endGamePaintable)
   METHOD getEndGamePaintable_0()
   METHOD setIntermissionPaintable_1(l_intermissionPaintable)
   METHOD getIntermissionPaintable_0()
   METHOD getEndGameInfoP_0()
   METHOD setHighScoresPaintable_1(l_highScoresPaintable)
   METHOD getHighScoresPaintable_0()
   METHOD getRealHighScoresPaintable_0()
   METHOD clearPlayerGameInputList_0()
   METHOD addPlayerGameInput_1(l_playerGameInput)
   METHOD setMenuInputProcessor_1(l_menuInputProcessor)
   METHOD getMenuInputProcessor_0()
   METHOD getMenuForm_0()
   METHOD setMenuForm_1(l_menuForm)
   METHOD getStartLevel_0()
   METHOD setStartLevel_1(l_startLevel)
   METHOD setTouchButtonsPaintable_1(l_touchButtonsPaintable)
   METHOD getTouchButtonsPaintable_0()
   METHOD setGameInputProcessor_1(l_gameInputProcessor)
   METHOD getGameInputProcessor_0()
   METHOD setEndGameProcessor_1(l_endGameProcessor)
   METHOD getEndGameProcessor_0()
   METHOD setEndGameStatePaintable_1(l_endGameStatePaintable)
   METHOD getEndGameStatePaintable_0()
   METHOD setNonBotPaintableP_1(l_nonBotPaintable)
   METHOD getNonBotPaintableP_0()
   METHOD setStartIntermissionPaintable_1(l_startIntermissionPaintable)
   METHOD getStartIntermissionPaintable_0()
   METHOD setMainStateProcessor_1(l_mainStateProcessor)
   METHOD getMainStateProcessor_0()
   METHOD setProcessGameProcessor_1(l_processGameProcessor)
   METHOD getProcessGameProcessor_0()
   METHOD setOpenMenuPaintable_1(l_openMenuPaintable)
   METHOD getOpenMenuPaintable_0()
   METHOD setPopupMenuInputProcessor_1(l_popupMenuInputProcessor)
   METHOD getPopupMenuInputProcessor_0()
   METHOD getSensorGameUpdateProcessor_0()
   METHOD getRawGameInputProcessor_0()
   METHOD getRawInputProcessor_0()
   METHOD setInputProcessor_1(l_inputProcessor)
   METHOD getInputProcessor_0()
   METHOD setMenuPaintable_1(l_menuPaintable)
   METHOD getMenuPaintable_0()
   METHOD setFormPaintable_1(l_formPaintable)
   METHOD getFormPaintable_0()
   METHOD setGameSpecificPaintableP_1(l_gameSpecificPaintable)
   METHOD getGameSpecificPaintableP_0()
   METHOD isSingleThread_0()
   METHOD isRunningInAnotherThread_0()
   METHOD getType_0()
   METHOD getTitle_0()
   METHOD isPaused_0()
   METHOD draw_1_GL(a1)
   METHOD draw_1(a1)
ENDCLASS

CREATE CLASS AllBinaryGameCanvas_jstatics
   VAR f_id INIT 0
   VAR f_TYPE INIT 2
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryGameCanvas_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryGameCanvas_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryGameCanvas_jstatics
   RETURN Self

METHOD initFields_AllBinaryGameCanvas() CLASS AllBinaryGameCanvas
   AllBinaryGameCanvas_jcls()
    ::f_basicColorFactory := BasicColorFactory_jcls():getInstance_0()
    ::f_basicSetColorUtil := BasicColorSetUtil_jcls():getInstance_0()
    ::f_touchFeatureFactory := TouchFeatureFactory_jcls():getInstance_0()
    ::f_openGLFeatureFactory := OpenGLFeatureFactory_jcls():getInstance_0()
    ::f_touchButtonFactory := TouchButtonFactory_jcls():getInstance_0()
    ::f_gameAdStateFactory := GameAdStateFactory_jcls():getInstance_0()
    ::f_gameStrings := GameStrings_jcls():getInstance_0()
    ::f_gameInputStrings := GameInputStrings_jcls():getInstance_0()
    ::f_gameStateFactory := GameStateFactory_jcls():getInstance_0()
    ::f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory_jcls():getInstance_0()
    ::f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton_jcls():getInstance_0()
    ::f_gameRunnable := GameCanvasRunnable():jinit_GameCanvasRunnable_1( Self )
    ::f_gamePauseRunnable := GameCanvasPauseRunnable():jinit_GameCanvasPauseRunnable_1( Self )
    ::f_formUtil := FormUtil_jcls():getInstance_0()
    ::f_myFormUtil := MyFormUtil_jcls():getInstance_0()
    ::f_updateMyFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_myFontProcessor := Self:f_updateMyFontProcessor
    ::f_gameSpecificPaintable := NullPaintable_jcls():getInstance_0()
    ::f_sensorGameUpdateProcessor := SingleSensorGameUpdateProcessor():jinit_SingleSensorGameUpdateProcessor_0()
    ::f_endGameInfo := EndGameInfo():jinit_EndGameInfo_0()
    ::f_startIntermissionInterface := Intermission():jinit_Intermission_0()
    ::f_endLevelIntermissionInterface := Intermission():jinit_Intermission_0()
    ::f_gameLayerManager := AllBinaryGameLayerManager_jcls():getNullInstance_0()
    ::f_gameState := Self:f_gameStateFactory:f_NO_GAME_STATE
    ::f_gameStateTimeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 0 )
    ::f_realHighScoresPaintable := HighScoresPaintable():jinit_HighScoresPaintable_0()
    ::f_highScoresPaintable := NullPaintable_jcls():getInstance_0()
    ::f_localPlayerGameInputList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_hashtable := Self:f_stdUtil:f_NULL_TABLE
    ::f_gameInitializationInterfaceFac_4b5f18ab78 := BasicBuildGameInitializerFactory_jcls():f_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY
    ::f_touchButtonsPaintable := NullPaintable_jcls():getInstance_0()
    ::f_touchPaintable := NullPaintable_jcls():getInstance_0()
    ::f_cheatProcessor := NoPlayerGameInput_jcls():getInstance_0()
    ::f_gameInputProcessor := Processor_jcls():getInstance_0()
    ::f_endGameProcessor := Processor_jcls():getInstance_0()
    ::f_realEndGameProcessor := Processor_jcls():getInstance_0()
    ::f_startIntermissionProcessor := Processor_jcls():getInstance_0()
    ::f_realStartIntermissionProcessor := Processor_jcls():getInstance_0()
    ::f_endGamePaintable := NullPaintable_jcls():getInstance_0()
    ::f_endGameStatePaintable := NullPaintable_jcls():getInstance_0()
    ::f_nonBotPaintable := NullPaintable_jcls():getInstance_0()
    ::f_intermissionPaintable := NullPaintable_jcls():getInstance_0()
    ::f_startIntermissionPaintable := NullInitUpdatePaintable_jcls():getInstance_0()
    ::f_mainStateProcessor := Processor_jcls():getInstance_0()
    ::f_processGameProcessor := Processor_jcls():getInstance_0()
    ::f_mainMenuInputProcessor := NoMenuInputProcessor_jcls():getInstance_0()
    ::f_popupMenuInputProcessor := NoMenuInputProcessor_jcls():getInstance_0()
    ::f_menuInputProcessor := NoMenuInputProcessor_jcls():getInstance_0()
    ::f_menuForm := ScrollSelectionForm_jcls():getNullScrollSelectionForm_0()
    ::f_formPaintable := NullPaintable_jcls():getInstance_0()
    ::f_openMenuPaintable := NullPaintable_jcls():getInstance_0()
    ::f_menuPaintable := NullPaintable_jcls():getInstance_0()
    ::f_currentTouchInputFactory := NoButtonsTouchInputFactory_jcls():getInstance_0()
    ::f_colorFillPaintable := ColorFillPaintableFactory_jcls():getInstance_0():getInstance_2( Self:f_basicColorFactory:f_BLACK, .T. )
    ::f_baseGameStatistics := GameStatisticsFactory_jcls():getInstance_0()
    ::f_primaryPlayerQueue := PrimaryPlayerQueueFactory_jcls():getInstance_0()
    ::f_secondaryPlayerQueue := SecondaryPlayerQueueFactory_jcls():getInstance_0()
    ::f_BUILD_GAME := e"buildGame"
    ::f_gameTypeFactory := GameTypeFactory_jcls():getInstance_0()
    ::f_screenCapture := ScreenCaptureFactory_jcls():getInstance_0()
    ::f_basicMotionGesturesHandler := BasicMotionGesturesHandler_jcls():getInstance_0()
    ::f_gameKeyEventHandler := GameKeyEventHandler_jcls():getInstance_0()
    ::f_progressPaintable := ProgressCanvasFactory_jcls():getLazyInstance_0()
    ::f_gameCanvasStartListener := NullDemoPaintable_jcls():f_NULL_DEMO_PAINTABLE
    ::f_rawGameInputProcessor := GameCanvasInputProcessor():jinit_GameCanvasInputProcessor_1( Self )
    ::f_rawInputProcessor := FormInputProcessor():jinit_FormInputProcessor_1( Self )
    ::f_inputProcessor := ::getRawGameInputProcessor_0()
    ::f_YIELD_SLEEP := 100
   RETURN Self

METHOD jifaces() CLASS AllBinaryGameCanvas
   RETURN " AllBinaryGameCanvasInterface GameCanvasRunnableInterface MenuListener IntermissionCompositeInterface IntermissionEnableListenerInterface PopupMenuInterface DisplayChangeEventListener UpdateMyFontInterface " + ::RunnableCanvas:jifaces()

    
METHOD jinit_AllBinaryGameCanvas_5(l_commandListener, l_gameLayerManager, l_highScoresFactoryInterface, l_gameInitializationInterfaceFac_58fedd3a7e, l_buffered) CLASS AllBinaryGameCanvas
        ::RunnableCanvas:jinit_RunnableCanvas_3( l_commandListener, CanvasStrings_jcls():getInstance_0():f_EMPTY_CHILD_NAME_LIST, .T. )
        ::initFields_AllBinaryGameCanvas()
        Self:f_highScoresHelper := l_highScoresFactoryInterface:createHighScoresHelper_0()
        Self:f_gameInitializationInterfaceFac_4b5f18ab78 := l_gameInitializationInterfaceFac_58fedd3a7e
        ::init_2( l_gameLayerManager, l_buffered )
        Self:f_highScoresFactoryInterface := l_highScoresFactoryInterface
        IF ( ( JR_Eq( Self:f_gameLayerManager:getGameInfo_0():getGameType_0(), Self:f_gameTypeFactory:f_BOT ) ) .OR. ( JR_Eq( Self:f_gameLayerManager:getGameInfo_0():getGameType_0(), Self:f_gameTypeFactory:f_NONE ) ) )
            Self:f_gameBehavior := DemoGameBehavior_jcls():getInstance_0()
            Self:f_menuBehavior := BaseMenuBehavior_jcls():getInstance_0()
        ELSE
            Self:f_gameBehavior := BaseGameBehavior_jcls():getInstance_0()
            Self:f_menuBehavior := ::getInGameMenuBehavior_0()
        ENDIF
        ::initPopupMenu_0()
        ::initMenu_0()
        ::initSpecialPaint_0()
        DisplayChangeEventHandler_jcls():getInstance_0():addListenerInterface_1( Self )
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS AllBinaryGameCanvas
   LOCAL l_font, l_popupMenuRectangle, l_basicPopupMenuPaintable, l_popupMenuInputProcessor, jvcN108104, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_font := l_graphics:getFont_0()
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_commonStrings:f_START ):append_1( Self:f_canvasStrings:f_FD_WIDTH ):appendint_1( MyFontProcessor_jcls():defaultCharWidth_1( l_font ) ):append_1( Self:f_canvasStrings:f_FD_HEIGHT ):appendint_1( l_font:getHeight_0() ):toString_0(), Self, Self:f_canvasStrings:f_UPDATE_MEASUREMENT )
            Self:f_fontHeightP := l_font:getHeight_0()
            Self:f_myFormUtil:updateMeasurement_1( l_graphics )
            l_popupMenuRectangle := Self:f_myFormUtil:getPopupMenuRectangle_0()
            l_basicPopupMenuPaintable := (::getOpenMenuPaintable_0())
            l_basicPopupMenuPaintable:init_1( l_popupMenuRectangle )
            IF ( ! JR_Eq( ::getPopupMenuInputProcessor_0(), NoMenuInputProcessor_jcls():getInstance_0() ) )
                l_popupMenuInputProcessor := (::getPopupMenuInputProcessor_0())
                l_popupMenuInputProcessor:init_1( l_popupMenuRectangle )
            ENDIF
            Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
        RECOVER USING jvcN108104
            IF ValType( jvcN108104 ) != "C"
                jvcN108104 := JR_Caught( jvcN108104 )
                IF JR_InstanceOf( jvcN108104, "Exception" )
                l_e := jvcN108104
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_canvasStrings:f_ON_DISPLAY_CHANGE_EVENT, l_e )
                ELSE
                    Break( jvcN108104 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getInGameMenuBehavior_0() CLASS AllBinaryGameCanvas
        RETURN InGameMenuBehavior_jcls():getInstance_0()

    
METHOD setCurrentThread_0() CLASS AllBinaryGameCanvas
        IF J2MEUtil_jcls():isHTML_0()
            ::RunnableCanvas:setCurrentThreadFake_0()
        ELSE
            ::RunnableCanvas:setCurrentThread_0()
        ENDIF
    RETURN NIL

    
METHOD onEvent_1(l_eventObject) CLASS AllBinaryGameCanvas
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onDisplayChangeEvent_1(l_displayChangeEvent) CLASS AllBinaryGameCanvas
   LOCAL jvcN109214, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_commonStrings:f_START ):append_1( DisplayInfoSingleton_jcls():getInstance_0():toString_0() ):toString_0(), Self, Self:f_canvasStrings:f_UPDATE_MEASUREMENT )
            Self:f_myFontProcessor := Self:f_updateMyFontProcessor
            Self:f_menuBehavior:onDisplayChangeEvent_2( Self, l_displayChangeEvent )
        RECOVER USING jvcN109214
            IF ValType( jvcN109214 ) != "C"
                jvcN109214 := JR_Caught( jvcN109214 )
                IF JR_InstanceOf( jvcN109214, "Exception" )
                l_e := jvcN109214
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_canvasStrings:f_ON_DISPLAY_CHANGE_EVENT, l_e )
                ELSE
                    Break( jvcN109214 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD updateMenuFromEvent_1(l_displayChangeEvent) CLASS AllBinaryGameCanvas
   LOCAL l_formType, l_rectangle
        l_formType := FormTypeFactory_jcls():getInstance_0():getFormType_0()
        l_rectangle := Self:f_formUtil:createFormRectangle_0()
        Self:f_menuForm:init_2( l_rectangle, l_formType )
        IF ( ! JR_Eq( Self:f_currentTouchInputFactory, NoButtonsTouchInputFactory_jcls():getInstance_0() ) )
            Self:f_touchButtonFactory:toggle_2( ::isPaused_0(), Self:f_currentTouchInputFactory:getList_0() )
        ENDIF
        Self:f_myFontProcessor := Self:f_updateMyFontProcessor
    RETURN NIL

    
METHOD processSleep_0() CLASS AllBinaryGameCanvas
        ::RunnableCanvas:processSleep_0()
        IF AllBinaryMediaManager_jcls():update_0()
            IF ( ! Self:f_primaryPlayerQueue:process_0() )
                Self:f_secondaryPlayerQueue:process_0()
            ENDIF
        ENDIF
        IF ( Self:f_menuInputProcessor:processInputList_0() != JR_I32( - ( 1 ) ) )
            Self:f_runnableCanvasRefreshHelper:process_0()
        ENDIF
    RETURN NIL

    
METHOD initPopupMenu_0() CLASS AllBinaryGameCanvas
   LOCAL l_features, l_popupMenuRectangle
        IF ( JR_Eq( Self:f_popupMenuInputProcessor, NoMenuInputProcessor_jcls():getInstance_0() ) )
            l_features := Features_jcls():getInstance_0()
            l_popupMenuRectangle := Self:f_myFormUtil:getPopupMenuRectangle_0()
            IF l_features:isFeature_1( Self:f_touchFeatureFactory:f_TOUCH_ENABLED )
                ::setOpenMenuPaintable_1( BasicPopupMenuPaintable():jinit_BasicPopupMenuPaintable_3( l_popupMenuRectangle, Self:f_gameLayerManager:getBackgroundBasicColor_0(), Self:f_gameLayerManager:getForegroundBasicColor_0() ) )
                ::setPopupMenuInputProcessor_1( PopupMenuInputProcessor():jinit_PopupMenuInputProcessor_4( BasicArrayListD():jinit_BasicArrayListD_0(), JR_I32( - ( 1 ) ), Self, l_popupMenuRectangle ) )
            ENDIF
        ELSE
        ENDIF
    RETURN NIL

    
METHOD initMenu_0() CLASS AllBinaryGameCanvas
   LOCAL jvcN110573, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_menuBehavior:initMenu_1( Self )
        RECOVER USING jvcN110573
            IF ValType( jvcN110573 ) != "C"
                jvcN110573 := JR_Caught( jvcN110573 )
                IF JR_InstanceOf( jvcN110573, "Exception" )
                l_e := jvcN110573
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"initMenu", l_e )
                ELSE
                    Break( jvcN110573 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD initMenu2_0() CLASS AllBinaryGameCanvas
   LOCAL l_formType, l_gameLimitedCommandTextItemArrayFactory, l_commandTextItemArrayFactory, l_items, l_rectangle, l_scrollSelectionForm, l_features
        ::closeMenu_0()
        l_formType := FormTypeFactory_jcls():getInstance_0():getFormType_0()
        l_gameLimitedCommandTextItemArrayFactory := GameLimitedCommandTextItemArrayFactory_jcls():getInstance_0()
        l_commandTextItemArrayFactory := l_gameLimitedCommandTextItemArrayFactory:getCommandTextItemArrayFactory_0()
        l_items := l_commandTextItemArrayFactory:getInstance_3( ::getCommandStack_0(), Self:f_gameLayerManager:getBackgroundBasicColor_0(), Self:f_gameLayerManager:getForegroundBasicColor_0() )
        l_rectangle := Self:f_formUtil:createFormRectangle_0()
        ::setMenuForm_1( CommandCurrentSelectionFormFactory_jcls():getInstance_8( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, l_items, l_rectangle, l_formType, 25, .F., Self:f_gameLayerManager:getBackgroundBasicColor_0(), Self:f_gameLayerManager:getForegroundBasicColor_0() ) )
        l_scrollSelectionForm := ::getMenuForm_0()
        l_features := Features_jcls():getInstance_0()
        IF l_features:isFeature_1( Self:f_touchFeatureFactory:f_TOUCH_ENABLED )
            Self:f_mainMenuInputProcessor := PopupCommandFormInputProcessor():jinit_PopupCommandFormInputProcessor_5( BasicArrayListD():jinit_BasicArrayListD_0(), JR_I32( - ( 1 ) ), Self, l_scrollSelectionForm, ::getPopupMenuInputProcessor_0() )
        ELSE
        ENDIF
        ::setMenuInputProcessor_1( ::getPopupMenuInputProcessor_0() )
        IF ( ! JR_Eq( l_scrollSelectionForm, ScrollSelectionFormNoneFactory_jcls():getInstance_0() ) )
            ::setFormPaintable_1( FormPaintable():jinit_FormPaintable_1( l_scrollSelectionForm ) )
        ELSE
        ENDIF
        ::closeMenu_0()
    RETURN NIL

    
METHOD updateMenu_0() CLASS AllBinaryGameCanvas
   LOCAL jvcN111616, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_menuBehavior:updateMenu_1( Self )
        RECOVER USING jvcN111616
            IF ValType( jvcN111616 ) != "C"
                jvcN111616 := JR_Caught( jvcN111616 )
                IF JR_InstanceOf( jvcN111616, "Exception" )
                l_e := jvcN111616
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"initMenu", l_e )
                ELSE
                    Break( jvcN111616 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD updateMenu2_0() CLASS AllBinaryGameCanvas
   LOCAL l_scrollSelectionForm, l_gameLimitedCommandTextItemArrayFactory, l_commandTextItemArrayFactory, l_items, l_size, l_index, jvforN112091, l_formType, l_rectangle
        l_scrollSelectionForm := ::getMenuForm_0()
        l_scrollSelectionForm:deleteAll_0()
        l_gameLimitedCommandTextItemArrayFactory := GameLimitedCommandTextItemArrayFactory_jcls():getInstance_0()
        l_commandTextItemArrayFactory := l_gameLimitedCommandTextItemArrayFactory:getCommandTextItemArrayFactory_0()
        l_items := l_commandTextItemArrayFactory:getInstance_3( ::getCommandStack_0(), Self:f_gameLayerManager:getBackgroundBasicColor_0(), Self:f_gameLayerManager:getForegroundBasicColor_0() )
        l_size := Len( l_items )
        l_index := 0
        jvforN112091 := .T.
        DO WHILE IIF( jvforN112091, ( jvforN112091 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_scrollSelectionForm:append_1( l_items[ l_index + 1 ] )
        ENDDO
        l_formType := FormTypeFactory_jcls():getInstance_0():getFormType_0()
        l_rectangle := Self:f_formUtil:createFormRectangle_0()
        l_scrollSelectionForm:init_2( l_rectangle, l_formType )
    RETURN NIL

    
METHOD pause_0() CLASS AllBinaryGameCanvas
        Self:f_gameBehavior:pause_1( Self )
        ::closeMenu_0()
        ::RunnableCanvas:pause_0()
        Self:f_touchButtonFactory:toggle_2( ::isPaused_0(), BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0() )
        Self:f_tsUtil:gc_0()
    RETURN NIL

    
METHOD unPause_0() CLASS AllBinaryGameCanvas
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_gameStrings:f_UNPAUSE )
        ::closeMenu_0()
        Self:f_tsUtil:gc_0()
        ::RunnableCanvas:unPause_0()
        Self:f_touchButtonFactory:toggle_2( ::isPaused_0(), BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0() )
        Self:f_gameBehavior:unPause_1( Self )
    RETURN NIL

    
METHOD isPausable_0() CLASS AllBinaryGameCanvas
        IF ( JR_Eq( CurrentDisplayableFactory_jcls():getInstance_0():getUsedRunnable_0(), NullWaitGameRunnable_jcls():getInstance_0() ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD popupMenu_0() CLASS AllBinaryGameCanvas
        Self:f_menuBehavior:popupMenu_1( Self )
    RETURN NIL

    
METHOD popupMenu2_0() CLASS AllBinaryGameCanvas
        Self:f_primaryPlayerQueue:add_1( SelectSound_jcls():getInstance_0() )
        ::setMenuPaintable_1( ::getFormPaintable_0() )
        ::setMenuInputProcessor_1( Self:f_mainMenuInputProcessor )
        Self:f_basicMotionGesturesHandler:addListenerInterface_1( Self:f_mainMenuInputProcessor )
        Self:f_gameKeyEventHandler:addListener_1( Self:f_mainMenuInputProcessor )
    RETURN NIL

    
METHOD toggleMenu_0() CLASS AllBinaryGameCanvas
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_gameStrings:f_TOGGLE_MENU )
        IF ( JR_Eq( ::getMenuPaintable_0(), ::getOpenMenuPaintable_0() ) )
            ::pause_0()
            ::updateMenu_0()
            ::popupMenu_0()
        ELSEIF ( JR_Eq( ::getMenuPaintable_0(), ::getFormPaintable_0() ) )
            Self:f_primaryPlayerQueue:add_1( SelectSound_jcls():getInstance_0() )
            ::unPause_0()
        ENDIF
    RETURN NIL

    
METHOD closeMenu_0() CLASS AllBinaryGameCanvas
        Self:f_menuBehavior:closeMenu_1( Self )
    RETURN NIL

    
METHOD closeMenu2_0() CLASS AllBinaryGameCanvas
        ::setMenuPaintable_1( ::getOpenMenuPaintable_0() )
        Self:f_basicMotionGesturesHandler:removeListener_1( Self:f_mainMenuInputProcessor )
        Self:f_gameKeyEventHandler:removeListener_1( Self:f_mainMenuInputProcessor )
        ::setMenuInputProcessor_1( ::getPopupMenuInputProcessor_0() )
    RETURN NIL

    
METHOD open_0() CLASS AllBinaryGameCanvas
        Self:f_basicMotionGesturesHandler:addListenerInterface_1( Self:f_menuInputProcessor )
        Self:f_gameKeyEventHandler:addListener_1( Self:f_menuInputProcessor )
    RETURN NIL

    
METHOD close_0() CLASS AllBinaryGameCanvas
        Self:f_basicMotionGesturesHandler:removeListener_1( Self:f_menuInputProcessor )
        Self:f_gameKeyEventHandler:removeListener_1( Self:f_menuInputProcessor )
        Self:f_primaryPlayerQueue:clear_0()
        Self:f_secondaryPlayerQueue:clear_0()
    RETURN NIL

    
METHOD processorInit_0() CLASS AllBinaryGameCanvas
        ::setMainStateProcessor_1( Processor_jcls():getInstance_0() )
        ::setProcessGameProcessorInit_0()
    RETURN NIL

    
METHOD setProcessGameProcessorInit_0() CLASS AllBinaryGameCanvas
        ::setProcessGameProcessor_1( GameProcessor():jinit_GameProcessor_1( Self ) )
    RETURN NIL

    
METHOD initSpecialPaint_0() CLASS AllBinaryGameCanvas
        Self:f_menuBehavior:initSpecialPaint_1( Self )
    RETURN NIL

    
METHOD init_2(l_gameLayerManager, l_buffered) CLASS AllBinaryGameCanvas
   LOCAL l_BUFF_MESSAGE, l_features
        Self:f_gameStateTimeHelper:setStartTimeTNT_0()
        ::setHighScoreSubmitted_1( .F. )
        ::setLayerManager_1( l_gameLayerManager )
        IF ( ! l_buffered )
            l_BUFF_MESSAGE := e"XXX Not Buffering Causes Concurrency Issues XXX"
            Self:f_logUtil:putF_3( l_BUFF_MESSAGE, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Buffering is disabled" ) ) )
        ENDIF
        ::setGameInputProcessor_1( Processor_jcls():getInstance_0() )
        l_features := Features_jcls():getInstance_0()
        IF l_features:isFeature_1( GameFeatureFactory_jcls():getInstance_0():f_CHEATING )
            Self:f_isCheating := .T.
            Self:f_cheatProcessor := CheatGameInputProcessor():jinit_CheatGameInputProcessor_1( Self )
            Self:f_gameKeyEventHandler:addListener_1( Self:f_cheatProcessor )
        ELSE
            Self:f_isCheating := .F.
            Self:f_cheatProcessor := NoPlayerGameInput_jcls():getInstance_0()
        ENDIF
        Self:f_realEndGameProcessor := EndGameProcessor():jinit_EndGameProcessor_1( Self )
        ::setEndGameProcessor_1( Processor_jcls():getInstance_0() )
        Self:f_realStartIntermissionProcessor := StartIntermissionProcessor():jinit_StartIntermissionProcessor_1( Self )
        Self:f_startIntermissionProcessor := Processor_jcls():getInstance_0()
        ::setEndGameStatePaintable_1( EndGamePaintable():jinit_EndGamePaintable_1( Self ) )
        ::setEndGamePaintable_1( NullPaintable_jcls():getInstance_0() )
        ::setIntermissionPaintable_1( NullPaintable_jcls():getInstance_0() )
        ::getStartIntermissionInterface_0():setListener_1( Self )
    RETURN NIL

    
METHOD notifyIntermission_1(l_enable) CLASS AllBinaryGameCanvas
        IF l_enable
            Self:f_startIntermissionProcessor := Self:f_realStartIntermissionProcessor
        ELSE
            Self:f_startIntermissionProcessor := Processor_jcls():getInstance_0()
        ENDIF
        IF l_enable
            ::setIntermissionPaintable_1( ::getStartIntermissionPaintable_0() )
        ELSE
            ::setIntermissionPaintable_1( NullPaintable_jcls():getInstance_0() )
        ENDIF
    RETURN NIL

    
METHOD mediaInit_0() CLASS AllBinaryGameCanvas
        ForcedLogUtil_jcls():log_2( Self:f_commonStrings:f_NOT_IMPLEMENTED, Self )
    RETURN NIL

    
METHOD initConfigurable_1(l_abeClientInformation) CLASS AllBinaryGameCanvas
   LOCAL l_progressCanvas, l_gameFeatureFactory, l_changedGameFeatureListener, l_features, l_sensorFeatureFactory, l_resourceLoadingLevelFactory
        l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
        l_progressCanvas:addNormalPortion_2( 50, e"Setting Configurables" )
        GameInitializationUtil_jcls():getInstance_0():initGame_3( l_abeClientInformation, Self, Self:f_gameInitializationInterfaceFac_4b5f18ab78 )
        l_gameFeatureFactory := GameFeatureFactory_jcls():getInstance_0()
        l_changedGameFeatureListener := ChangedGameFeatureListener_jcls():getInstance_0()
        IF l_changedGameFeatureListener:isChangedFeature_1( l_gameFeatureFactory:f_SOUND )
            l_features := Features_jcls():getInstance_0()
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Sound Changing To: " ):appendboolean_1( l_features:isFeature_1( l_gameFeatureFactory:f_SOUND ) ):toString_0(), Self, e"initConfigurable" )
            ::mediaInit_0()
            l_changedGameFeatureListener:remove_1( l_gameFeatureFactory:f_SOUND )
        ENDIF
        l_sensorFeatureFactory := SensorFeatureFactory_jcls():getInstance_0()
        IF ( ( l_changedGameFeatureListener:isChangedFeature_1( l_sensorFeatureFactory:f_ORIENTATION_SENSORS ) .OR. l_changedGameFeatureListener:isChangedFeature_1( l_sensorFeatureFactory:f_NO_ORIENTATION ) ) .OR. l_changedGameFeatureListener:isChangedFeature_1( l_sensorFeatureFactory:f_SIMULATED_ORIENTATION_SENSORS ) )
            l_changedGameFeatureListener:remove_1( l_sensorFeatureFactory:f_NO_ORIENTATION )
            l_changedGameFeatureListener:remove_1( l_sensorFeatureFactory:f_ORIENTATION_SENSORS )
            l_changedGameFeatureListener:remove_1( l_sensorFeatureFactory:f_SIMULATED_ORIENTATION_SENSORS )
        ENDIF
        l_resourceLoadingLevelFactory := ResourceLoadingLevelFactory_jcls():getInstance_0()
        ::loadResourceLoadingLevel_1( l_resourceLoadingLevelFactory:f_LOAD_GAME )
    RETURN NIL

    
METHOD initApp_1(l_abeClientInformation) CLASS AllBinaryGameCanvas
        ::initConfigurable_1( l_abeClientInformation )
        ::processorInit_0()
        Self:f_sensorGameUpdateProcessor:process_1( Self:f_gameLayerManager )
        Self:f_sensorGameUpdateProcessor:sendNotifications_1( Self:f_gameLayerManager )
        ::initTouch_0()
    RETURN NIL

    
METHOD initTouch_0() CLASS AllBinaryGameCanvas
   LOCAL l_gameInitializedEvent, l_resourceLoadingLevelFactory
        l_gameInitializedEvent := GameInitializationUtil_jcls():getInstance_0():f_EVENT
        l_resourceLoadingLevelFactory := ResourceLoadingLevelFactory_jcls():getInstance_0()
        l_gameInitializedEvent:setResourceLoadingLevel_1( l_resourceLoadingLevelFactory:f_LOAD_TOUCH )
        GameInitializedEventHandler_jcls():getInstance_0():fireEvent_1( l_gameInitializedEvent )
        Self:f_touchButtonFactory:defaultList_0()
        ::updateTouch_0()
        ::postInitTouch_0()
    RETURN NIL

    
METHOD updateCurrentTouchInputFactory_1(l_nextTouchInput) CLASS AllBinaryGameCanvas
        IF ( ! JR_Eq( l_nextTouchInput, Self:f_currentTouchInputFactory ) )
            Self:f_currentTouchInputFactory := l_nextTouchInput
            PreLogUtil_jcls():put_3( Self:f_currentTouchInputFactory:toString_0(), Self, Self:f_gameInputStrings:f_UDPATE_CURRENT_TOUCH_INPUT_FACTORY )
            Self:f_touchButtonFactory:toggle_2( ::isPaused_0(), Self:f_currentTouchInputFactory:getList_0() )
        ENDIF
    RETURN NIL

    
METHOD updateTouch_0() CLASS AllBinaryGameCanvas
        Self:f_gameBehavior:updateTouch_1( Self )
    RETURN NIL

    
METHOD updateTouch2_0() CLASS AllBinaryGameCanvas
   LOCAL l_features
        l_features := Features_jcls():getInstance_0()
        IF l_features:isFeature_1( Self:f_touchFeatureFactory:f_AUTO_HIDE_SHOW_SCREEN_BUTTONS )
            IF ( JR_I32( Self:f_gameLayerManager:getGameInfo_0():getCurrentLevel_0() - ::getStartLevel_0() ) == 1 )
                ::setTouchPaintableP_1( NullPaintable_jcls():getInstance_0() )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD postInitTouch_0() CLASS AllBinaryGameCanvas
        ::setTouchButtonsPaintable_1( TouchButtonsPaintableFactory_jcls():getInstance_1( Self:f_gameLayerManager:getForegroundBasicColor_0() ) )
        ::updateScreenButtonPaintable_0()
    RETURN NIL

    
METHOD initCommands_1(l_cmdListener) CLASS AllBinaryGameCanvas
        ::removeAllCommands_0()
        ::addCommands_0()
        ::setCommandListener_1( l_cmdListener )
    RETURN NIL

    
METHOD addCommands_0() CLASS AllBinaryGameCanvas
   LOCAL l_gameCommandsFactory, l_myCommandsFactory, l_isOverScan
        l_gameCommandsFactory := GameCommandsFactory_jcls():getInstance_0()
        l_myCommandsFactory := MyCommandsFactory_jcls():getInstance_0()
        IF ( ! JR_Eq( DebugFactory_jcls():getInstance_0(), NoDebug_jcls():getInstance_0() ) )
            ::addCommand_1( l_gameCommandsFactory:f_START_TRACE )
        ENDIF
        ::addCommand_1( l_gameCommandsFactory:f_RESTART_COMMAND )
        ::addCommand_1( l_myCommandsFactory:f_PAUSE_COMMAND )
        ::addCommand_1( l_gameCommandsFactory:f_QUIT_COMMAND )
        l_isOverScan := OperatingSystemFactory_jcls():getInstance_0():getOperatingSystemInstance_0():isOverScan_0()
        IF J2MEUtil_jcls():isHTML_0()
        ELSEIF SWTUtil_jcls():f_isSWT
        ELSEIF ( ! l_isOverScan )
            IF ( TouchScreenFactory_jcls():getInstance_0():isTouch_0() .AND. InGameFeatures():jinit_InGameFeatures_0():isAny_0() )
                ::addCommand_1( InGameOptionsForm_jcls():f_DISPLAY )
            ENDIF
            ::addCommand_1( l_gameCommandsFactory:f_SAVE )
            ::addCommand_1( l_gameCommandsFactory:f_DISPLAY_LOAD_FORM )
        ENDIF
    RETURN NIL

    
METHOD itemStateChanged_1(l_item) CLASS AllBinaryGameCanvas
   LOCAL l_itemLabel, l_gameFeatureUtil, jvcN118256, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_itemLabel := l_item:getLabel_0()
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_commonLabels:f_ITEM_LABEL ):append_1( l_itemLabel ):toString_0(), Self, e"itemStateChanged" )
            IF JR_InstanceOf( l_item, "ChoiceGroup" )
                l_gameFeatureUtil := GameFeatureUtil_jcls():getInstance_0()
                IF l_gameFeatureUtil:isExclusive_1( l_itemLabel )
                    l_gameFeatureUtil:updateExclusiveForChoiceGroup_1( l_item )
                ELSE
                    l_gameFeatureUtil:updateMultiple_1( l_item )
                ENDIF
            ENDIF
            Self:f_sensorGameUpdateProcessor:process_1( Self:f_gameLayerManager )
            ::updateTouch_0()
            ::updateScreenButtonPaintable_0()
            Self:f_sensorGameUpdateProcessor:sendNotifications_1( Self:f_gameLayerManager )
        RECOVER USING jvcN118256
            IF ValType( jvcN118256 ) != "C"
                jvcN118256 := JR_Caught( jvcN118256 )
                IF JR_InstanceOf( jvcN118256, "Exception" )
                l_e := jvcN118256
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"itemStateChanged", l_e )
                ELSE
                    Break( jvcN118256 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD updateScreenButtonPaintable_0() CLASS AllBinaryGameCanvas
        Self:f_gameBehavior:updateScreenButtonPaintable_1( Self )
    RETURN NIL

    
METHOD updateScreenButtonPaintable2_0() CLASS AllBinaryGameCanvas
   LOCAL l_features
        l_features := Features_jcls():getInstance_0()
        IF l_features:isFeature_1( Self:f_touchFeatureFactory:f_AUTO_HIDE_SHOW_SCREEN_BUTTONS )
            ::setTouchPaintableP_1( ::getTouchButtonsPaintable_0() )
            ::setStartLevel_1( Self:f_gameLayerManager:getGameInfo_0():getCurrentLevel_0() )
        ELSEIF l_features:isFeature_1( Self:f_touchFeatureFactory:f_SHOW_SCREEN_BUTTONS )
            ::setTouchPaintableP_1( ::getTouchButtonsPaintable_0() )
        ELSEIF l_features:isFeature_1( Self:f_touchFeatureFactory:f_HIDE_SCREEN_BUTTONS )
            ::setTouchPaintableP_1( NullPaintable_jcls():getInstance_0() )
        ELSE
            ::setTouchPaintableP_1( NullPaintable_jcls():getInstance_0() )
        ENDIF
    RETURN NIL

    
METHOD getLayerManager_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_gameLayerManager

    
METHOD setLayerManager_1(l_layerManager) CLASS AllBinaryGameCanvas
        Self:f_gameLayerManager := l_layerManager
    RETURN NIL

    
METHOD isGameOver_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_gameOver

    
METHOD setGameOver_1(l_gameOver) CLASS AllBinaryGameCanvas
        Self:f_gameOver := l_gameOver
    RETURN NIL

    
METHOD processGameOver_0() CLASS AllBinaryGameCanvas
        PreLogUtil_jcls():put_3( Self:f_commonStrings:f_START, Self, Self:f_gameStrings:f_SET_GAME_OVER )
        ::setGameOver_1( .T. )
        ::removePauseCommand_0()
        ::setGameState_1( Self:f_gameStateFactory:f_SHOW_END_RESULT_GAME_STATE )
        ::setEndGamePaintable_1( ::getEndGameStatePaintable_0() )
    RETURN NIL

    
METHOD isHighScoreSubmitted_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_highScoreSubmitted

    
METHOD setHighScoreSubmitted_1(l_highScoreSubmitted) CLASS AllBinaryGameCanvas
        Self:f_highScoreSubmitted := l_highScoreSubmitted
        IF l_highScoreSubmitted
            Self:f_highScoresHelper:setSelectedHighScores_1( NullHighScoresSingletonFactory_jcls():getInstance_0() )
        ENDIF
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"isHighScoreSubmitted: " ):appendboolean_1( l_highScoreSubmitted ):toString_0(), Self, e"setHighScoreSubmitted" )
    RETURN NIL

    
METHOD getGameState_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_gameState

    
METHOD setGameState_1(l_gameState) CLASS AllBinaryGameCanvas
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_gameStrings:f_GAME_STATE ):append_1( Self:f_stringUtil:toString_1( l_gameState ) ):toString_0(), Self, Self:f_gameStrings:f_SET_GAME_STATE )
        Self:f_gameState := l_gameState
        Self:f_gameStateTimeHelper:setStartTimeTNT_0()
        ::updateEndGameProcessor_0()
        ::updateGameKeyEventProcessor_0()
        Self:f_gameBehavior:setGameState_1( Self )
    RETURN NIL

    
METHOD updateGameState_0() CLASS AllBinaryGameCanvas
   LOCAL l_gameAdState
        l_gameAdState := Self:f_gameAdStateFactory:getCurrentInstance_0()
        l_gameAdState:processAdState_2( Self:f_gameState, Self:f_gameLayerManager:getGameInfo_0():getGameType_0() )
        IF ( ! JR_Eq( Self:f_gameState, Self:f_gameStateFactory:f_PLAYING_GAME_STATE ) )
            l_gameAdState:processPageAdState_0()
        ENDIF
    RETURN NIL

    
METHOD updateGameKeyEventProcessor_0() CLASS AllBinaryGameCanvas
        IF ( ( ! JR_Eq( ::getGameState_0(), Self:f_gameStateFactory:f_PLAYING_GAME_STATE ) ) .OR. Self:f_isCheating )
        ELSE
        ENDIF
    RETURN NIL

    
METHOD removeAllGameKeyInputListenersOnBuild_0() CLASS AllBinaryGameCanvas
        ::removeAllGameKeyInputListeners_0()
    RETURN NIL

    
METHOD removeAllGameKeyInputListeners_0() CLASS AllBinaryGameCanvas
        Self:f_gameBehavior:removeAllGameKeyInputListeners_1( Self )
    RETURN NIL

    
METHOD removeAllGameKeyInputListeners2_0() CLASS AllBinaryGameCanvas
   LOCAL l_index, jvforN120974, l_playerGameInput
        Self:f_logUtil:putF_3( e"Remove PlayerInput Listeners", Self, e"removeAllGameKeyInputListeners" )
        l_index := JR_I32( Self:f_localPlayerGameInputList:size_0() - 1 )
        jvforN120974 := .T.
        DO WHILE IIF( jvforN120974, ( jvforN120974 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_playerGameInput := Self:f_localPlayerGameInputList:get_1( l_index )
            ::removeKeyInputListener_1( l_playerGameInput )
            l_playerGameInput:removeNonAIInputGameKeyEvents_0()
        ENDDO
    RETURN NIL

    
METHOD removeKeyInputListener_1(l_playerGameInput) CLASS AllBinaryGameCanvas
        Self:f_gameKeyEventHandler:removeListener_1( l_playerGameInput )
    RETURN NIL

    
METHOD updateEndGameProcessor_0() CLASS AllBinaryGameCanvas
        Self:f_gameBehavior:updateEndGameProcessor_1( Self )
    RETURN NIL

    
METHOD updateEndGameProcessor2_0() CLASS AllBinaryGameCanvas
        IF ( ( JR_Eq( ::getGameState_0(), Self:f_gameStateFactory:f_SHOW_END_RESULT_GAME_STATE ) ) .OR. ( JR_Eq( ::getGameState_0(), Self:f_gameStateFactory:f_SHOW_HIGH_SCORE_GAME_STATE ) ) )
            ::setEndGameProcessor_1( Self:f_realEndGameProcessor )
        ELSE
            ::setEndGameProcessor_1( Processor_jcls():getInstance_0() )
        ENDIF
    RETURN NIL

    
METHOD buildGameInit_1(l_isPortion) CLASS AllBinaryGameCanvas
    RETURN NIL

    
METHOD cleanupGame_0() CLASS AllBinaryGameCanvas
   LOCAL l_progressCanvas
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CLEANUP )
        l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
        l_progressCanvas:addNormalPortion_2( 10, e"Cleaning Up" )
        Self:f_primaryPlayerQueue:clear_0()
        Self:f_secondaryPlayerQueue:clear_0()
        GameLevelDisplayChangeEventListenersFactory_jcls():getInstance_0():clear_0()
    RETURN NIL

    
METHOD loadResourceLoadingLevel_1(l_resourceLoadingLevel) CLASS AllBinaryGameCanvas
   LOCAL l_gameInitializedEvent
        l_gameInitializedEvent := GameInitializationUtil_jcls():getInstance_0():f_EVENT
        l_gameInitializedEvent:setResourceLoadingLevel_1( l_resourceLoadingLevel )
        GameInitializedEventHandler_jcls():getInstance_0():fireEvent_1( l_gameInitializedEvent )
    RETURN NIL

    
METHOD loadResources_1(l_level) CLASS AllBinaryGameCanvas
   LOCAL l_gameInitializedEvent
        l_gameInitializedEvent := GameInitializationUtil_jcls():getInstance_0():f_EVENT
        l_gameInitializedEvent:setLevel_1( l_level )
        GameInitializedEventHandler_jcls():getInstance_0():fireEvent_1( l_gameInitializedEvent )
    RETURN NIL

    
METHOD updateColor_0() CLASS AllBinaryGameCanvas
    RETURN NIL

    
METHOD buildGame_1(l_portion) CLASS AllBinaryGameCanvas
   LOCAL l_progressCanvas, l_features
        Self:f_screenCapture:endRecording_0()
        Self:f_screenCapture:startRecording_0()
        l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
        l_features := Features_jcls():getInstance_0()
        l_progressCanvas:addNormalPortion_2( l_portion, e"Generic Build" )
        ::removeAllGameKeyInputListenersOnBuild_0()
        ::updateTouch_0()
        l_progressCanvas:addNormalPortion_2( l_portion, e"High Scores" )
        Self:f_highScoresFactoryInterface:fetchHighScores_2( Self:f_gameLayerManager:getGameInfo_0(), Self:f_highScoresHelper )
        ::setHighScoresPaintable_1( NullPaintable_jcls():getInstance_0() )
        l_progressCanvas:addNormalPortion_2( l_portion, e"Finishing." )
        ::getEndGameInfoP_0():update_2( ::getLayerManager_0():getGameInfo_0(), Self )
        Self:f_isSingleKeyRepeatableProcessing := l_features:isFeature_1( InputFeatureFactory_jcls():getInstance_0():f_SINGLE_KEY_REPEAT_PRESS )
        ::setGameOver_1( .F. )
        l_progressCanvas:addNormalPortion_2( l_portion, e"Finishing.." )
        ::updateColor_0()
        ::getStartIntermissionPaintable_0():update_0()
        IF ( ! ::isRunningInAnotherThread_0() )
            RETURN NIL
        ENDIF
        l_progressCanvas:addNormalPortion_2( l_portion, e"Finishing..." )
        IF ( ::isMainCanvas_0() .OR. ( ! ::isInitialized_0() ) )
            IF l_features:isFeature_1( MainFeatureFactory_jcls():getInstance_0():f_LOAD_ONDEMAND )
                IF ( ::getCustomCommandListener_0() != NIL )
                    l_progressCanvas:end_0()
                ENDIF
            ELSE
                l_progressCanvas:end_0()
            ENDIF
            ::setInitialized_1( .T. )
        ENDIF
        IF ( JR_Eq( ::getCustomCommandListener_0(), NullCommandListener_jcls():f_NULL_COMMAND_LISTENER ) )
            Self:f_logUtil:putF_3( e"Show Game Paintable in DemoCanvas Thread", Self, Self:f_BUILD_GAME )
            Self:f_gameCanvasStartListener:showGamePaintable_0()
        ELSE
            Self:f_logUtil:putF_3( e"No GameCanvasStartListener", Self, Self:f_BUILD_GAME )
        ENDIF
        Self:f_colorFillPaintable:setBasicColorP_1( Self:f_gameLayerManager:getBackgroundBasicColor_0() )
        Self:f_gameBehavior:buildGame_1( Self )
    RETURN NIL

    
METHOD buildGame2_0() CLASS AllBinaryGameCanvas
   LOCAL l_playerGameInput, l_index, jvforN123580
        PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_gameInputStrings:f_ENABLE_PLAYER_GAME_INPUTS ):appendint_1( Self:f_localPlayerGameInputList:size_0() ):toString_0(), Self, Self:f_BUILD_GAME )
        l_playerGameInput := NIL
        l_index := JR_I32( Self:f_localPlayerGameInputList:size_0() - 1 )
        jvforN123580 := .T.
        DO WHILE IIF( jvforN123580, ( jvforN123580 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_playerGameInput := Self:f_localPlayerGameInputList:get_1( l_index )
            PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_gameInputStrings:f_ENABLE_PLAYER_GAME_INPUT ):append_1( l_playerGameInput:toString_0() ):toString_0(), Self, Self:f_BUILD_GAME )
            l_playerGameInput:removeNonAIInputGameKeyEvents_0()
            ::addKeyInputListener_1( l_playerGameInput )
        ENDDO
    RETURN NIL

    
METHOD addKeyInputListener_1(l_playerGameInput) CLASS AllBinaryGameCanvas
        GameKeyEventHandler_jcls():getInstance_0():addListenerForPlayer_2( l_playerGameInput, l_playerGameInput:getPlayerInputId_0() )
    RETURN NIL

    
METHOD setGameCanvasStartListener_1(l_gameCanvasStartListener) CLASS AllBinaryGameCanvas
        Self:f_gameCanvasStartListener := l_gameCanvasStartListener
    RETURN NIL

    
METHOD loadState_0() CLASS AllBinaryGameCanvas
   LOCAL l_hashtable, l_levelAsString, l_level, l_gameInfo
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_LOAD )
        l_hashtable := ::getLoadStateHashtable_0()
        IF ( ( l_hashtable != NIL ) .AND. ( l_hashtable:size_0() > 0 ) )
            l_levelAsString := l_hashtable:get_1( GameInfo_jcls():f_LEVEL_NAME )
            l_level := Integer_jcls():valueOf_1( l_levelAsString ):intValue_0()
            l_gameInfo := Self:f_gameLayerManager:getGameInfo_0()
            l_gameInfo:setCurrentLevel_1( l_level )
        ENDIF
    RETURN NIL

    
METHOD getLoadStateHashtable_0() CLASS AllBinaryGameCanvas
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_commonLabels:f_START_LABEL ):append_1( Self:f_stringUtil:toString_1( Self:f_hashtable ) ):toString_0(), Self, e"getLoadStateHashtable" )
        RETURN Self:f_hashtable

    
METHOD setLoadStateHashtable_1(l_hashtable) CLASS AllBinaryGameCanvas
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_commonLabels:f_START_LABEL ):append_1( Self:f_stringUtil:toString_1( l_hashtable ) ):toString_0(), Self, e"setLoadStateHashtable" )
        Self:f_hashtable := l_hashtable
    RETURN NIL

    
METHOD getCurrentStateHashtable_0() CLASS AllBinaryGameCanvas
   LOCAL l_hashtable, l_level
        l_hashtable := Self:f_stdUtil:createHashtable_0()
        l_level := Self:f_gameLayerManager:getGameInfo_0():getCurrentLevel_0()
        l_hashtable:put_2( GameInfo_jcls():f_LEVEL_NAME:toString_0(), Integer_jcls():toString_1( l_level ) )
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"End: " ):append_1( Self:f_stringUtil:toString_1( l_hashtable ) ):toString_0(), Self, e"getCurrentStateHashtable" )
        RETURN l_hashtable

    
METHOD paintGameOver_1(l_graphics) CLASS AllBinaryGameCanvas
        ForcedLogUtil_jcls():log_2( Self:f_commonStrings:f_NOT_IMPLEMENTED, Self )
    RETURN NIL

    
METHOD draw_1_Graphics(l_graphics) CLASS AllBinaryGameCanvas
        Self:f_colorFillPaintable:paint_1( l_graphics )
        Self:f_basicSetColorUtil:setBasicColorP_2( l_graphics, Self:f_gameLayerManager:getForegroundBasicColor_0() )
        Self:f_gameSpecificPaintable:paint_1( l_graphics )
    RETURN NIL

    
METHOD clear_1(l_graphics) CLASS AllBinaryGameCanvas
        Self:f_colorFillPaintable:paint_1( l_graphics )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS AllBinaryGameCanvas
        Self:f_myFontProcessor:process_1( l_graphics )
        Self:f_baseGameStatistics:nextRefresh_0()
        ::draw_1( l_graphics )
        Self:f_menuPaintable:paint_1( l_graphics )
        Self:f_progressPaintable:paint_1( l_graphics )
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS AllBinaryGameCanvas
    RETURN NIL

    
METHOD processEndLevelIntermissionGameState_0() CLASS AllBinaryGameCanvas
    RETURN NIL

    
METHOD nonBotPaint_1(l_graphics) CLASS AllBinaryGameCanvas
        Self:f_endGamePaintable:paint_1( l_graphics )
        Self:f_intermissionPaintable:paint_1( l_graphics )
        ::paintIntermission_1( l_graphics )
        Self:f_touchPaintable:paint_1( l_graphics )
    RETURN NIL

    
METHOD paintIntermission_1(l_graphics) CLASS AllBinaryGameCanvas
    RETURN NIL

    
METHOD keyPressed_1(l_keyCode) CLASS AllBinaryGameCanvas
        ::keyPressedByDevice_2( l_keyCode, 0 )
    RETURN NIL

    
METHOD keyReleased_1(l_keyCode) CLASS AllBinaryGameCanvas
        ::keyReleasedByDevice_2( l_keyCode, 0 )
    RETURN NIL

    
METHOD keyRepeated_1(l_keyCode) CLASS AllBinaryGameCanvas
        ::keyRepeatedByDevice_2( l_keyCode, 0 )
    RETURN NIL

    
METHOD keyPressedByDevice_2(l_keyCode, l_deviceId) CLASS AllBinaryGameCanvas
        Self:f_inputProcessor:keyPressedByDevice_2( l_keyCode, l_deviceId )
    RETURN NIL

    
METHOD keyRepeatedByDevice_2(l_keyCode, l_deviceId) CLASS AllBinaryGameCanvas
        IF Self:f_isSingleKeyRepeatableProcessing
            Self:f_inputProcessor:keyPressedByDevice_2( l_keyCode, l_deviceId )
        ENDIF
    RETURN NIL

    
METHOD keyReleasedByDevice_2(l_keyCode, l_deviceId) CLASS AllBinaryGameCanvas
        Self:f_inputProcessor:keyReleasedByDevice_3( Self, l_keyCode, l_deviceId )
    RETURN NIL

    
METHOD handleRawKey_3(l_keyCode, l_deviceId, l_repeated) CLASS AllBinaryGameCanvas
    RETURN NIL

    
METHOD endProgress_1(l_isProgress) CLASS AllBinaryGameCanvas
   LOCAL l_portion, l_myCommandsFactory, l_progressCanvas
        l_portion := 30
        IF ( l_isProgress .AND. ::isMainCanvas_0() )
            l_myCommandsFactory := MyCommandsFactory_jcls():getInstance_0()
            l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
            l_progressCanvas:start_0()
            ::getCustomCommandListener_0():commandAction_2( l_myCommandsFactory:f_SET_DISPLAYABLE, l_progressCanvas )
            l_portion := 4
        ENDIF
        RETURN l_portion

    
METHOD processPlayingGame_0() CLASS AllBinaryGameCanvas
        Self:f_cheatProcessor:update_0()
        Self:f_sensorGameUpdateProcessor:getInputSensor_0():update_0()
        Self:f_gameInputProcessor:process_0()
        Self:f_gameLayerManager:process_0()
        Self:f_startIntermissionProcessor:process_0()
    RETURN NIL

    
METHOD threadInit_0() CLASS AllBinaryGameCanvas
    RETURN NIL

    
METHOD processGame_0() CLASS AllBinaryGameCanvas
        ::RunnableCanvas:process_0()
        IF AllBinaryMediaManager_jcls():update_0()
            IF ( ! Self:f_primaryPlayerQueue:process_0() )
                Self:f_secondaryPlayerQueue:process_0()
            ENDIF
        ENDIF
        Self:f_mainStateProcessor:process_0()
        Self:f_menuInputProcessor:processInputList_0()
        Self:f_endGameProcessor:process_0()
        Self:f_baseGameStatistics:nextFrame_0()
    RETURN NIL

    
METHOD notifyDonePainting_0() CLASS AllBinaryGameCanvas
        // synchronized
            Self:f_threadObjectUtil:notifyObject_1( Self )
    RETURN NIL

    
METHOD shouldWait_0() CLASS AllBinaryGameCanvas
   LOCAL l_features, l_openGLImageSpecificFactory
        l_features := Features_jcls():getInstance_0()
        IF AndroidUtil_jcls():isAndroid_0()
        ELSEIF l_features:isFeature_1( Self:f_openGLFeatureFactory:f_OPENGL_2D )
        ELSE
            IF l_features:isDefault_1( Self:f_openGLFeatureFactory:f_OPENGL )
                l_openGLImageSpecificFactory := OpenGLImageSpecificFactory_jcls():getInstance_0()
                DO WHILE l_openGLImageSpecificFactory:f_updating
                    JThread_jcls():sleep_1( Self:f_YIELD_SLEEP )
                ENDDO
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD run_0() CLASS AllBinaryGameCanvas
   LOCAL l_progressCanvas, l_gameAdState, jvcN128393, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START_RUNNABLE, Self, Self:f_commonStrings:f_RUN )
            l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
            l_progressCanvas:addNormalPortion_2( 50, e"Game Thread" )
            ::setCurrentThread_0()
            ::setRunning_1( .T. )
            IF ( JR_Eq( ::getCustomCommandListener_0(), NullCommandListener_jcls():f_NULL_COMMAND_LISTENER ) )
                JThread_jcls():sleep_1( Self:f_YIELD_SLEEP )
            ENDIF
            ::shouldWait_0()
            ::threadInit_0()
            IF ( JR_Eq( ::getCustomCommandListener_0(), NullCommandListener_jcls():f_NULL_COMMAND_LISTENER ) )
                JThread_jcls():sleep_1( Self:f_YIELD_SLEEP )
            ENDIF
            ::open_0()
            l_gameAdState := Self:f_gameAdStateFactory:getCurrentInstance_0()
            l_gameAdState:init_0()
            l_gameAdState:setGameIsReady_1( .T. )
            Self:f_gameBehavior:run_1( Self )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_END_RUNNABLE, Self, Self:f_commonStrings:f_RUN )
        RECOVER USING jvcN128393
            IF ValType( jvcN128393 ) != "C"
                jvcN128393 := JR_Caught( jvcN128393 )
                IF JR_InstanceOf( jvcN128393, "Exception" )
                l_e := jvcN128393
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN128393 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD run2_0() CLASS AllBinaryGameCanvas
   LOCAL l_features, l_currentDisplayableFactory
        l_features := Features_jcls():getInstance_0()
        IF ( l_features:isDefault_1( Self:f_openGLFeatureFactory:f_OPENGL_AS_GAME_THREAD ) .OR. J2MEUtil_jcls():isHTML_0() )
            IF l_features:isDefault_1( Self:f_openGLFeatureFactory:f_OPENGL_AS_GAME_THREAD )
                Self:f_logUtil:putF_3( Self:f_openGLFeatureFactory:f_OPENGL_AS_GAME_THREAD:getName_0(), Self, Self:f_commonStrings:f_RUN )
            ENDIF
            IF J2MEUtil_jcls():isHTML_0()
                Self:f_logUtil:putF_3( GraphicsStrings_jcls():getInstance_0():f_HTML, Self, Self:f_commonStrings:f_RUN )
            ENDIF
            l_currentDisplayableFactory := CurrentDisplayableFactory_jcls():getInstance_0()
            l_currentDisplayableFactory:setRunnable_1( Self:f_gameRunnable )
            l_currentDisplayableFactory:setDisplayable_1( Self )
            OpenGLThreadUtil_jcls():getInstance_0():onResume_0()
        ELSEIF l_features:isDefault_1( Self:f_openGLFeatureFactory:f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS )
            Self:f_logUtil:putF_3( Self:f_openGLFeatureFactory:f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS:getName_0(), Self, Self:f_commonStrings:f_RUN )
            OpenGLThreadUtil_jcls():getInstance_0():onResume_0()
            DO WHILE ::isRunning_0()
                ::run3_0()
            ENDDO
            ::end_0()
        ELSE
            Self:f_logUtil:putF_3( e"this thread", Self, Self:f_commonStrings:f_RUN )
            DO WHILE ::isRunning_0()
                ::run3_0()
            ENDDO
            ::end_0()
        ENDIF
    RETURN NIL

    
METHOD run3_0() CLASS AllBinaryGameCanvas
        Self:f_loopTimeHelper:setStartTime_1( Self:f_gameTickTimeDelayHelper:setStartTime_0() )
        Self:f_gameTickDisplayInfoSingleton:update_0()
        ::processGame_0()
        ::processLoopSleep_0()
    RETURN NIL

    
METHOD setRunning_1(l_running) CLASS AllBinaryGameCanvas
   LOCAL l_features, l_currentDisplayableFactory, jvcN130125, l_e
        ::RunnableCanvas:setRunning_1( l_running )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_features := Features_jcls():getInstance_0()
            IF l_running
            ELSE
                IF ( l_features:isDefault_1( Self:f_openGLFeatureFactory:f_OPENGL ) .OR. SWTUtil_jcls():f_isSWT )
                    IF ( ! JR_Eq( Self:f_gameLayerManager:getGameInfo_0():getGameType_0(), Self:f_gameTypeFactory:f_BOT ) )
                        l_currentDisplayableFactory := CurrentDisplayableFactory_jcls():getInstance_0()
                        l_currentDisplayableFactory:clearRunnable_0()
                    ENDIF
                    ::end_0()
                ENDIF
            ENDIF
        RECOVER USING jvcN130125
            IF ValType( jvcN130125 ) != "C"
                jvcN130125 := JR_Caught( jvcN130125 )
                IF JR_InstanceOf( jvcN130125, "Exception" )
                l_e := jvcN130125
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_SET_RUNNING, l_e )
                ELSE
                    Break( jvcN130125 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD end_0() CLASS AllBinaryGameCanvas
        Self:f_screenCapture:endRecording_0()
        Self:f_baseGameStatistics:add_1( StringMaker():jinit_StringMaker_0():append_1( Self:f_baseGameStatistics:toString_0() ):append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE ):toString_0() )
        Self:f_baseGameStatistics:init_0()
        Self:f_gameKeyEventHandler:removeListener_1( Self:f_cheatProcessor )
        ::close_0()
        ::removeAllGameKeyInputListeners_0()
        ::endGameThread_0()
    RETURN NIL

    
METHOD endGameThread_0() CLASS AllBinaryGameCanvas
   LOCAL l_gameAdState
        DisplayChangeEventHandler_jcls():getInstance_0():removeListener_1( Self )
        GameLevelDisplayChangeEventListenersFactory_jcls():getInstance_0():clear_0()
        l_gameAdState := Self:f_gameAdStateFactory:getCurrentInstance_0()
        l_gameAdState:notPlayingAdState_0()
    RETURN NIL

    
METHOD createHighScore_1(l_score) CLASS AllBinaryGameCanvas
   LOCAL l_gameInfo
        l_gameInfo := Self:f_gameLayerManager:getGameInfo_0()
        RETURN HighScore():jinit_HighScore_4( 0, e"NONE", GameInfo():jinit_GameInfo_5( l_gameInfo:getGameType_0(), l_gameInfo:getGameMode_0(), PlayerTypesFactory_jcls():getInstance_0():f_PLAYER_TYPE_ONE, 0, 0 ), l_score )

    
METHOD setHighScore_5(l_abeClientInformation, l_name, l_score, l_autoSubmit, l_isLast) CLASS AllBinaryGameCanvas
        Self:f_gameBehavior:setHighScore_6( l_abeClientInformation, Self, l_name, l_score, l_autoSubmit, l_isLast )
    RETURN NIL

    
METHOD setHighScore2_5(l_abeClientInformation, l_name, l_score, l_autoSubmit, l_isLast) CLASS AllBinaryGameCanvas
   LOCAL l_highScore, l_textBox
        l_highScore := ::createHighScore_1( l_score )
        l_textBox := HighScoreTextBox():jinit_HighScoreTextBox_9( Self:f_highScoresFactoryInterface, Self:f_highScoresHelper, l_abeClientInformation, Self:f_gameLayerManager:getGameInfo_0(), ::getCustomCommandListener_0(), l_name, l_highScore, Self:f_gameLayerManager:getBackgroundBasicColor_0(), Self:f_gameLayerManager:getForegroundBasicColor_0() )
        IF l_isLast
            ::getCustomCommandListener_0():commandAction_2( GameCommandsFactory_jcls():getInstance_0():f_SET_MENU_DISPLAYABLE, l_textBox )
        ENDIF
        IF l_autoSubmit
            SecondaryThreadPool_jcls():getInstance_0():runTask_1( SaveHighScoreRunnable():jinit_SaveHighScoreRunnable_2( l_isLast, l_textBox ) )
        ENDIF
    RETURN NIL

    
METHOD getGameStateTimeHelper_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_gameStateTimeHelper

    
METHOD setInitialized_1(l_initialized) CLASS AllBinaryGameCanvas
        Self:f_initialized := l_initialized
    RETURN NIL

    
METHOD isInitialized_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_initialized

    
METHOD getSourceId_0() CLASS AllBinaryGameCanvas
        RETURN AllBinaryGameCanvas_jcls():f_id

    
METHOD setProgressPaintable_1(l_paintable) CLASS AllBinaryGameCanvas
        Self:f_progressPaintable := l_paintable
    RETURN NIL

    
METHOD getStartIntermissionInterface_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_startIntermissionInterface

    
METHOD getEndLevelIntermissionInterface_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_endLevelIntermissionInterface

    
METHOD setTouchPaintableP_1(l_paintable) CLASS AllBinaryGameCanvas
        Self:f_touchPaintable := l_paintable
    RETURN NIL

    
METHOD getTouchPaintableP_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_touchPaintable

    
METHOD setEndGamePaintable_1(l_endGamePaintable) CLASS AllBinaryGameCanvas
        Self:f_endGamePaintable := l_endGamePaintable
    RETURN NIL

    
METHOD getEndGamePaintable_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_endGamePaintable

    
METHOD setIntermissionPaintable_1(l_intermissionPaintable) CLASS AllBinaryGameCanvas
        Self:f_intermissionPaintable := l_intermissionPaintable
    RETURN NIL

    
METHOD getIntermissionPaintable_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_intermissionPaintable

    
METHOD getEndGameInfoP_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_endGameInfo

    
METHOD setHighScoresPaintable_1(l_highScoresPaintable) CLASS AllBinaryGameCanvas
        Self:f_highScoresPaintable := l_highScoresPaintable
    RETURN NIL

    
METHOD getHighScoresPaintable_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_highScoresPaintable

    
METHOD getRealHighScoresPaintable_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_realHighScoresPaintable

    
METHOD clearPlayerGameInputList_0() CLASS AllBinaryGameCanvas
   LOCAL l_playerGameInput, l_index, jvforN133033
        l_playerGameInput := NIL
        l_index := JR_I32( Self:f_localPlayerGameInputList:size_0() - 1 )
        jvforN133033 := .T.
        DO WHILE IIF( jvforN133033, ( jvforN133033 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_playerGameInput := Self:f_localPlayerGameInputList:get_1( l_index )
            Self:f_gameKeyEventHandler:removeListener_1( l_playerGameInput )
        ENDDO
        Self:f_localPlayerGameInputList:clear_0()
    RETURN NIL

    
METHOD addPlayerGameInput_1(l_playerGameInput) CLASS AllBinaryGameCanvas
        Self:f_localPlayerGameInputList:add_1( l_playerGameInput )
    RETURN NIL

    
METHOD setMenuInputProcessor_1(l_menuInputProcessor) CLASS AllBinaryGameCanvas
        Self:f_menuInputProcessor := l_menuInputProcessor
    RETURN NIL

    
METHOD getMenuInputProcessor_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_menuInputProcessor

    
METHOD getMenuForm_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_menuForm

    
METHOD setMenuForm_1(l_menuForm) CLASS AllBinaryGameCanvas
        Self:f_menuForm := l_menuForm
    RETURN NIL

    
METHOD getStartLevel_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_startLevel

    
METHOD setStartLevel_1(l_startLevel) CLASS AllBinaryGameCanvas
        Self:f_startLevel := l_startLevel
    RETURN NIL

    
METHOD setTouchButtonsPaintable_1(l_touchButtonsPaintable) CLASS AllBinaryGameCanvas
        Self:f_touchButtonsPaintable := l_touchButtonsPaintable
    RETURN NIL

    
METHOD getTouchButtonsPaintable_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_touchButtonsPaintable

    
METHOD setGameInputProcessor_1(l_gameInputProcessor) CLASS AllBinaryGameCanvas
        Self:f_gameInputProcessor := l_gameInputProcessor
    RETURN NIL

    
METHOD getGameInputProcessor_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_gameInputProcessor

    
METHOD setEndGameProcessor_1(l_endGameProcessor) CLASS AllBinaryGameCanvas
        Self:f_endGameProcessor := l_endGameProcessor
    RETURN NIL

    
METHOD getEndGameProcessor_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_endGameProcessor

    
METHOD setEndGameStatePaintable_1(l_endGameStatePaintable) CLASS AllBinaryGameCanvas
        Self:f_endGameStatePaintable := l_endGameStatePaintable
    RETURN NIL

    
METHOD getEndGameStatePaintable_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_endGameStatePaintable

    
METHOD setNonBotPaintableP_1(l_nonBotPaintable) CLASS AllBinaryGameCanvas
        Self:f_nonBotPaintable := l_nonBotPaintable
    RETURN NIL

    
METHOD getNonBotPaintableP_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_nonBotPaintable

    
METHOD setStartIntermissionPaintable_1(l_startIntermissionPaintable) CLASS AllBinaryGameCanvas
        Self:f_startIntermissionPaintable := l_startIntermissionPaintable
    RETURN NIL

    
METHOD getStartIntermissionPaintable_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_startIntermissionPaintable

    
METHOD setMainStateProcessor_1(l_mainStateProcessor) CLASS AllBinaryGameCanvas
        Self:f_mainStateProcessor := l_mainStateProcessor
    RETURN NIL

    
METHOD getMainStateProcessor_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_mainStateProcessor

    
METHOD setProcessGameProcessor_1(l_processGameProcessor) CLASS AllBinaryGameCanvas
        Self:f_processGameProcessor := l_processGameProcessor
    RETURN NIL

    
METHOD getProcessGameProcessor_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_processGameProcessor

    
METHOD setOpenMenuPaintable_1(l_openMenuPaintable) CLASS AllBinaryGameCanvas
        Self:f_openMenuPaintable := l_openMenuPaintable
    RETURN NIL

    
METHOD getOpenMenuPaintable_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_openMenuPaintable

    
METHOD setPopupMenuInputProcessor_1(l_popupMenuInputProcessor) CLASS AllBinaryGameCanvas
        Self:f_popupMenuInputProcessor := l_popupMenuInputProcessor
    RETURN NIL

    
METHOD getPopupMenuInputProcessor_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_popupMenuInputProcessor

    
METHOD getSensorGameUpdateProcessor_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_sensorGameUpdateProcessor

    
METHOD getRawGameInputProcessor_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_rawGameInputProcessor

    
METHOD getRawInputProcessor_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_rawInputProcessor

    
METHOD setInputProcessor_1(l_inputProcessor) CLASS AllBinaryGameCanvas
        Self:f_inputProcessor := l_inputProcessor
    RETURN NIL

    
METHOD getInputProcessor_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_inputProcessor

    
METHOD setMenuPaintable_1(l_menuPaintable) CLASS AllBinaryGameCanvas
        Self:f_menuPaintable := l_menuPaintable
    RETURN NIL

    
METHOD getMenuPaintable_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_menuPaintable

    
METHOD setFormPaintable_1(l_formPaintable) CLASS AllBinaryGameCanvas
        Self:f_formPaintable := l_formPaintable
    RETURN NIL

    
METHOD getFormPaintable_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_formPaintable

    
METHOD setGameSpecificPaintableP_1(l_gameSpecificPaintable) CLASS AllBinaryGameCanvas
        Self:f_gameSpecificPaintable := l_gameSpecificPaintable
    RETURN NIL

    
METHOD getGameSpecificPaintableP_0() CLASS AllBinaryGameCanvas
        RETURN Self:f_gameSpecificPaintable

    
METHOD isSingleThread_0() CLASS AllBinaryGameCanvas
        RETURN ( OpenGLFeatureUtil_jcls():getInstance_0():isAnyThreed_0() .OR. SWTUtil_jcls():f_isSWT )

    
METHOD isRunningInAnotherThread_0() CLASS AllBinaryGameCanvas
   LOCAL l_features, l_openGLFeatureFactory
        l_features := Features_jcls():getInstance_0()
        l_openGLFeatureFactory := OpenGLFeatureFactory_jcls():getInstance_0()
        IF l_features:isDefault_1( l_openGLFeatureFactory:f_OPENGL_AS_GAME_THREAD )
            RETURN .T.
        ELSE
            RETURN ::isRunning_0()
        ENDIF
    RETURN NIL

    
METHOD getType_0() CLASS AllBinaryGameCanvas
        RETURN AllBinaryGameCanvas_jcls():f_TYPE

    
METHOD getTitle_0() CLASS AllBinaryGameCanvas
        RETURN ::RunnableCanvas:getTitle_0()

    
METHOD isPaused_0() CLASS AllBinaryGameCanvas
        RETURN ::RunnableCanvas:isPaused_0()


METHOD draw_1_GL(a1) CLASS AllBinaryGameCanvas
    RETURN __objSendMsg( ::RunnableCanvas, "draw_1_GL", a1 )

METHOD draw_1(a1) CLASS AllBinaryGameCanvas
    IF JR_IsA(a1, "Graphics")
        RETURN ::draw_1_Graphics(a1)
    ENDIF
    RETURN ::draw_1_GL(a1)


