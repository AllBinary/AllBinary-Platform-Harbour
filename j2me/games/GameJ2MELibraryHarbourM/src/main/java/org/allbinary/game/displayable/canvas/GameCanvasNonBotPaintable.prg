// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS GameCanvasNonBotPaintable INHERIT Paintable
   VAR f_gameCanvas
   METHOD initFields_GameCanvasNonBotPaintable()
   METHOD jinit_GameCanvasNonBotPaintable_1(l_gameCanvas)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS GameCanvasNonBotPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameCanvasNonBotPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameCanvasNonBotPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameCanvasNonBotPaintable_jstatics
   RETURN Self

METHOD initFields_GameCanvasNonBotPaintable() CLASS GameCanvasNonBotPaintable
   GameCanvasNonBotPaintable_jcls()
   RETURN Self

    
METHOD jinit_GameCanvasNonBotPaintable_1(l_gameCanvas) CLASS GameCanvasNonBotPaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_GameCanvasNonBotPaintable()
        Self:f_gameCanvas := l_gameCanvas
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS GameCanvasNonBotPaintable
        Self:f_gameCanvas:nonBotPaint_1( l_graphics )
    RETURN NIL



