// Generated Code Do Not Modify
// package org.allbinary.graphics.canvas.transition.progress
#include "hbclass.ch"

CREATE CLASS ProgressCanvas INHERIT RunnableCanvas
   VAR f_hasPainted INIT .F.
   VAR f_backgroundBasicColor
   VAR f_GAUGE_PAINTABLE
   VAR f_maxValue INIT 0.0
   VAR f_gauge
   VAR f_TEXT_4
   VAR f_updateMyFontProcessor
   VAR f_myFontProcessor
   VAR f_allbinaryMidlet
   VAR f_value INIT 0.0
   VAR f_text_0
   VAR f_background INIT .F.
   VAR f_paintable
   VAR f_inProgress INIT .F.
   VAR f_IN_GAME_PROCESSOR
   VAR f_inGameProcessor
   VAR f_progressEndListener
   VAR f_backgroundLabel
   VAR f_START_BACKGROUND
   VAR f_ADD_PORTION
   VAR f_ADD_EARLY_PORTION
   METHOD initFields_ProgressCanvas()
   METHOD jifaces()
   METHOD jinit_ProgressCanvas_3(l_title, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD updateMeasurement_1(l_graphics)
   METHOD init_1(l_gameMidlet)
   METHOD update_1(l_graphics)
   METHOD initCommands_1(l_cmdListener)
   METHOD getMaxValue_0()
   METHOD start_0()
   METHOD startBackground_1(l_background)
   METHOD endActual_0()
   METHOD inGame_0()
   METHOD end_0()
   METHOD endFromInitialLazyLoadingComplete_0()
   METHOD isInGame_0()
   METHOD endIfPaintedSinceStart_0()
   METHOD addEarlyPortion_3(l_value, l_text, l_index)
   METHOD addPortion_3(l_value, l_text, l_index)
   METHOD addNormalPortion_2(l_value, l_text)
   METHOD setValue_1(l_value)
   METHOD paint_1(l_graphics)
   METHOD paint2_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
   METHOD getValue_0()
   METHOD setText_1(l_text)
   METHOD getText_0()
   METHOD setBackground_1(l_background)
   METHOD isBackground_0()
ENDCLASS

CREATE CLASS ProgressCanvas_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ProgressCanvas_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProgressCanvas_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProgressCanvas_jstatics
   RETURN Self

METHOD initFields_ProgressCanvas() CLASS ProgressCanvas
   ProgressCanvas_jcls()
    ::f_GAUGE_PAINTABLE := ProgressPaintable():jinit_ProgressPaintable_1( Self )
    ::f_maxValue := JR_F32( 100.0 )
    ::f_TEXT_4 := Self:f_commonStrings:f_LOADING
    ::f_updateMyFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_myFontProcessor := Self:f_updateMyFontProcessor
    ::f_allbinaryMidlet := AllBinaryMidlet_jcls():getNullInstance_0()
    ::f_text_0 := Self:f_TEXT_4
    ::f_background := .T.
    ::f_paintable := Self:f_GAUGE_PAINTABLE
    ::f_inProgress := .F.
    ::f_IN_GAME_PROCESSOR := ProgressCanvas_ProgressCanvas_An_1bf72547c3():jinit_ProgressCanvas_ProgressCan_8c2315ab19()
    ::f_inGameProcessor := Processor_jcls():getInstance_0()
    ::f_progressEndListener := ProgressEndListener_jcls():f_instance
    ::f_backgroundLabel := e"Background AI Game Loading..."
    ::f_START_BACKGROUND := e"startBackground"
    ::f_ADD_PORTION := e"addPortion"
    ::f_ADD_EARLY_PORTION := e"addEarlyPortion"
   RETURN Self

METHOD jifaces() CLASS ProgressCanvas
   RETURN " PaintableInterface UpdateMyFontInterface " + ::RunnableCanvas:jifaces()

    
METHOD jinit_ProgressCanvas_3(l_title, l_backgroundBasicColor, l_foregroundBasicColor) CLASS ProgressCanvas
        ::RunnableCanvas:jinit_RunnableCanvas_3( NullCommandListener_jcls():f_NULL_COMMAND_LISTENER, CanvasStrings_jcls():getInstance_0():f_EMPTY_CHILD_NAME_LIST, .F. )
        ::initFields_ProgressCanvas()
        Self:f_backgroundBasicColor := l_backgroundBasicColor
        Self:f_gauge := ABCustomGaugeItem():jinit_ABCustomGaugeItem_5( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, JR_D2I( Self:f_maxValue ), 0, l_backgroundBasicColor, l_foregroundBasicColor )
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS ProgressCanvas
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        Self:f_gauge:setHeight_1( JR_I32( l_font:getHeight_0() + 2 ) )
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD init_1(l_gameMidlet) CLASS ProgressCanvas
        Self:f_allbinaryMidlet := l_gameMidlet
    RETURN NIL

    
METHOD update_1(l_graphics) CLASS ProgressCanvas
    RETURN NIL

    
METHOD initCommands_1(l_cmdListener) CLASS ProgressCanvas
    RETURN NIL

    
METHOD getMaxValue_0() CLASS ProgressCanvas
        RETURN Self:f_maxValue

    
METHOD start_0() CLASS ProgressCanvas
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_START_METHOD_NAME )
        ::setBackground_1( .T. )
        Self:f_gauge:setHeight_1( 30 )
        Self:f_gauge:setLabel_1( Self:f_commonStrings:f_PLEASE_WAIT )
        ::setText_1( Self:f_TEXT_4 )
        ::setValue_1( 0 )
        Self:f_inGameProcessor := Processor_jcls():getInstance_0()
        Self:f_paintable := Self:f_GAUGE_PAINTABLE
        Self:f_inProgress := .T.
    RETURN NIL

    
METHOD startBackground_1(l_background) CLASS ProgressCanvas
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_START_BACKGROUND )
        ::setBackground_1( l_background )
        Self:f_myFontProcessor := Self:f_updateMyFontProcessor
        Self:f_gauge:setLabel_1( Self:f_backgroundLabel )
        ::setText_1( Self:f_TEXT_4 )
        ::setValue_1( 0 )
        Self:f_inGameProcessor := Processor_jcls():getInstance_0()
        Self:f_paintable := Self:f_GAUGE_PAINTABLE
    RETURN NIL

    
METHOD endActual_0() CLASS ProgressCanvas
        Self:f_allbinaryMidlet:commandAction_2( GameCommandsFactory_jcls():getInstance_0():f_SHOW_GAME_CANVAS, NullCanvas_jcls():f_NULL_CANVAS )
        Self:f_inProgress := .F.
        ::inGame_0()
    RETURN NIL

    
METHOD inGame_0() CLASS ProgressCanvas
        Self:f_progressEndListener:onEndEvent_0()
        Self:f_inGameProcessor := Self:f_IN_GAME_PROCESSOR
    RETURN NIL

    
METHOD end_0() CLASS ProgressCanvas
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_END_METHOD_NAME )
        Self:f_gauge:setValue_1( ::getMaxValue_0() )
        ::endActual_0()
        Self:f_paintable := NullPaintable_jcls():getInstance_0()
    RETURN NIL

    
METHOD endFromInitialLazyLoadingComplete_0() CLASS ProgressCanvas
        Self:f_progressEndListener:onEndEvent_0()
        Self:f_gauge:setValue_1( ::getMaxValue_0() )
        Self:f_inGameProcessor := Self:f_IN_GAME_PROCESSOR
    RETURN NIL

    
METHOD isInGame_0() CLASS ProgressCanvas
        IF ( JR_Eq( Self:f_inGameProcessor, Self:f_IN_GAME_PROCESSOR ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD endIfPaintedSinceStart_0() CLASS ProgressCanvas
    RETURN NIL

    
METHOD addEarlyPortion_3(l_value, l_text, l_index) CLASS ProgressCanvas
        ::setText_1( StringMaker():jinit_StringMaker_0():append_1( l_text ):append_1( SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( l_index ):toString_0() ):toString_0() )
        Self:f_gauge:setValue_1( ( Self:f_gauge:getValue_0() + JR_F32( JR_FDiv( ::getMaxValue_0(), JR_F32( l_value ) ) ) ) )
    RETURN NIL

    
METHOD addPortion_3(l_value, l_text, l_index) CLASS ProgressCanvas
        ::setText_1( StringMaker():jinit_StringMaker_0():append_1( l_text ):append_1( SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( l_index ):toString_0() ):toString_0() )
        PreLogUtil_jcls():put_3( Self:f_text_0, Self, Self:f_ADD_PORTION )
        Self:f_gauge:setValue_1( ( Self:f_gauge:getValue_0() + JR_F32( JR_FDiv( ::getMaxValue_0(), JR_F32( l_value ) ) ) ) )
    RETURN NIL

    
METHOD addNormalPortion_2(l_value, l_text) CLASS ProgressCanvas
        IF ( ! JR_Eq( Self:f_text_0, l_text ) )
            PreLogUtil_jcls():put_3( l_text, Self, Self:f_ADD_PORTION )
        ENDIF
        ::setText_1( l_text )
        Self:f_gauge:setValue_1( ( Self:f_gauge:getValue_0() + JR_F32( JR_FDiv( ::getMaxValue_0(), JR_F32( l_value ) ) ) ) )
    RETURN NIL

    
METHOD setValue_1(l_value) CLASS ProgressCanvas
        Self:f_value := JR_F32( l_value )
        Self:f_gauge:setValue_1( JR_F32( l_value ) )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS ProgressCanvas
        Self:f_paintable:paint_1( l_graphics )
    RETURN NIL

    
METHOD paint2_1(l_graphics) CLASS ProgressCanvas
        Self:f_myFontProcessor:process_1( l_graphics )
        l_graphics:setColor_1( Self:f_backgroundBasicColor:intValue_0() )
        l_graphics:fillRect_4( 0, 0, Self:f_displayInfo:getLastWidth_0(), Self:f_displayInfo:getLastHeight_0() )
        Self:f_gauge:paintXY_3( l_graphics, 0, 0 )
        Self:f_hasPainted := .T.
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS ProgressCanvas
    RETURN NIL

    
METHOD getValue_0() CLASS ProgressCanvas
        RETURN Self:f_value

    
METHOD setText_1(l_text) CLASS ProgressCanvas
        Self:f_text_0 := l_text
    RETURN NIL

    
METHOD getText_0() CLASS ProgressCanvas
        RETURN Self:f_text_0

    
METHOD setBackground_1(l_background) CLASS ProgressCanvas
        Self:f_background := l_background
    RETURN NIL

    
METHOD isBackground_0() CLASS ProgressCanvas
        RETURN Self:f_background


CREATE CLASS ProgressCanvas_ProgressCanvas_An_1bf72547c3 INHERIT Processor
   VAR f_pathFindingThreadPool
   MESSAGE initFields_ProgressCanvas_Progre_cb7264d76f METHOD jm1()
   MESSAGE jinit_ProgressCanvas_ProgressCan_8c2315ab19 METHOD jm2()
   METHOD process_0()
ENDCLASS

CREATE CLASS ProgressCanvas_ProgressCanvas_An_1bf72547c3_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ProgressCanvas_ProgressCanvas_An_1bf72547c3_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProgressCanvas_ProgressCanvas_An_1bf72547c3_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProgressCanvas_ProgressCanvas_An_1bf72547c3_jstatics
   RETURN Self

METHOD jm1() CLASS ProgressCanvas_ProgressCanvas_An_1bf72547c3
   ProgressCanvas_ProgressCanvas_An_1bf72547c3_jcls()
   RETURN Self

        
METHOD jm2() CLASS ProgressCanvas_ProgressCanvas_An_1bf72547c3
            ::Processor:jinit_Processor_0(  )
            ::initFields_ProgressCanvas_Progre_cb7264d76f()
            Self:f_pathFindingThreadPool := PathFindingThreadPool_jcls():getInstance_0()
   RETURN Self

        
METHOD process_0() CLASS ProgressCanvas_ProgressCanvas_An_1bf72547c3
            Self:f_pathFindingThreadPool:runAPriorityTask_0()
        RETURN NIL



