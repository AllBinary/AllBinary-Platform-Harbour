// Generated Code Do Not Modify
// package org.allbinary.animation.caption
#include "hbclass.ch"

CREATE CLASS CaptionAnimation INHERIT Animation
   VAR f_animationInterface
   VAR f_overlayAnimationInterface
   VAR f_captionDx INIT 0
   VAR f_captionDy INIT 0
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   METHOD initFields_CaptionAnimation()
   METHOD jinit_CaptionAnimation_6(l_animationInterface, l_overlayAnimationInterface, l_captionDx, l_captionDy, l_dx, l_dy)
   METHOD nextFrame_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z)
ENDCLASS

CREATE CLASS CaptionAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CaptionAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CaptionAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CaptionAnimation_jstatics
   RETURN Self

METHOD initFields_CaptionAnimation() CLASS CaptionAnimation
   CaptionAnimation_jcls()
   RETURN Self

    
METHOD jinit_CaptionAnimation_6(l_animationInterface, l_overlayAnimationInterface, l_captionDx, l_captionDy, l_dx, l_dy) CLASS CaptionAnimation
   ::Animation:jinit_Animation_0()
   ::initFields_CaptionAnimation()
        Self:f_animationInterface := l_animationInterface
        Self:f_overlayAnimationInterface := l_overlayAnimationInterface
        Self:f_captionDx := l_captionDx
        Self:f_captionDy := l_captionDy
        Self:f_dx := l_dx
        Self:f_dy := l_dy
   RETURN Self

    
METHOD nextFrame_0() CLASS CaptionAnimation
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS CaptionAnimation
        Self:f_animationInterface:paintXY_3( l_graphics, JR_I32( l_x + Self:f_captionDx ), JR_I32( l_y + Self:f_captionDy ) )
        Self:f_overlayAnimationInterface:paintXY_3( l_graphics, JR_I32( JR_I32( l_x + Self:f_captionDx ) + Self:f_dx ), JR_I32( JR_I32( l_y + Self:f_captionDy ) + Self:f_dy ) )
    RETURN NIL

    
METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) CLASS CaptionAnimation
        Self:f_animationInterface:paintThreedXYZ_4( l_graphics, JR_I32( l_x + Self:f_captionDx ), JR_I32( l_y + Self:f_captionDy ), l_z )
        Self:f_overlayAnimationInterface:paintThreedXYZ_4( l_graphics, JR_I32( JR_I32( l_x + Self:f_captionDx ) + Self:f_dx ), JR_I32( JR_I32( l_y + Self:f_captionDy ) + Self:f_dy ), l_z )
    RETURN NIL



