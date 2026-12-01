// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS GameCanvasPaintHelper INHERIT ProcessPaintable
   VAR f_gameCanvas
   METHOD initFields_GameCanvasPaintHelper()
   METHOD jinit_GameCanvasPaintHelper_1(l_gameCanvas)
   METHOD process_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS GameCanvasPaintHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameCanvasPaintHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameCanvasPaintHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameCanvasPaintHelper_jstatics
   RETURN Self

METHOD initFields_GameCanvasPaintHelper() CLASS GameCanvasPaintHelper
   GameCanvasPaintHelper_jcls()
   RETURN Self

    
METHOD jinit_GameCanvasPaintHelper_1(l_gameCanvas) CLASS GameCanvasPaintHelper
   ::ProcessPaintable:jinit_ProcessPaintable_0()
   ::initFields_GameCanvasPaintHelper()
        Self:f_gameCanvas := l_gameCanvas
   RETURN Self

    
METHOD process_0() CLASS GameCanvasPaintHelper
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS GameCanvasPaintHelper
        Self:f_gameCanvas:draw_1( l_graphics )
    RETURN NIL



