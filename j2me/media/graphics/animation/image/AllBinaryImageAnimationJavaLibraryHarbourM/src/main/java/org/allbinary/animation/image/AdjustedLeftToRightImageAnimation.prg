// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AdjustedLeftToRightImageAnimation INHERIT LeftToRightImageAnimation
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   MESSAGE initFields_AdjustedLeftToRightImageAnimation METHOD jm1()
   MESSAGE jinit_AdjustedLeftToRightImageAnimation_5 METHOD jm2(l_image, l_sequenceArray, l_dx, l_dy, l_animationBehavior)
   METHOD init_2(l_dx, l_dy)
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS AdjustedLeftToRightImageAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdjustedLeftToRightImageAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdjustedLeftToRightImageAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdjustedLeftToRightImageAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS AdjustedLeftToRightImageAnimation
   AdjustedLeftToRightImageAnimation_jcls()
   RETURN Self

    
METHOD jm2(l_image, l_sequenceArray, l_dx, l_dy, l_animationBehavior) CLASS AdjustedLeftToRightImageAnimation
        ::LeftToRightImageAnimation:jinit_LeftToRightImageAnimation_3( l_image, l_sequenceArray, l_animationBehavior )
        ::initFields_AdjustedLeftToRightImageAnimation()
        ::init_2( l_dx, l_dy )
   RETURN Self

    
METHOD init_2(l_dx, l_dy) CLASS AdjustedLeftToRightImageAnimation
        Self:f_dx := l_dx
        Self:f_dy := l_dy
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS AdjustedLeftToRightImageAnimation
        ::LeftToRightImageAnimation:paintXY_3( l_graphics, JR_I32( l_x + Self:f_dx ), JR_I32( l_y + Self:f_dy ) )
    RETURN NIL



