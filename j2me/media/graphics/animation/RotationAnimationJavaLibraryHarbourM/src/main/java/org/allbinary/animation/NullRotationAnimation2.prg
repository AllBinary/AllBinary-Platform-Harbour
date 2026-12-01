// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS NullRotationAnimation2 INHERIT NullRotationAnimation
   METHOD initFields_NullRotationAnimation2()
   METHOD jinit_NullRotationAnimation2_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS NullRotationAnimation2_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NullRotationAnimation2_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullRotationAnimation2_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullRotationAnimation2_jstatics
   RETURN Self

METHOD initFields_NullRotationAnimation2() CLASS NullRotationAnimation2
   NullRotationAnimation2_jcls()
   RETURN Self

    
METHOD jinit_NullRotationAnimation2_0() CLASS NullRotationAnimation2
        ::NullRotationAnimation:jinit_NullRotationAnimation_3( AngleInfo_jcls():getInstance_1( AngleFactory_jcls():getInstance_0():f_QUARTER_TOTAL_ANGLE ), CircularIndexUtil_jcls():createInstance_1( 4 ), IndexedAnimationBehavior():jinit_IndexedAnimationBehavior_2( 1, 250 ) )
        ::initFields_NullRotationAnimation2()
   RETURN Self

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS NullRotationAnimation2
    RETURN NIL



