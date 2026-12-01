// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AdjustedImageAnimation INHERIT ImageAnimation
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   METHOD initFields_AdjustedImageAnimation()
   METHOD jinit_AdjustedImageAnimation_4(l_image, l_dx, l_dy, l_animationBehavior)
   METHOD init_2(l_dx, l_dy)
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD setDx_1(l_dx)
   METHOD getDx_0()
   METHOD setDy_1(l_dy)
   METHOD getDy_0()
ENDCLASS

CREATE CLASS AdjustedImageAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdjustedImageAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdjustedImageAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdjustedImageAnimation_jstatics
   RETURN Self

METHOD initFields_AdjustedImageAnimation() CLASS AdjustedImageAnimation
   AdjustedImageAnimation_jcls()
   RETURN Self

    
METHOD jinit_AdjustedImageAnimation_4(l_image, l_dx, l_dy, l_animationBehavior) CLASS AdjustedImageAnimation
        ::ImageAnimation:jinit_ImageAnimation_2( l_image, l_animationBehavior )
        ::initFields_AdjustedImageAnimation()
        ::init_2( l_dx, l_dy )
   RETURN Self

    
METHOD init_2(l_dx, l_dy) CLASS AdjustedImageAnimation
        ::setDx_1( l_dx )
        ::setDy_1( l_dy )
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS AdjustedImageAnimation
        ::ImageAnimation:paintXY_3( l_graphics, JR_I32( l_x + Self:f_dx ), JR_I32( l_y + Self:f_dy ) )
    RETURN NIL

    
METHOD setDx_1(l_dx) CLASS AdjustedImageAnimation
        Self:f_dx := l_dx
    RETURN NIL

    
METHOD getDx_0() CLASS AdjustedImageAnimation
        RETURN Self:f_dx

    
METHOD setDy_1(l_dy) CLASS AdjustedImageAnimation
        Self:f_dy := l_dy
    RETURN NIL

    
METHOD getDy_0() CLASS AdjustedImageAnimation
        RETURN Self:f_dy



