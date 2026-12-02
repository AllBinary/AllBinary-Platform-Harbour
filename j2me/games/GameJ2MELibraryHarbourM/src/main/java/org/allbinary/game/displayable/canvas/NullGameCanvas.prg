// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS NullGameCanvas INHERIT AllBinaryGameCanvas
   VAR f_runningNull INIT .F.
   METHOD initFields_NullGameCanvas()
   METHOD jinit_NullGameCanvas_1(l_gameLayerManager)
   METHOD isGameOver_0()
   METHOD setRunning_1(l_running)
   METHOD isRunning_0()
   METHOD pause_0()
   METHOD unPause_0()
   METHOD initCommands_1(l_cmdListener)
   METHOD buildGameInit_1(l_isProgress)
   METHOD draw_1_Graphics(l_graphics)
   METHOD run_0()
   METHOD getType_0()
   METHOD draw_1_GL(a1)
   METHOD draw_1(a1)
ENDCLASS

CREATE CLASS NullGameCanvas_jstatics
   VAR f_instance
   VAR f_NO_GAME INIT e"No Background Game"
   VAR f_TYPE INIT 1
   METHOD jclinit()
   METHOD createNull_0()
   METHOD getInstance_0()
   METHOD createCanvas_1(l_gameLayerManager)
ENDCLASS

FUNCTION NullGameCanvas_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullGameCanvas_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullGameCanvas_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_NullGameCanvas() CLASS NullGameCanvas
   NullGameCanvas_jcls()
    ::f_runningNull := .T.
   RETURN Self

    
METHOD createNull_0() CLASS NullGameCanvas_jstatics
   LOCAL jvrv, jvx := "", jvcN83309, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := NullGameCanvas():jinit_NullGameCanvas_1( AllBinaryGameLayerManager_jcls():getNullInstance_0() )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN83309
            IF ValType( jvcN83309 ) != "C"
                jvcN83309 := JR_Caught( jvcN83309 )
                IF JR_InstanceOf( jvcN83309, "Exception" )
                l_e := jvcN83309
            LogUtil_jcls():getInstance_0():put_4( CommonStrings_jcls():getInstance_0():f_EXCEPTION, e"NullGameCanvas", CommonStrings_jcls():getInstance_0():f_GET_INSTANCE, l_e )
            Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )
                ELSE
                    Break( jvcN83309 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getInstance_0() CLASS NullGameCanvas_jstatics
        IF ( JR_Eq( NullGameCanvas_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            NullGameCanvas_jcls():f_instance := NullGameCanvas_jcls():createNull_0()
        ENDIF
        RETURN NullGameCanvas_jcls():f_instance

    
METHOD createCanvas_1(l_gameLayerManager) CLASS NullGameCanvas_jstatics
   LOCAL l_nullGameCanvas
        l_nullGameCanvas := NullGameCanvas():jinit_NullGameCanvas_1( l_gameLayerManager )
        l_nullGameCanvas:setInitialized_1( .T. )
        l_nullGameCanvas:setTitle_1( NullGameCanvas_jcls():f_NO_GAME )
        RETURN l_nullGameCanvas

    
METHOD jinit_NullGameCanvas_1(l_gameLayerManager) CLASS NullGameCanvas
        ::AllBinaryGameCanvas:jinit_AllBinaryGameCanvas_5( NullCommandListener_jcls():f_NULL_COMMAND_LISTENER, l_gameLayerManager, NoHighScoresFactory_jcls():getInstance_0(), BasicBuildGameInitializerFactory_jcls():f_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY, .F. )
        ::initFields_NullGameCanvas()
        ::AllBinaryGameCanvas:setWait_1( 1200 )
   RETURN Self

    
METHOD isGameOver_0() CLASS NullGameCanvas
        RETURN .F.

    
METHOD setRunning_1(l_running) CLASS NullGameCanvas
        Self:f_runningNull := l_running
    RETURN NIL

    
METHOD isRunning_0() CLASS NullGameCanvas
        RETURN Self:f_runningNull

    
METHOD pause_0() CLASS NullGameCanvas
        ::setPaused_1( .T. )
    RETURN NIL

    
METHOD unPause_0() CLASS NullGameCanvas
        ::setPaused_1( .F. )
    RETURN NIL

    
METHOD initCommands_1(l_cmdListener) CLASS NullGameCanvas
        ::removeAllCommands_0()
        ::setCommandListener_1( l_cmdListener )
    RETURN NIL

    
METHOD buildGameInit_1(l_isProgress) CLASS NullGameCanvas
    RETURN NIL

    
METHOD draw_1_Graphics(l_graphics) CLASS NullGameCanvas
    RETURN NIL

    
METHOD run_0() CLASS NullGameCanvas
   LOCAL jvcN84731, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START_RUNNABLE, Self, Self:f_commonStrings:f_RUN )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_END_RUNNABLE, Self, Self:f_commonStrings:f_RUN )
        RECOVER USING jvcN84731
            IF ValType( jvcN84731 ) != "C"
                jvcN84731 := JR_Caught( jvcN84731 )
                IF JR_InstanceOf( jvcN84731, "Exception" )
                l_e := jvcN84731
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN84731 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getType_0() CLASS NullGameCanvas
        RETURN NullGameCanvas_jcls():f_TYPE


METHOD draw_1_GL(a1) CLASS NullGameCanvas
    RETURN __objSendMsg( ::AllBinaryGameCanvas, "draw_1_GL", a1 )

METHOD draw_1(a1) CLASS NullGameCanvas
    IF JR_IsA(a1, "Graphics")
        RETURN ::draw_1_Graphics(a1)
    ENDIF
    RETURN ::draw_1_GL(a1)


