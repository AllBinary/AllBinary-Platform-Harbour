// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS LinePathAnimation INHERIT JObject
   METHOD initFields_LinePathAnimation()
   METHOD jinit_LinePathAnimation_0()
   METHOD paint_4(l_graphics, l_point, l_nextPoint, l_tiledLayer)
ENDCLASS

CREATE CLASS LinePathAnimation_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LinePathAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LinePathAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LinePathAnimation_jstatics
    ::f_instance := LinePathAnimation():jinit_LinePathAnimation_0()
   RETURN Self

METHOD initFields_LinePathAnimation() CLASS LinePathAnimation
   LinePathAnimation_jcls()
   RETURN Self

METHOD jinit_LinePathAnimation_0() CLASS LinePathAnimation
   ::JObject:jinit_JObject_0()
   ::initFields_LinePathAnimation()
   RETURN Self

    
METHOD getInstance_0() CLASS LinePathAnimation_jstatics
        RETURN LinePathAnimation_jcls():f_instance

    
METHOD paint_4(l_graphics, l_point, l_nextPoint, l_tiledLayer) CLASS LinePathAnimation
        l_graphics:drawLine_4( l_nextPoint:getX_0(), l_nextPoint:getY_0(), l_point:getX_0(), l_point:getY_0() )
    RETURN NIL



