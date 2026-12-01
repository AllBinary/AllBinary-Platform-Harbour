// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS NullGameCanvasRunnable INHERIT JObject
   VAR f_gameStateFactory
   METHOD initFields_NullGameCanvasRunnable()
   METHOD jifaces()
   METHOD jinit_NullGameCanvasRunnable_0()
   METHOD getTitle_0()
   METHOD isInitialized_0()
   METHOD isPaused_0()
   METHOD unPause_0()
   METHOD pause_0()
   METHOD isHighScoreSubmitted_0()
   METHOD setHighScoreSubmitted_1(l_highScoreSubmitted)
   METHOD processGameOver_0()
   METHOD isGameOver_0()
   METHOD initCommands_1(l_cmdListener)
   METHOD getCurrentStateHashtable_0()
   METHOD getLoadStateHashtable_0()
   METHOD setLoadStateHashtable_1(l_hashtable)
   METHOD getType_0()
   METHOD setGameState_1(l_gameState)
   METHOD getGameState_0()
   METHOD itemStateChanged_1(l_item)
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
   METHOD isRunning_0()
   METHOD setRunning_1(l_isRunning)
   METHOD setThread_1(l_thread)
   METHOD run_0()
ENDCLASS

CREATE CLASS NullGameCanvasRunnable_jstatics
   VAR f_NULL_GAME_CANVAS_RUNNABLE
   METHOD jclinit()
ENDCLASS

FUNCTION NullGameCanvasRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullGameCanvasRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullGameCanvasRunnable_jstatics
    ::f_NULL_GAME_CANVAS_RUNNABLE := NullGameCanvasRunnable():jinit_NullGameCanvasRunnable_0()
   RETURN Self

METHOD initFields_NullGameCanvasRunnable() CLASS NullGameCanvasRunnable
   NullGameCanvasRunnable_jcls()
    ::f_gameStateFactory := GameStateFactory_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS NullGameCanvasRunnable
   RETURN " GameCanvasRunnableInterface " + ::JObject:jifaces()

METHOD jinit_NullGameCanvasRunnable_0() CLASS NullGameCanvasRunnable
   ::JObject:jinit_JObject_0()
   ::initFields_NullGameCanvasRunnable()
   RETURN Self

    
METHOD getTitle_0() CLASS NullGameCanvasRunnable
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD isInitialized_0() CLASS NullGameCanvasRunnable
        RETURN .F.

    
METHOD isPaused_0() CLASS NullGameCanvasRunnable
        RETURN .F.

    
METHOD unPause_0() CLASS NullGameCanvasRunnable
    RETURN NIL

    
METHOD pause_0() CLASS NullGameCanvasRunnable
    RETURN NIL

    
METHOD isHighScoreSubmitted_0() CLASS NullGameCanvasRunnable
        RETURN .F.

    
METHOD setHighScoreSubmitted_1(l_highScoreSubmitted) CLASS NullGameCanvasRunnable
    RETURN NIL

    
METHOD processGameOver_0() CLASS NullGameCanvasRunnable
    RETURN NIL

    
METHOD isGameOver_0() CLASS NullGameCanvasRunnable
        RETURN .F.

    
METHOD initCommands_1(l_cmdListener) CLASS NullGameCanvasRunnable
    RETURN NIL

    
METHOD getCurrentStateHashtable_0() CLASS NullGameCanvasRunnable
        RETURN StdUtil_jcls():getInstance_0():f_NULL_TABLE

    
METHOD getLoadStateHashtable_0() CLASS NullGameCanvasRunnable
        RETURN StdUtil_jcls():getInstance_0():f_NULL_TABLE

    
METHOD setLoadStateHashtable_1(l_hashtable) CLASS NullGameCanvasRunnable
    RETURN NIL

    
METHOD getType_0() CLASS NullGameCanvasRunnable
        RETURN JR_I32( - ( 1 ) )

    
METHOD setGameState_1(l_gameState) CLASS NullGameCanvasRunnable
    RETURN NIL

    
METHOD getGameState_0() CLASS NullGameCanvasRunnable
        RETURN Self:f_gameStateFactory:f_NO_GAME_STATE

    
METHOD itemStateChanged_1(l_item) CLASS NullGameCanvasRunnable
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS NullGameCanvasRunnable
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS NullGameCanvasRunnable
    RETURN NIL

    
METHOD isRunning_0() CLASS NullGameCanvasRunnable
        RETURN .F.

    
METHOD setRunning_1(l_isRunning) CLASS NullGameCanvasRunnable
    RETURN NIL

    
METHOD setThread_1(l_thread) CLASS NullGameCanvasRunnable
    RETURN NIL

    
METHOD run_0() CLASS NullGameCanvasRunnable
    RETURN NIL



