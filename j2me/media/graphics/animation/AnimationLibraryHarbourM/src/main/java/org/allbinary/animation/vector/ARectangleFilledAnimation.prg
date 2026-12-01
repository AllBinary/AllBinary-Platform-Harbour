// Generated Code Do Not Modify
// package org.allbinary.animation.vector
#include "hbclass.ch"

CREATE CLASS ARectangleFilledAnimation INHERIT RectangleFilledAnimation
   VAR f_x INIT 0
   VAR f_y INIT 0
   METHOD initFields_ARectangleFilledAnimation()
   METHOD jinit_ARectangleFilledAnimation_0()
   METHOD nextFrame_0()
   METHOD paintXY_3(l_graphics, l_unusedX, l_unusedY)
ENDCLASS

CREATE CLASS ARectangleFilledAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ARectangleFilledAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ARectangleFilledAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ARectangleFilledAnimation_jstatics
   RETURN Self

METHOD initFields_ARectangleFilledAnimation() CLASS ARectangleFilledAnimation
   ARectangleFilledAnimation_jcls()
   RETURN Self

    
METHOD jinit_ARectangleFilledAnimation_0() CLASS ARectangleFilledAnimation
        ::RectangleFilledAnimation:jinit_RectangleFilledAnimation_3( 0, 0, BasicColorFactory_jcls():getInstance_0():f_BLACK )
        ::initFields_ARectangleFilledAnimation()
   RETURN Self

    
METHOD nextFrame_0() CLASS ARectangleFilledAnimation
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_unusedX, l_unusedY) CLASS ARectangleFilledAnimation
        ::RectangleFilledAnimation:paintXY_3( l_graphics, Self:f_x, Self:f_y )
    RETURN NIL



