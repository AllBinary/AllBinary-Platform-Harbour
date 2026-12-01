// Generated Code Do Not Modify
// package org.allbinary.graphics.paint
#include "hbclass.ch"

CREATE CLASS LocationPaintable INHERIT JObject
   METHOD initFields_LocationPaintable()
   METHOD jifaces()
   METHOD jinit_LocationPaintable_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS LocationPaintable_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LocationPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LocationPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LocationPaintable_jstatics
    ::f_instance := LocationPaintable():jinit_LocationPaintable_0()
   RETURN Self

METHOD initFields_LocationPaintable() CLASS LocationPaintable
   LocationPaintable_jcls()
   RETURN Self

METHOD jifaces() CLASS LocationPaintable
   RETURN " LocationPaintableInterface " + ::JObject:jifaces()

METHOD jinit_LocationPaintable_0() CLASS LocationPaintable
   ::JObject:jinit_JObject_0()
   ::initFields_LocationPaintable()
   RETURN Self

    
METHOD getInstance_0() CLASS LocationPaintable_jstatics
        RETURN LocationPaintable_jcls():f_instance

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS LocationPaintable
    RETURN NIL



