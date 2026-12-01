// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS NullIndexedAnimation INHERIT IndexedAnimation
   METHOD initFields_NullIndexedAnimation()
   METHOD jinit_NullIndexedAnimation_1(l_animationBehavior)
   METHOD getAnimationSize_0()
ENDCLASS

CREATE CLASS NullIndexedAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NullIndexedAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullIndexedAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullIndexedAnimation_jstatics
   RETURN Self

METHOD initFields_NullIndexedAnimation() CLASS NullIndexedAnimation
   NullIndexedAnimation_jcls()
   RETURN Self

    
METHOD jinit_NullIndexedAnimation_1(l_animationBehavior) CLASS NullIndexedAnimation
        ::IndexedAnimation:jinit_IndexedAnimation_1( l_animationBehavior )
        ::initFields_NullIndexedAnimation()
   RETURN Self

    
METHOD getAnimationSize_0() CLASS NullIndexedAnimation
        RETURN 0



