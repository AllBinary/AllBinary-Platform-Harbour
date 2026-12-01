// Generated Code Do Not Modify
// package org.allbinary.animation.text
#include "hbclass.ch"

CREATE CLASS AdjustCustomTextAnimation INHERIT CustomTextAnimation
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   METHOD initFields_AdjustCustomTextAnimation()
   METHOD jinit_AdjustCustomTextAnimation_5(l_text, l_fontSize, l_dx, l_dy, l_animationBehavior)
   METHOD getDx_0()
   METHOD setDx_1(l_dx)
   METHOD getDy_0()
   METHOD setDy_1(l_dy)
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS AdjustCustomTextAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdjustCustomTextAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdjustCustomTextAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdjustCustomTextAnimation_jstatics
   RETURN Self

METHOD initFields_AdjustCustomTextAnimation() CLASS AdjustCustomTextAnimation
   AdjustCustomTextAnimation_jcls()
   RETURN Self

    
METHOD jinit_AdjustCustomTextAnimation_5(l_text, l_fontSize, l_dx, l_dy, l_animationBehavior) CLASS AdjustCustomTextAnimation
        ::CustomTextAnimation:jinit_CustomTextAnimation_3( l_text, l_fontSize, l_animationBehavior )
        ::initFields_AdjustCustomTextAnimation()
        Self:f_dx := l_dx
        Self:f_dy := l_dy
   RETURN Self

    
METHOD getDx_0() CLASS AdjustCustomTextAnimation
        RETURN Self:f_dx

    
METHOD setDx_1(l_dx) CLASS AdjustCustomTextAnimation
        Self:f_dx := l_dx
    RETURN NIL

    
METHOD getDy_0() CLASS AdjustCustomTextAnimation
        RETURN Self:f_dy

    
METHOD setDy_1(l_dy) CLASS AdjustCustomTextAnimation
        Self:f_dy := l_dy
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS AdjustCustomTextAnimation
        ::CustomTextAnimation:paintXY_3( l_graphics, JR_I32( l_x + Self:f_dx ), JR_I32( l_y + Self:f_dy ) )
    RETURN NIL



