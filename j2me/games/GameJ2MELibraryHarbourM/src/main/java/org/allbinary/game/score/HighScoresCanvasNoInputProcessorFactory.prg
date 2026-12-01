// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS HighScoresCanvasNoInputProcessorFactory INHERIT JObject
   MESSAGE initFields_HighScoresCanvasNoInp_b37a88c0d5 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_HighScoresCanvasNoInputPro_eb82b1a8ad METHOD jm2()
   METHOD getInstance_1(l_highScoresCanvas)
ENDCLASS

CREATE CLASS HighScoresCanvasNoInputProcessorFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HighScoresCanvasNoInputProcessorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoresCanvasNoInputProcessorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoresCanvasNoInputProcessorFactory_jstatics
   RETURN Self

METHOD jm1() CLASS HighScoresCanvasNoInputProcessorFactory
   HighScoresCanvasNoInputProcessorFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS HighScoresCanvasNoInputProcessorFactory
   RETURN " HighScoresCanvasInputProcessorFactoryInterface " + ::JObject:jifaces()

METHOD jm2() CLASS HighScoresCanvasNoInputProcessorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_HighScoresCanvasNoInp_b37a88c0d5()
   RETURN Self

    
METHOD getInstance_1(l_highScoresCanvas) CLASS HighScoresCanvasNoInputProcessorFactory
        RETURN HighScoresCanvasInputProcessor():jinit_HighScoresCanvasInputProcessor_1( l_highScoresCanvas )



