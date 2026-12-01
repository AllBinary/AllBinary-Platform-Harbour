// Generated Code Do Not Modify
// package org.allbinary.game.score.displayable
#include "hbclass.ch"

CREATE CLASS HighScoresCanvas INHERIT GameCommandCanvas
   VAR f_paintable
   VAR f_highScoreCommandsFactory
   VAR f_waitPaintable
   VAR f_highScoresPaintable
   VAR f_highScoresFactoryInterface
   VAR f_colorFillPaintable
   VAR f_highScoresHelper
   VAR f_gameInfo
   VAR f_highScoresCanvasInputProcessor
   VAR f_currentCommand
   VAR f_hasPainted INIT .F.
   METHOD initFields_HighScoresCanvas()
   METHOD jifaces()
   METHOD jinit_HighScoresCanvas_6(l_commandListener, l_allBinaryGameLayerManager, l_gameInfo, l_paintable, l_highScoresFactoryInterface, l_highScoresCanvasInputProcessor_fec274c3ea)
   METHOD initCommands_1(l_cmdListener)
   METHOD open_0()
   METHOD close_0()
   METHOD paint_1(l_graphics)
   METHOD executeUpdate_0()
   METHOD getHighScoresPaintable_0()
   METHOD setHighScoresArray_1(l_highScoresArray)
   METHOD updateCommand_1(l_command)
   METHOD getGameInfo_0()
   METHOD setPaintable_1(l_paintable)
ENDCLASS

CREATE CLASS HighScoresCanvas_jstatics
   VAR f_NAME INIT e"HighScoresCanvas"
   METHOD jclinit()
ENDCLASS

FUNCTION HighScoresCanvas_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoresCanvas_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoresCanvas_jstatics
   RETURN Self

METHOD initFields_HighScoresCanvas() CLASS HighScoresCanvas
   HighScoresCanvas_jcls()
    ::f_paintable := NullPaintable_jcls():getInstance_0()
    ::f_highScoreCommandsFactory := HighScoreCommandsFactory_jcls():getInstance_0()
    ::f_waitPaintable := SimpleTextPaintable():jinit_SimpleTextPaintable_2( Self:f_commonStrings:f_PLEASE_WAIT_FOR_SERVER, BasicColorFactory_jcls():getInstance_0():f_WHITE )
    ::f_highScoresHelper := HighScoresHelperBase():jinit_HighScoresHelperBase_0()
    ::f_currentCommand := Self:f_highScoreCommandsFactory:f_HIGH_SCORE_COMMANDS[ 1 ]
    ::f_hasPainted := .F.
   RETURN Self

METHOD jifaces() CLASS HighScoresCanvas
   RETURN " HighScoresResultsListener " + ::GameCommandCanvas:jifaces()

    
METHOD jinit_HighScoresCanvas_6(l_commandListener, l_allBinaryGameLayerManager, l_gameInfo, l_paintable, l_highScoresFactoryInterface, l_highScoresCanvasInputProcessor_fec274c3ea) CLASS HighScoresCanvas
        ::GameCommandCanvas:jinit_GameCommandCanvas_4( l_commandListener, HighScoresCanvas_jcls():f_NAME, l_allBinaryGameLayerManager:getBackgroundBasicColor_0(), l_allBinaryGameLayerManager:getForegroundBasicColor_0() )
        ::initFields_HighScoresCanvas()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        Self:f_highScoresPaintable := l_paintable
        Self:f_highScoresFactoryInterface := l_highScoresFactoryInterface
        Self:f_highScoresCanvasInputProcessor := l_highScoresCanvasInputProcessor_fec274c3ea:getInstance_1( Self )
        Self:f_gameInfo := l_gameInfo
        Self:f_waitPaintable:setBasicColorP_1( l_allBinaryGameLayerManager:getForegroundBasicColor_0() )
        ::getHighScoresPaintable_0():setBasicColorP_1( l_allBinaryGameLayerManager:getForegroundBasicColor_0() )
        Self:f_colorFillPaintable := ColorFillPaintableFactory_jcls():getInstance_0():getInstance_2( l_allBinaryGameLayerManager:getBackgroundBasicColor_0(), .F. )
        IF ( Len( Self:f_highScoresHelper:getHighScoresArray_0() ) == Len( NoHighScoresFactory_jcls():getInstance_0():f_NO_HIGH_SCORES ) )
            ::setPaintable_1( Self:f_waitPaintable )
        ELSE
            Self:f_logUtil:putF_3( e"Show HighScores that are already loaded", Self, Self:f_commonStrings:f_CONSTRUCTOR )
            ::updateCommand_1( Self:f_currentCommand )
            ::setPaintable_1( ::getHighScoresPaintable_0() )
        ENDIF
        SecondaryThreadPool_jcls():getInstance_0():runTask_1( HighScoreRunnable():jinit_HighScoreRunnable_1( Self ) )
   RETURN Self

    
METHOD initCommands_1(l_cmdListener) CLASS HighScoresCanvas
        ::removeAllCommands_0()
        ::addCommand_1( GameCommandsFactory_jcls():getInstance_0():f_CLOSE_AND_SHOW_GAME_CANVAS )
        ::setCommandListener_1( l_cmdListener )
    RETURN NIL

    
METHOD open_0() CLASS HighScoresCanvas
        ::GameCommandCanvas:open_0()
        Self:f_highScoresCanvasInputProcessor:open_0()
    RETURN NIL

    
METHOD close_0() CLASS HighScoresCanvas
        ::GameCommandCanvas:close_0()
        Self:f_highScoresCanvasInputProcessor:close_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS HighScoresCanvas
        Self:f_colorFillPaintable:paint_1( l_graphics )
        Self:f_paintable:paint_1( l_graphics )
        IF ( ! JR_Eq( Self:f_waitPaintable, Self:f_paintable ) )
            Self:f_highScoresCanvasInputProcessor:paint_1( l_graphics )
        ENDIF
        ::GameCommandCanvas:paint_1( l_graphics )
        Self:f_hasPainted := .T.
    RETURN NIL

    
METHOD executeUpdate_0() CLASS HighScoresCanvas
   LOCAL jvcN85937, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_highScoresFactoryInterface:fetchHighScores_2( ::getGameInfo_0(), Self )
        RECOVER USING jvcN85937
            IF ValType( jvcN85937 ) != "C"
                jvcN85937 := JR_Caught( jvcN85937 )
                IF JR_InstanceOf( jvcN85937, "Exception" )
                l_e := jvcN85937
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_UPDATE, l_e )
                ELSE
                    Break( jvcN85937 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getHighScoresPaintable_0() CLASS HighScoresCanvas
        RETURN Self:f_highScoresPaintable

    
METHOD setHighScoresArray_1(l_highScoresArray) CLASS HighScoresCanvas
   LOCAL jvcN86166, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( l_highScoresArray != NIL )
                Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_commonStrings:f_START ):appendint_1( Len( l_highScoresArray ) ):toString_0(), Self, e"setHighScoresArray" )
            ELSE
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"setHighScoresArray" )
            ENDIF
            Self:f_highScoresHelper:setHighScoresArray_1( l_highScoresArray )
            ::updateCommand_1( Self:f_currentCommand )
            ::setPaintable_1( ::getHighScoresPaintable_0() )
        RECOVER USING jvcN86166
            IF ValType( jvcN86166 ) != "C"
                jvcN86166 := JR_Caught( jvcN86166 )
                IF JR_InstanceOf( jvcN86166, "Exception" )
                l_e := jvcN86166
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_UPDATE, l_e )
                ELSE
                    Break( jvcN86166 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD updateCommand_1(l_command) CLASS HighScoresCanvas
   LOCAL l_gameCommandsFactory, l_index, l_nextIndex, l_highScoresArray
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_commonStrings:f_START ):append_1( Self:f_stringUtil:toString_1( l_command ) ):toString_0(), Self, Self:f_commonStrings:f_UPDATE )
        l_gameCommandsFactory := GameCommandsFactory_jcls():getInstance_0()
        IF Self:f_highScoreCommandsFactory:isHighScoreCommand_1( l_command )
            l_index := Self:f_highScoreCommandsFactory:getIndex_1( l_command )
            l_nextIndex := JR_I32( l_index + 1 )
            l_highScoresArray := Self:f_highScoresHelper:getHighScoresArray_0()
            IF ( l_nextIndex >= Len( l_highScoresArray ) )
                l_nextIndex := 0
            ENDIF
            IF ( Len( l_highScoresArray ) > 0 )
                ::getHighScoresPaintable_0():setHighScores_1( l_highScoresArray[ l_index + 1 ] )
            ELSE
                ::getHighScoresPaintable_0():setHighScores_1( NullHighScoresSingletonFactory_jcls():getInstance_0() )
            ENDIF
            IF ( l_index != l_nextIndex )
                ::removeAllCommands_0()
                ::addCommand_1( l_gameCommandsFactory:f_CLOSE_AND_SHOW_GAME_CANVAS )
                ::addCommand_1( Self:f_highScoreCommandsFactory:f_HIGH_SCORE_COMMANDS[ l_nextIndex + 1 ] )
            ENDIF
        ENDIF
        Self:f_currentCommand := l_command
        ::close_0()
        ::GameCommandCanvas:initMenu_0()
        ::open_0()
        Self:f_repaintBehavior:onChangeRepaint_1( Self )
    RETURN NIL

    
METHOD getGameInfo_0() CLASS HighScoresCanvas
        RETURN Self:f_gameInfo

    
METHOD setPaintable_1(l_paintable) CLASS HighScoresCanvas
        Self:f_paintable := l_paintable
        Self:f_repaintBehavior:onChangeRepaint_1( Self )
    RETURN NIL



