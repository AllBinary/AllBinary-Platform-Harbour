// Generated Code Do Not Modify
// package org.allbinary.graphics.paint
#include "hbclass.ch"

CREATE CLASS LocationPaintableInterface INHERIT JObject
   METHOD jinit_LocationPaintableInterface_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS LocationPaintableInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LocationPaintableInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LocationPaintableInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LocationPaintableInterface_jstatics
   RETURN Self

METHOD jinit_LocationPaintableInterface_0() CLASS LocationPaintableInterface
   RETURN Self

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS LocationPaintableInterface
   Break( JR_AbstractMethod( "paintXY" ) )
   RETURN NIL



