// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS ScoreableInterfaceCompositeInterface INHERIT JObject
   MESSAGE jinit_ScoreableInterfaceCompositeInterface_0 METHOD jm1()
   METHOD getScoreableInterface_0()
ENDCLASS

CREATE CLASS ScoreableInterfaceCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScoreableInterfaceCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScoreableInterfaceCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScoreableInterfaceCompositeInterface_jstatics
   RETURN Self

METHOD jm1() CLASS ScoreableInterfaceCompositeInterface
   RETURN Self

    
METHOD getScoreableInterface_0() CLASS ScoreableInterfaceCompositeInterface
   Break( JR_AbstractMethod( "getScoreableInterface" ) )
   RETURN NIL



