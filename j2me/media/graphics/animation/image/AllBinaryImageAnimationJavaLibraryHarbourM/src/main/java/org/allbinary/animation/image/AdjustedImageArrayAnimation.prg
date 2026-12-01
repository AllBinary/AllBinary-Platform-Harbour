// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AdjustedImageArrayAnimation INHERIT ImageArrayAnimation
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   MESSAGE initFields_AdjustedImageArrayAnimation METHOD jm1()
   METHOD jinit_AdjustedImageArrayAnimation_4(l_imageArray, l_dx, l_dy, l_animationBehavior)
   METHOD init_2(l_dx, l_dy)
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD setDx_1(l_dx)
   METHOD getDx_0()
   METHOD setDy_1(l_dy)
   METHOD getDy_0()
ENDCLASS

CREATE CLASS AdjustedImageArrayAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdjustedImageArrayAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdjustedImageArrayAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdjustedImageArrayAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS AdjustedImageArrayAnimation
   AdjustedImageArrayAnimation_jcls()
   RETURN Self

    
METHOD jinit_AdjustedImageArrayAnimation_4(l_imageArray, l_dx, l_dy, l_animationBehavior) CLASS AdjustedImageArrayAnimation
        ::ImageArrayAnimation:jinit_ImageArrayAnimation_2( l_imageArray, l_animationBehavior )
        ::initFields_AdjustedImageArrayAnimation()
        ::init_2( l_dx, l_dy )
   RETURN Self

    
METHOD init_2(l_dx, l_dy) CLASS AdjustedImageArrayAnimation
        ::setDx_1( l_dx )
        ::setDy_1( l_dy )
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS AdjustedImageArrayAnimation
        ::ImageArrayAnimation:paintXY_3( l_graphics, JR_I32( l_x + Self:f_dx ), JR_I32( l_y + Self:f_dy ) )
    RETURN NIL

    
METHOD setDx_1(l_dx) CLASS AdjustedImageArrayAnimation
        Self:f_dx := l_dx
    RETURN NIL

    
METHOD getDx_0() CLASS AdjustedImageArrayAnimation
        RETURN Self:f_dx

    
METHOD setDy_1(l_dy) CLASS AdjustedImageArrayAnimation
        Self:f_dy := l_dy
    RETURN NIL

    
METHOD getDy_0() CLASS AdjustedImageArrayAnimation
        RETURN Self:f_dy



