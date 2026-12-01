// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS HighScoresCanvasChangeLevelInput_27474f646e INHERIT JObject
   MESSAGE initFields_HighScoresCanvasChang_57ceaf251a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_HighScoresCanvasChangeLeve_2649d5b8c4 METHOD jm2()
   METHOD getInstance_1(l_highScoresCanvas)
ENDCLASS

CREATE CLASS HighScoresCanvasChangeLevelInput_27474f646e_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HighScoresCanvasChangeLevelInput_27474f646e_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoresCanvasChangeLevelInput_27474f646e_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoresCanvasChangeLevelInput_27474f646e_jstatics
   RETURN Self

METHOD jm1() CLASS HighScoresCanvasChangeLevelInput_27474f646e
   HighScoresCanvasChangeLevelInput_27474f646e_jcls()
   RETURN Self

METHOD jifaces() CLASS HighScoresCanvasChangeLevelInput_27474f646e
   RETURN " HighScoresCanvasInputProcessorFactoryInterface " + ::JObject:jifaces()

METHOD jm2() CLASS HighScoresCanvasChangeLevelInput_27474f646e
   ::JObject:jinit_JObject_0()
   ::initFields_HighScoresCanvasChang_57ceaf251a()
   RETURN Self

    
METHOD getInstance_1(l_highScoresCanvas) CLASS HighScoresCanvasChangeLevelInput_27474f646e
        RETURN HighScoresCanvasLevelChangeInputProcessor():jinit_HighScoresCanvasLevelChang_6cb51e13c9( l_highScoresCanvas )



