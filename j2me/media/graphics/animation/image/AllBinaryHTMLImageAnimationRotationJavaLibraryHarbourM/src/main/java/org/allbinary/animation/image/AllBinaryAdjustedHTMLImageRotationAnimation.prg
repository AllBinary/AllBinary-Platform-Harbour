// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AllBinaryAdjustedHTMLImageRotationAnimation INHERIT AllBinaryHTMLImageRotationAnimation
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   MESSAGE initFields_AllBinaryAdjustedHTML_151fc2a955 METHOD jm1()
   MESSAGE jinit_AllBinaryAdjustedHTMLImage_957b9865b4 METHOD jm2(l_originalImage, l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior)
   METHOD init_2(l_dx, l_dy)
   METHOD setDx_1(l_dx)
   METHOD getDx_0()
   METHOD setDy_1(l_dy)
   METHOD getDy_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS AllBinaryAdjustedHTMLImageRotationAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryAdjustedHTMLImageRotationAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryAdjustedHTMLImageRotationAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryAdjustedHTMLImageRotationAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryAdjustedHTMLImageRotationAnimation
   AllBinaryAdjustedHTMLImageRotationAnimation_jcls()
   RETURN Self

    
METHOD jm2(l_originalImage, l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior) CLASS AllBinaryAdjustedHTMLImageRotationAnimation
        ::AllBinaryHTMLImageRotationAnimation:jinit_AllBinaryHTMLImageRotationAnimation_5( l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior )
        ::initFields_AllBinaryAdjustedHTML_151fc2a955()
        ::init_2( l_dx, l_dy )
   RETURN Self

    
METHOD init_2(l_dx, l_dy) CLASS AllBinaryAdjustedHTMLImageRotationAnimation
        Self:f_dx := l_dx
        Self:f_dy := l_dy
    RETURN NIL

    
METHOD setDx_1(l_dx) CLASS AllBinaryAdjustedHTMLImageRotationAnimation
        Self:f_dx := l_dx
    RETURN NIL

    
METHOD getDx_0() CLASS AllBinaryAdjustedHTMLImageRotationAnimation
        RETURN Self:f_dx

    
METHOD setDy_1(l_dy) CLASS AllBinaryAdjustedHTMLImageRotationAnimation
        Self:f_dy := l_dy
    RETURN NIL

    
METHOD getDy_0() CLASS AllBinaryAdjustedHTMLImageRotationAnimation
        RETURN Self:f_dy

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS AllBinaryAdjustedHTMLImageRotationAnimation
        ::AllBinaryHTMLImageRotationAnimation:paintXY_3( l_graphics, JR_I32( l_x + Self:f_dx ), JR_I32( l_y + Self:f_dy ) )
    RETURN NIL



