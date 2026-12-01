// Generated Code Do Not Modify
// package org.allbinary.game.midlet
#include "hbclass.ch"

CREATE CLASS DemoGameMidletJs INHERIT JObject
   METHOD jinit_DemoGameMidletJs_0()
   METHOD createDemoGameCanvasRunnableInterface_0()
ENDCLASS

CREATE CLASS DemoGameMidletJs_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DemoGameMidletJs_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DemoGameMidletJs_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DemoGameMidletJs_jstatics
   RETURN Self

METHOD jinit_DemoGameMidletJs_0() CLASS DemoGameMidletJs
   RETURN Self

    
METHOD createDemoGameCanvasRunnableInterface_0() CLASS DemoGameMidletJs
   Break( JR_AbstractMethod( "createDemoGameCanvasRunnableInterface" ) )
   RETURN NIL



