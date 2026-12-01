// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS GameInputProcessorInterface INHERIT JObject
   METHOD jinit_GameInputProcessorInterface_0()
   METHOD onInput_1(l_list)
ENDCLASS

CREATE CLASS GameInputProcessorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameInputProcessorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInputProcessorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInputProcessorInterface_jstatics
   RETURN Self

METHOD jinit_GameInputProcessorInterface_0() CLASS GameInputProcessorInterface
   RETURN Self

    
METHOD onInput_1(l_list) CLASS GameInputProcessorInterface
   Break( JR_AbstractMethod( "onInput" ) )
   RETURN NIL



