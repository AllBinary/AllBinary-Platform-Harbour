// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS ColorLessVectorAnimation INHERIT VectorAnimation
   METHOD initFields_ColorLessVectorAnimation()
   METHOD jinit_ColorLessVectorAnimation_2(l_currentPoints, l_animationBehavior)
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS ColorLessVectorAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ColorLessVectorAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorLessVectorAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorLessVectorAnimation_jstatics
   RETURN Self

METHOD initFields_ColorLessVectorAnimation() CLASS ColorLessVectorAnimation
   ColorLessVectorAnimation_jcls()
   RETURN Self

    
METHOD jinit_ColorLessVectorAnimation_2(l_currentPoints, l_animationBehavior) CLASS ColorLessVectorAnimation
        ::VectorAnimation:jinit_VectorAnimation_3( l_currentPoints, BasicColorFactory_jcls():getInstance_0():f_WHITE, l_animationBehavior )
        ::initFields_ColorLessVectorAnimation()
   RETURN Self

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS ColorLessVectorAnimation
        ::paintVectors_3( l_graphics, l_x, l_y )
    RETURN NIL



