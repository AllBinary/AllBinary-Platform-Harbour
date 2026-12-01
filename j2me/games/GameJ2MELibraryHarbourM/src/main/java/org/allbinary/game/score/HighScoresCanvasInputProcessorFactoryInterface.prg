// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS HighScoresCanvasInputProcessorFa_b12953c917 INHERIT JObject
   MESSAGE jinit_HighScoresCanvasInputProce_4333aa5c6d METHOD jm1()
   METHOD getInstance_1(l_highScoresCanvas)
ENDCLASS

CREATE CLASS HighScoresCanvasInputProcessorFa_b12953c917_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HighScoresCanvasInputProcessorFa_b12953c917_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoresCanvasInputProcessorFa_b12953c917_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoresCanvasInputProcessorFa_b12953c917_jstatics
   RETURN Self

METHOD jm1() CLASS HighScoresCanvasInputProcessorFa_b12953c917
   RETURN Self

    
METHOD getInstance_1(l_highScoresCanvas) CLASS HighScoresCanvasInputProcessorFa_b12953c917
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



