// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS EndGamePaintable INHERIT Paintable
   VAR f_gameCanvas
   METHOD initFields_EndGamePaintable()
   METHOD jinit_EndGamePaintable_1(l_gameCanvas)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS EndGamePaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EndGamePaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EndGamePaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EndGamePaintable_jstatics
   RETURN Self

METHOD initFields_EndGamePaintable() CLASS EndGamePaintable
   EndGamePaintable_jcls()
   RETURN Self

    
METHOD jinit_EndGamePaintable_1(l_gameCanvas) CLASS EndGamePaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_EndGamePaintable()
        Self:f_gameCanvas := l_gameCanvas
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS EndGamePaintable
        Self:f_gameCanvas:paintGameOver_1( l_graphics )
    RETURN NIL



