// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AdjustedRightToLeftImageAnimation INHERIT RightToLeftImageAnimation
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   MESSAGE initFields_AdjustedRightToLeftImageAnimation METHOD jm1()
   MESSAGE jinit_AdjustedRightToLeftImageAnimation_4 METHOD jm2(l_image, l_dx, l_dy, l_animationBehavior)
   METHOD init_2(l_dx, l_dy)
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS AdjustedRightToLeftImageAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdjustedRightToLeftImageAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdjustedRightToLeftImageAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdjustedRightToLeftImageAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS AdjustedRightToLeftImageAnimation
   AdjustedRightToLeftImageAnimation_jcls()
   RETURN Self

    
METHOD jm2(l_image, l_dx, l_dy, l_animationBehavior) CLASS AdjustedRightToLeftImageAnimation
        ::RightToLeftImageAnimation:jinit_RightToLeftImageAnimation_2( l_image, l_animationBehavior )
        ::initFields_AdjustedRightToLeftImageAnimation()
        ::init_2( l_dx, l_dy )
   RETURN Self

    
METHOD init_2(l_dx, l_dy) CLASS AdjustedRightToLeftImageAnimation
        Self:f_dx := l_dx
        Self:f_dy := l_dy
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS AdjustedRightToLeftImageAnimation
        ::RightToLeftImageAnimation:paintXY_3( l_graphics, JR_I32( l_x + Self:f_dx ), JR_I32( l_y + Self:f_dy ) )
    RETURN NIL



