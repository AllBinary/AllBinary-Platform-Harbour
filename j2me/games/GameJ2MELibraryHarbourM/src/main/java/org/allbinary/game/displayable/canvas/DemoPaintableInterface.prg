// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS DemoPaintableInterface INHERIT JObject
   METHOD jinit_DemoPaintableInterface_0()
   METHOD showGamePaintable_0()
ENDCLASS

CREATE CLASS DemoPaintableInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DemoPaintableInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DemoPaintableInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DemoPaintableInterface_jstatics
   RETURN Self

METHOD jinit_DemoPaintableInterface_0() CLASS DemoPaintableInterface
   RETURN Self

    
METHOD showGamePaintable_0() CLASS DemoPaintableInterface
   Break( JR_AbstractMethod( "showGamePaintable" ) )
   RETURN NIL



