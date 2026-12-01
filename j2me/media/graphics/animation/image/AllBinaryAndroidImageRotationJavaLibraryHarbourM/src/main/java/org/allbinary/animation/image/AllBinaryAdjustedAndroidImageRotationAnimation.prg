// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AllBinaryAdjustedAndroidImageRot_5afb10f06f INHERIT AllBinaryFlickerAndroidImageRota_55e62387ff
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   MESSAGE initFields_AllBinaryAdjustedAndr_e69e80ec1b METHOD jm1()
   MESSAGE jinit_AllBinaryAdjustedAndroidIm_bf8abb0dcc METHOD jm2(l_originalImage, l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior)
   METHOD init_2(l_dx, l_dy)
   METHOD setDx_1(l_dx)
   METHOD getDx_0()
   METHOD setDy_1(l_dy)
   METHOD getDy_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS AllBinaryAdjustedAndroidImageRot_5afb10f06f_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryAdjustedAndroidImageRot_5afb10f06f_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryAdjustedAndroidImageRot_5afb10f06f_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryAdjustedAndroidImageRot_5afb10f06f_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryAdjustedAndroidImageRot_5afb10f06f
   AllBinaryAdjustedAndroidImageRot_5afb10f06f_jcls()
   RETURN Self

    
METHOD jm2(l_originalImage, l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior) CLASS AllBinaryAdjustedAndroidImageRot_5afb10f06f
        ::AllBinaryFlickerAndroidImageRota_55e62387ff:jinit_AllBinaryFlickerAndroidIma_5debe6ddf0( l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior )
        ::initFields_AllBinaryAdjustedAndr_e69e80ec1b()
        ::init_2( l_dx, l_dy )
   RETURN Self

    
METHOD init_2(l_dx, l_dy) CLASS AllBinaryAdjustedAndroidImageRot_5afb10f06f
        Self:f_dx := l_dx
        Self:f_dy := l_dy
    RETURN NIL

    
METHOD setDx_1(l_dx) CLASS AllBinaryAdjustedAndroidImageRot_5afb10f06f
        Self:f_dx := l_dx
    RETURN NIL

    
METHOD getDx_0() CLASS AllBinaryAdjustedAndroidImageRot_5afb10f06f
        RETURN Self:f_dx

    
METHOD setDy_1(l_dy) CLASS AllBinaryAdjustedAndroidImageRot_5afb10f06f
        Self:f_dy := l_dy
    RETURN NIL

    
METHOD getDy_0() CLASS AllBinaryAdjustedAndroidImageRot_5afb10f06f
        RETURN Self:f_dy

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS AllBinaryAdjustedAndroidImageRot_5afb10f06f
        ::AllBinaryFlickerAndroidImageRota_55e62387ff:paintXY_3( l_graphics, JR_I32( l_x + Self:f_dx ), JR_I32( l_y + Self:f_dy ) )
    RETURN NIL



