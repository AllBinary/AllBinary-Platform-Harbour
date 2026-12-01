// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS NullIndexedAnimationInner INHERIT NullIndexedAnimation
   METHOD initFields_NullIndexedAnimationInner()
   METHOD jinit_NullIndexedAnimationInner_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS NullIndexedAnimationInner_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NullIndexedAnimationInner_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullIndexedAnimationInner_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullIndexedAnimationInner_jstatics
   RETURN Self

METHOD initFields_NullIndexedAnimationInner() CLASS NullIndexedAnimationInner
   NullIndexedAnimationInner_jcls()
   RETURN Self

    
METHOD jinit_NullIndexedAnimationInner_0() CLASS NullIndexedAnimationInner
        ::NullIndexedAnimation:jinit_NullIndexedAnimation_1( IndexedAnimationBehavior():jinit_IndexedAnimationBehavior_2( 1, 250 ) )
        ::initFields_NullIndexedAnimationInner()
   RETURN Self

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS NullIndexedAnimationInner
    RETURN NIL



