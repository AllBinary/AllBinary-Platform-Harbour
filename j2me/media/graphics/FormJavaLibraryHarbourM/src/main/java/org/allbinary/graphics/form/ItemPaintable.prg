// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS ItemPaintable INHERIT JObject
   METHOD initFields_ItemPaintable()
   METHOD jinit_ItemPaintable_0()
   METHOD paint_4(l_graphics, l_currentIndex, l_x, l_y)
ENDCLASS

CREATE CLASS ItemPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ItemPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ItemPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ItemPaintable_jstatics
   RETURN Self

METHOD initFields_ItemPaintable() CLASS ItemPaintable
   ItemPaintable_jcls()
   RETURN Self

METHOD jinit_ItemPaintable_0() CLASS ItemPaintable
   ::JObject:jinit_JObject_0()
   ::initFields_ItemPaintable()
   RETURN Self

    
METHOD paint_4(l_graphics, l_currentIndex, l_x, l_y) CLASS ItemPaintable
    RETURN NIL



