// Generated Code Do Not Modify
// package org.allbinary.graphics.paint
#include "hbclass.ch"

CREATE CLASS StringLocationPaintable INHERIT LocationPaintable
   VAR f_value
   METHOD initFields_StringLocationPaintable()
   METHOD jinit_StringLocationPaintable_1(l_value)
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS StringLocationPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StringLocationPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StringLocationPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StringLocationPaintable_jstatics
   RETURN Self

METHOD initFields_StringLocationPaintable() CLASS StringLocationPaintable
   StringLocationPaintable_jcls()
   RETURN Self

    
METHOD jinit_StringLocationPaintable_1(l_value) CLASS StringLocationPaintable
   ::LocationPaintable:jinit_LocationPaintable_0()
   ::initFields_StringLocationPaintable()
        Self:f_value := l_value
   RETURN Self

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS StringLocationPaintable
        l_graphics:drawString_4( Self:f_value, l_x, l_y, 0 )
    RETURN NIL



