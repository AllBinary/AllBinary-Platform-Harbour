// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS AdjustedVectorAnimation INHERIT VectorAnimation
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   METHOD initFields_AdjustedVectorAnimation()
   METHOD jinit_AdjustedVectorAnimation_5(l_currentPoints, l_basicColor, l_dx, l_dy, l_animationBehavior)
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS AdjustedVectorAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdjustedVectorAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdjustedVectorAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdjustedVectorAnimation_jstatics
   RETURN Self

METHOD initFields_AdjustedVectorAnimation() CLASS AdjustedVectorAnimation
   AdjustedVectorAnimation_jcls()
   RETURN Self

    
METHOD jinit_AdjustedVectorAnimation_5(l_currentPoints, l_basicColor, l_dx, l_dy, l_animationBehavior) CLASS AdjustedVectorAnimation
        ::VectorAnimation:jinit_VectorAnimation_3( l_currentPoints, l_basicColor, l_animationBehavior )
        ::initFields_AdjustedVectorAnimation()
        Self:f_dx := l_dx
        Self:f_dy := l_dy
   RETURN Self

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS AdjustedVectorAnimation
        ::VectorAnimation:paintXY_3( l_graphics, JR_I32( l_x + Self:f_dx ), JR_I32( l_y + Self:f_dy ) )
    RETURN NIL



