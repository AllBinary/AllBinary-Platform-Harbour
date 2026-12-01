// Generated Code Do Not Modify
// package org.allbinary.graphics.paint
#include "hbclass.ch"

CREATE CLASS PaintableInterface INHERIT JObject
   METHOD jinit_PaintableInterface_0()
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
ENDCLASS

CREATE CLASS PaintableInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaintableInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaintableInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaintableInterface_jstatics
   RETURN Self

METHOD jinit_PaintableInterface_0() CLASS PaintableInterface
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS PaintableInterface
   Break( JR_AbstractMethod( "paint" ) )
   RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS PaintableInterface
   Break( JR_AbstractMethod( "paintThreed" ) )
   RETURN NIL



