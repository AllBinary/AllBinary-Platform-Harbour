// Generated Code Do Not Modify
// package org.allbinary.animation.image.sprite
#include "hbclass.ch"

CREATE CLASS AdjustedSpriteIndexedAnimation INHERIT SpriteIndexedAnimation
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   MESSAGE initFields_AdjustedSpriteIndexedAnimation METHOD jm1()
   MESSAGE jinit_AdjustedSpriteIndexedAnimation_6 METHOD jm2(l_sprite, l_image, l_basicColorArray, l_dx, l_dy, l_animationBehavior)
   METHOD paintFrame_4(l_graphics, l_frame, l_x, l_y)
   METHOD paintXY_3(l_g, l_x, l_y)
   METHOD paint_1(l_g)
ENDCLASS

CREATE CLASS AdjustedSpriteIndexedAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdjustedSpriteIndexedAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdjustedSpriteIndexedAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdjustedSpriteIndexedAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS AdjustedSpriteIndexedAnimation
   AdjustedSpriteIndexedAnimation_jcls()
   RETURN Self

    
METHOD jm2(l_sprite, l_image, l_basicColorArray, l_dx, l_dy, l_animationBehavior) CLASS AdjustedSpriteIndexedAnimation
        ::SpriteIndexedAnimation:jinit_SpriteIndexedAnimation_4( l_sprite, l_image, l_basicColorArray, l_animationBehavior )
        ::initFields_AdjustedSpriteIndexedAnimation()
        Self:f_dx := l_dx
        Self:f_dy := l_dy
   RETURN Self

    
METHOD paintFrame_4(l_graphics, l_frame, l_x, l_y) CLASS AdjustedSpriteIndexedAnimation
        ::setFrame_1( l_frame )
        Self:f_sprite:setPosition_2( JR_I32( l_x + Self:f_dx ), JR_I32( l_y + Self:f_dy ) )
        ::SpriteIndexedAnimation:paint_1( l_graphics )
    RETURN NIL

    
METHOD paintXY_3(l_g, l_x, l_y) CLASS AdjustedSpriteIndexedAnimation
        Self:f_sprite:setPosition_2( JR_I32( l_x + Self:f_dx ), JR_I32( l_y + Self:f_dy ) )
        ::SpriteIndexedAnimation:paint_1( l_g )
    RETURN NIL

    
METHOD paint_1(l_g) CLASS AdjustedSpriteIndexedAnimation
        Self:f_sprite:setPosition_2( Self:f_dx, Self:f_dy )
        ::SpriteIndexedAnimation:paint_1( l_g )
    RETURN NIL



