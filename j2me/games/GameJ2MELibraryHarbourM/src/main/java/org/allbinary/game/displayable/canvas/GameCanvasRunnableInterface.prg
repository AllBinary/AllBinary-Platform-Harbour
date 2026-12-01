// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS GameCanvasRunnableInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_GameCanvasRunnableInterface_0()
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
ENDCLASS

CREATE CLASS GameCanvasRunnableInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameCanvasRunnableInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameCanvasRunnableInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameCanvasRunnableInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS GameCanvasRunnableInterface
   RETURN " RunnableInterface PaintableInterface ItemStateListener GameStateCompositeInterface " + ::JObject:jifaces()

METHOD jinit_GameCanvasRunnableInterface_0() CLASS GameCanvasRunnableInterface
   RETURN Self

    
METHOD getTitle_0() CLASS GameCanvasRunnableInterface
   Break( JR_AbstractMethod( "getTitle" ) )
   RETURN NIL

    
METHOD isInitialized_0() CLASS GameCanvasRunnableInterface
   Break( JR_AbstractMethod( "isInitialized" ) )
   RETURN NIL

    
METHOD isPaused_0() CLASS GameCanvasRunnableInterface
   Break( JR_AbstractMethod( "isPaused" ) )
   RETURN NIL

    
METHOD unPause_0() CLASS GameCanvasRunnableInterface
   Break( JR_AbstractMethod( "unPause" ) )
   RETURN NIL

    
METHOD pause_0() CLASS GameCanvasRunnableInterface
   Break( JR_AbstractMethod( "pause" ) )
   RETURN NIL

    
METHOD isHighScoreSubmitted_0() CLASS GameCanvasRunnableInterface
   Break( JR_AbstractMethod( "isHighScoreSubmitted" ) )
   RETURN NIL

    
METHOD setHighScoreSubmitted_1(l_highScoreSubmitted) CLASS GameCanvasRunnableInterface
   Break( JR_AbstractMethod( "setHighScoreSubmitted" ) )
   RETURN NIL

    
METHOD processGameOver_0() CLASS GameCanvasRunnableInterface
   Break( JR_AbstractMethod( "processGameOver" ) )
   RETURN NIL

    
METHOD isGameOver_0() CLASS GameCanvasRunnableInterface
   Break( JR_AbstractMethod( "isGameOver" ) )
   RETURN NIL

    
METHOD initCommands_1(l_cmdListener) CLASS GameCanvasRunnableInterface
   Break( JR_AbstractMethod( "initCommands" ) )
   RETURN NIL

    
METHOD getCurrentStateHashtable_0() CLASS GameCanvasRunnableInterface
   Break( JR_AbstractMethod( "getCurrentStateHashtable" ) )
   RETURN NIL

    
METHOD getLoadStateHashtable_0() CLASS GameCanvasRunnableInterface
   Break( JR_AbstractMethod( "getLoadStateHashtable" ) )
   RETURN NIL

    
METHOD setLoadStateHashtable_1(l_hashtable) CLASS GameCanvasRunnableInterface
   Break( JR_AbstractMethod( "setLoadStateHashtable" ) )
   RETURN NIL

    
METHOD getType_0() CLASS GameCanvasRunnableInterface
   Break( JR_AbstractMethod( "getType" ) )
   RETURN NIL



