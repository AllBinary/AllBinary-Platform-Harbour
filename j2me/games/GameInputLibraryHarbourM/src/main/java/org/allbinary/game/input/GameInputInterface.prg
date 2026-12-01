// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS GameInputInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_GameInputInterface_0()
   METHOD processInput_1(l_layerManager)
   METHOD initInputProcessors_0()
ENDCLASS

CREATE CLASS GameInputInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameInputInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInputInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInputInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS GameInputInterface
   RETURN " NamedInterface " + ::JObject:jifaces()

METHOD jinit_GameInputInterface_0() CLASS GameInputInterface
   RETURN Self

    
METHOD processInput_1(l_layerManager) CLASS GameInputInterface
   Break( JR_AbstractMethod( "processInput" ) )
   RETURN NIL

    
METHOD initInputProcessors_0() CLASS GameInputInterface
   Break( JR_AbstractMethod( "initInputProcessors" ) )
   RETURN NIL



