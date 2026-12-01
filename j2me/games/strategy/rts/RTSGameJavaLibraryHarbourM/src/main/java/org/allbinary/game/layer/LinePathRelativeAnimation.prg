// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS LinePathRelativeAnimation INHERIT LinePathAnimation
   METHOD initFields_LinePathRelativeAnimation()
   METHOD jinit_LinePathRelativeAnimation_0()
   METHOD paint_4(l_graphics, l_point, l_nextPoint, l_tiledLayer)
ENDCLASS

CREATE CLASS LinePathRelativeAnimation_jstatics
   VAR f_instanceC
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LinePathRelativeAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LinePathRelativeAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LinePathRelativeAnimation_jstatics
    ::f_instanceC := LinePathRelativeAnimation():jinit_LinePathRelativeAnimation_0()
   RETURN Self

METHOD initFields_LinePathRelativeAnimation() CLASS LinePathRelativeAnimation
   LinePathRelativeAnimation_jcls()
   RETURN Self

METHOD jinit_LinePathRelativeAnimation_0() CLASS LinePathRelativeAnimation
   ::LinePathAnimation:jinit_LinePathAnimation_0()
   ::initFields_LinePathRelativeAnimation()
   RETURN Self

    
METHOD getInstance_0() CLASS LinePathRelativeAnimation_jstatics
        RETURN LinePathRelativeAnimation_jcls():f_instanceC

    
METHOD paint_4(l_graphics, l_point, l_nextPoint, l_tiledLayer) CLASS LinePathRelativeAnimation
        l_graphics:drawLine_4( JR_I32( l_nextPoint:getX_0() - l_tiledLayer:getXP_0() ), JR_I32( l_nextPoint:getY_0() - l_tiledLayer:getYP_0() ), JR_I32( l_point:getX_0() - l_tiledLayer:getXP_0() ), JR_I32( l_point:getY_0() - l_tiledLayer:getYP_0() ) )
    RETURN NIL



