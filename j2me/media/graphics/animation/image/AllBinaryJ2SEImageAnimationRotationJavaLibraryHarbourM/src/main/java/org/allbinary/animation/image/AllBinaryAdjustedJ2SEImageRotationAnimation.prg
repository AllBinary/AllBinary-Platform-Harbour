// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AllBinaryAdjustedJ2SEImageRotationAnimation INHERIT AllBinaryJ2SEImageRotationAnimation
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   MESSAGE initFields_AllBinaryAdjustedJ2SE_fe75b93de4 METHOD jm1()
   MESSAGE jinit_AllBinaryAdjustedJ2SEImage_812e3c1283 METHOD jm2(l_originalImage, l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior)
   METHOD init_2(l_dx, l_dy)
   METHOD setDx_1(l_dx)
   METHOD getDx_0()
   METHOD setDy_1(l_dy)
   METHOD getDy_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS AllBinaryAdjustedJ2SEImageRotationAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryAdjustedJ2SEImageRotationAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryAdjustedJ2SEImageRotationAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryAdjustedJ2SEImageRotationAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryAdjustedJ2SEImageRotationAnimation
   AllBinaryAdjustedJ2SEImageRotationAnimation_jcls()
   RETURN Self

    
METHOD jm2(l_originalImage, l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior) CLASS AllBinaryAdjustedJ2SEImageRotationAnimation
        ::AllBinaryJ2SEImageRotationAnimation:jinit_AllBinaryJ2SEImageRotationAnimation_5( l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior )
        ::initFields_AllBinaryAdjustedJ2SE_fe75b93de4()
        ::init_2( l_dx, l_dy )
   RETURN Self

    
METHOD init_2(l_dx, l_dy) CLASS AllBinaryAdjustedJ2SEImageRotationAnimation
        Self:f_dx := l_dx
        Self:f_dy := l_dy
    RETURN NIL

    
METHOD setDx_1(l_dx) CLASS AllBinaryAdjustedJ2SEImageRotationAnimation
        Self:f_dx := l_dx
    RETURN NIL

    
METHOD getDx_0() CLASS AllBinaryAdjustedJ2SEImageRotationAnimation
        RETURN Self:f_dx

    
METHOD setDy_1(l_dy) CLASS AllBinaryAdjustedJ2SEImageRotationAnimation
        Self:f_dy := l_dy
    RETURN NIL

    
METHOD getDy_0() CLASS AllBinaryAdjustedJ2SEImageRotationAnimation
        RETURN Self:f_dy

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS AllBinaryAdjustedJ2SEImageRotationAnimation
        ::AllBinaryJ2SEImageRotationAnimation:paintXY_3( l_graphics, JR_I32( l_x + Self:f_dx ), JR_I32( l_y + Self:f_dy ) )
    RETURN NIL



