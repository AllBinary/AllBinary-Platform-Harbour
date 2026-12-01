// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS PlayerGameInputCompositeInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_PlayerGameInputCompositeInterface_0 METHOD jm1()
   METHOD getPlayerGameInput_0()
ENDCLASS

CREATE CLASS PlayerGameInputCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PlayerGameInputCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlayerGameInputCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlayerGameInputCompositeInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS PlayerGameInputCompositeInterface
   RETURN " GameInputInterface " + ::JObject:jifaces()

METHOD jm1() CLASS PlayerGameInputCompositeInterface
   RETURN Self

    
METHOD getPlayerGameInput_0() CLASS PlayerGameInputCompositeInterface
   Break( JR_AbstractMethod( "getPlayerGameInput" ) )
   RETURN NIL



