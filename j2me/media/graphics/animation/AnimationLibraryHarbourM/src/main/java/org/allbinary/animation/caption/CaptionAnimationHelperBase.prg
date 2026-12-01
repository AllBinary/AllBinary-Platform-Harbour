// Generated Code Do Not Modify
// package org.allbinary.animation.caption
#include "hbclass.ch"

CREATE CLASS CaptionAnimationHelperBase INHERIT Animation
   MESSAGE initFields_CaptionAnimationHelperBase METHOD jm1()
   METHOD jinit_CaptionAnimationHelperBase_0()
   METHOD isShowing_0()
   METHOD tick_0()
   METHOD update_2(l_message, l_basicColor)
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS CaptionAnimationHelperBase_jstatics
   VAR f_INSTANCE
   METHOD jclinit()
ENDCLASS

FUNCTION CaptionAnimationHelperBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CaptionAnimationHelperBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CaptionAnimationHelperBase_jstatics
    ::f_INSTANCE := CaptionAnimationHelperBase():jinit_CaptionAnimationHelperBase_0()
   RETURN Self

METHOD jm1() CLASS CaptionAnimationHelperBase
   CaptionAnimationHelperBase_jcls()
   RETURN Self

METHOD jinit_CaptionAnimationHelperBase_0() CLASS CaptionAnimationHelperBase
   ::Animation:jinit_Animation_0()
   ::initFields_CaptionAnimationHelperBase()
   RETURN Self

    
METHOD isShowing_0() CLASS CaptionAnimationHelperBase
        RETURN .F.

    
METHOD tick_0() CLASS CaptionAnimationHelperBase
    RETURN NIL

    
METHOD update_2(l_message, l_basicColor) CLASS CaptionAnimationHelperBase
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS CaptionAnimationHelperBase
    RETURN NIL



