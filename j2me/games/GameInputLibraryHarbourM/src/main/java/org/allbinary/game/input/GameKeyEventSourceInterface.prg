// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS GameKeyEventSourceInterface INHERIT JObject
   METHOD jinit_GameKeyEventSourceInterface_0()
   METHOD getSourceId_0()
ENDCLASS

CREATE CLASS GameKeyEventSourceInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameKeyEventSourceInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameKeyEventSourceInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameKeyEventSourceInterface_jstatics
   RETURN Self

METHOD jinit_GameKeyEventSourceInterface_0() CLASS GameKeyEventSourceInterface
   RETURN Self

    
METHOD getSourceId_0() CLASS GameKeyEventSourceInterface
   Break( JR_AbstractMethod( "getSourceId" ) )
   RETURN NIL



