// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AdjustedImageBaseRotationAnimation INHERIT ImageBaseRotationAnimation
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   MESSAGE initFields_AdjustedImageBaseRota_e141cab7b9 METHOD jm1()
   MESSAGE jinit_AdjustedImageBaseRotationAnimation_6 METHOD jm2(l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior)
   METHOD init_2(l_dx, l_dy)
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS AdjustedImageBaseRotationAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdjustedImageBaseRotationAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdjustedImageBaseRotationAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdjustedImageBaseRotationAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS AdjustedImageBaseRotationAnimation
   AdjustedImageBaseRotationAnimation_jcls()
   RETURN Self

    
METHOD jm2(l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior) CLASS AdjustedImageBaseRotationAnimation
        ::ImageBaseRotationAnimation:jinit_ImageBaseRotationAnimation_4( l_image, l_angleInfo, l_totalAngle, l_animationBehavior )
        ::initFields_AdjustedImageBaseRota_e141cab7b9()
        ::init_2( l_dx, l_dy )
   RETURN Self

    
METHOD init_2(l_dx, l_dy) CLASS AdjustedImageBaseRotationAnimation
        Self:f_dx := l_dx
        Self:f_dy := l_dy
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS AdjustedImageBaseRotationAnimation
        ::ImageBaseRotationAnimation:paintXY_3( l_graphics, JR_I32( l_x + Self:f_dx ), JR_I32( l_y + Self:f_dy ) )
    RETURN NIL



