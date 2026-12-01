// Generated Code Do Not Modify
// package org.allbinary.animation.image.sprite
#include "hbclass.ch"

CREATE CLASS AllBinaryAdjustedSpriteRotationAnimation INHERIT AllBinarySpriteRotationAnimation
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   MESSAGE initFields_AllBinaryAdjustedSpri_b94b46c362 METHOD jm1()
   MESSAGE jinit_AllBinaryAdjustedSpriteRot_f7f8056e11 METHOD jm2(l_sprite, l_image, l_dx, l_dy, l_animationBehavior)
   METHOD paintXY_3(l_g, l_x, l_y)
ENDCLASS

CREATE CLASS AllBinaryAdjustedSpriteRotationAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryAdjustedSpriteRotationAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryAdjustedSpriteRotationAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryAdjustedSpriteRotationAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryAdjustedSpriteRotationAnimation
   AllBinaryAdjustedSpriteRotationAnimation_jcls()
   RETURN Self

    
METHOD jm2(l_sprite, l_image, l_dx, l_dy, l_animationBehavior) CLASS AllBinaryAdjustedSpriteRotationAnimation
        ::AllBinarySpriteRotationAnimation:jinit_AllBinarySpriteRotationAnimation_3( l_sprite, l_image, l_animationBehavior )
        ::initFields_AllBinaryAdjustedSpri_b94b46c362()
        Self:f_dx := l_dx
        Self:f_dy := l_dy
   RETURN Self

    
METHOD paintXY_3(l_g, l_x, l_y) CLASS AllBinaryAdjustedSpriteRotationAnimation
        Self:f_sprite:setPosition_2( JR_I32( l_x + Self:f_dx ), JR_I32( l_y + Self:f_dy ) )
        ::paint_1( l_g )
    RETURN NIL



