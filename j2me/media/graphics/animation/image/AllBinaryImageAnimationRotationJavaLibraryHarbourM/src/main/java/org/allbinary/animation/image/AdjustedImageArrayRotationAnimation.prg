// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AdjustedImageArrayRotationAnimation INHERIT ImageArrayRotationAnimation
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   MESSAGE initFields_AdjustedImageArrayRot_29465617e9 METHOD jm1()
   MESSAGE jinit_AdjustedImageArrayRotationAnimation_6 METHOD jm2(l_imageArray, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior)
   METHOD init_2(l_dx, l_dy)
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD setDx_1(l_dx)
   METHOD getDx_0()
   METHOD setDy_1(l_dy)
   METHOD getDy_0()
ENDCLASS

CREATE CLASS AdjustedImageArrayRotationAnimation_jstatics
   METHOD jclinit()
   MESSAGE createAdjustedImageArrayRotation_4f810c779a METHOD jm1(l_anyType, l_animationBehavior)
   METHOD createAnimation_4(l_imageArray, l_angleInfo, l_totalAngle, l_animationBehavior)
ENDCLASS

FUNCTION AdjustedImageArrayRotationAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdjustedImageArrayRotationAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdjustedImageArrayRotationAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS AdjustedImageArrayRotationAnimation
   AdjustedImageArrayRotationAnimation_jcls()
   RETURN Self

    
METHOD jm1(l_anyType, l_animationBehavior) CLASS AdjustedImageArrayRotationAnimation_jstatics
   LOCAL l_imageRotationAnimationInfo
        l_imageRotationAnimationInfo := l_anyType
        RETURN AdjustedImageArrayRotationAnimation():jinit_AdjustedImageArrayRotationAnimation_6( l_imageRotationAnimationInfo:getImageArray_0(), l_imageRotationAnimationInfo:getAngleInfoP_0(), l_imageRotationAnimationInfo:getTotalAngle_0(), l_imageRotationAnimationInfo:getDx_0(), l_imageRotationAnimationInfo:getDy_0(), l_animationBehavior )

    
METHOD createAnimation_4(l_imageArray, l_angleInfo, l_totalAngle, l_animationBehavior) CLASS AdjustedImageArrayRotationAnimation_jstatics
        RETURN AdjustedImageArrayRotationAnimation():jinit_AdjustedImageArrayRotationAnimation_6( l_imageArray, l_angleInfo, l_totalAngle, JR_I32( - ( (hb_bitShift( l_imageArray[ 1 ]:getWidth_0(), - hb_bitAnd( 2, 31 ) )) ) ), JR_I32( - ( (hb_bitShift( l_imageArray[ 1 ]:getHeight_0(), - hb_bitAnd( 2, 31 ) )) ) ), l_animationBehavior )

    
METHOD jm2(l_imageArray, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior) CLASS AdjustedImageArrayRotationAnimation
        ::ImageArrayRotationAnimation:jinit_ImageArrayRotationAnimation_4( l_imageArray, l_angleInfo, l_totalAngle, l_animationBehavior )
        ::initFields_AdjustedImageArrayRot_29465617e9()
        ::init_2( l_dx, l_dy )
   RETURN Self

    
METHOD init_2(l_dx, l_dy) CLASS AdjustedImageArrayRotationAnimation
        ::setDx_1( l_dx )
        ::setDy_1( l_dy )
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS AdjustedImageArrayRotationAnimation
        ::ImageArrayRotationAnimation:paintXY_3( l_graphics, JR_I32( l_x + Self:f_dx ), JR_I32( l_y + Self:f_dy ) )
    RETURN NIL

    
METHOD setDx_1(l_dx) CLASS AdjustedImageArrayRotationAnimation
        Self:f_dx := l_dx
    RETURN NIL

    
METHOD getDx_0() CLASS AdjustedImageArrayRotationAnimation
        RETURN Self:f_dx

    
METHOD setDy_1(l_dy) CLASS AdjustedImageArrayRotationAnimation
        Self:f_dy := l_dy
    RETURN NIL

    
METHOD getDy_0() CLASS AdjustedImageArrayRotationAnimation
        RETURN Self:f_dy



