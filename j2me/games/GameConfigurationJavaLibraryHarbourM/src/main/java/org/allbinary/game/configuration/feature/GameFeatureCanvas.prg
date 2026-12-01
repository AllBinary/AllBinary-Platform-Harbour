// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS GameFeatureCanvas INHERIT Canvas
   METHOD initFields_GameFeatureCanvas()
   METHOD jinit_GameFeatureCanvas_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS GameFeatureCanvas_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameFeatureCanvas_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameFeatureCanvas_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameFeatureCanvas_jstatics
   RETURN Self

METHOD initFields_GameFeatureCanvas() CLASS GameFeatureCanvas
   GameFeatureCanvas_jcls()
   RETURN Self

    
METHOD jinit_GameFeatureCanvas_0() CLASS GameFeatureCanvas
   ::Canvas:jinit_Canvas_0()
   ::initFields_GameFeatureCanvas()
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS GameFeatureCanvas
    RETURN NIL



