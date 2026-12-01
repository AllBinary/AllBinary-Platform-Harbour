// Generated Code Do Not Modify
// package org.allbinary.graphics.canvas.transition.progress
#include "hbclass.ch"

CREATE CLASS ProgressPaintable INHERIT Paintable
   VAR f_progressCanvas
   METHOD initFields_ProgressPaintable()
   METHOD jinit_ProgressPaintable_1(l_progressCanvas)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS ProgressPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ProgressPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProgressPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProgressPaintable_jstatics
   RETURN Self

METHOD initFields_ProgressPaintable() CLASS ProgressPaintable
   ProgressPaintable_jcls()
   RETURN Self

    
METHOD jinit_ProgressPaintable_1(l_progressCanvas) CLASS ProgressPaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_ProgressPaintable()
        Self:f_progressCanvas := l_progressCanvas
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS ProgressPaintable
        Self:f_progressCanvas:paint2_1( l_graphics )
    RETURN NIL



