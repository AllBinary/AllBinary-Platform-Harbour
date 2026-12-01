// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS ItemIndexPaintable INHERIT JObject
   METHOD initFields_ItemIndexPaintable()
   METHOD jinit_ItemIndexPaintable_0()
   METHOD paint_5(l_graphics, l_index, l_item, l_dx, l_dy)
ENDCLASS

CREATE CLASS ItemIndexPaintable_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ItemIndexPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ItemIndexPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ItemIndexPaintable_jstatics
    ::f_instance := ItemIndexPaintable():jinit_ItemIndexPaintable_0()
   RETURN Self

METHOD initFields_ItemIndexPaintable() CLASS ItemIndexPaintable
   ItemIndexPaintable_jcls()
   RETURN Self

METHOD jinit_ItemIndexPaintable_0() CLASS ItemIndexPaintable
   ::JObject:jinit_JObject_0()
   ::initFields_ItemIndexPaintable()
   RETURN Self

    
METHOD getInstance_0() CLASS ItemIndexPaintable_jstatics
        RETURN ItemIndexPaintable_jcls():f_instance

    
METHOD paint_5(l_graphics, l_index, l_item, l_dx, l_dy) CLASS ItemIndexPaintable
        RETURN 0



