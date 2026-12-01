// Generated Code Do Not Modify
// package org.allbinary.game.midlet
#include "hbclass.ch"

CREATE CLASS DemoGameMidlet INHERIT GameMidlet
   METHOD initFields_DemoGameMidlet()
   METHOD jinit_DemoGameMidlet_1(l_clientInformationFactory)
   METHOD isContinue_0()
   METHOD getHighestLevel_0()
   METHOD createDemoGameCanvasRunnableInterface_0()
   METHOD createGameCanvasRunnable_1(l_allBinaryGameLayerManager)
   METHOD createGameCanvasRunnableInterface_0()
   METHOD demoSetup_0()
   METHOD postDemoSetup_0()
   METHOD setDemo_0()
   METHOD createGame_0()
   METHOD isReady_0()
ENDCLASS

CREATE CLASS DemoGameMidlet_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DemoGameMidlet_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DemoGameMidlet_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DemoGameMidlet_jstatics
   RETURN Self

METHOD initFields_DemoGameMidlet() CLASS DemoGameMidlet
   DemoGameMidlet_jcls()
   RETURN Self

    
METHOD jinit_DemoGameMidlet_1(l_clientInformationFactory) CLASS DemoGameMidlet
        ::GameMidlet:jinit_GameMidlet_1( l_clientInformationFactory )
        ::initFields_DemoGameMidlet()
   RETURN Self

    
METHOD isContinue_0() CLASS DemoGameMidlet
   LOCAL l_hashtable
        l_hashtable := ::getStartStateHashtable_0()
        IF ( ( l_hashtable != NIL ) .AND. ( l_hashtable:size_0() > 0 ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD getHighestLevel_0() CLASS DemoGameMidlet
        RETURN 1

    
METHOD createDemoGameCanvasRunnableInterface_0() CLASS DemoGameMidlet
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_NOT_IMPLEMENTED, Self, Self:f_commonStrings:f_CREATE )
        RETURN NullGameCanvasRunnable_jcls():f_NULL_GAME_CANVAS_RUNNABLE

    
METHOD createGameCanvasRunnable_1(l_allBinaryGameLayerManager) CLASS DemoGameMidlet
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD createGameCanvasRunnableInterface_0() CLASS DemoGameMidlet
        RETURN ::createGameCanvasRunnable_1( ::createGameLayerManager_0() )

    
METHOD demoSetup_0() CLASS DemoGameMidlet
    RETURN NIL

    
METHOD postDemoSetup_0() CLASS DemoGameMidlet
    RETURN NIL

    
METHOD setDemo_0() CLASS DemoGameMidlet
   LOCAL l_progressCanvas
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"setDemo" )
        l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
        l_progressCanvas:start_0()
        PrimaryThreadPool_jcls():getInstance_0():runTask_1( DemoRunnable():jinit_DemoRunnable_1( Self ) )
    RETURN NIL

    
METHOD createGame_0() CLASS DemoGameMidlet
   LOCAL l_CREATE_GAME, l_progressCanvas, l_hashtable
        l_CREATE_GAME := e"createGame"
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, l_CREATE_GAME )
        l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
        l_progressCanvas:start_0()
        l_hashtable := ::getStartStateHashtable_0()
        ::setStartStateHashtable_1( StdUtil_jcls():getInstance_0():f_NULL_TABLE )
        PrimaryThreadPool_jcls():getInstance_0():runTask_1( CreateGameRunnable():jinit_CreateGameRunnable_2( Self, l_hashtable ) )
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_END, Self, l_CREATE_GAME )
    RETURN NIL

    
METHOD isReady_0() CLASS DemoGameMidlet
        RETURN .T.



