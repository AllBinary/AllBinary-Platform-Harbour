// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS IndexedAnimationBehavior INHERIT AnimationBehavior
   VAR f_frameDelayTime INIT 0
   VAR f_loopTotal INIT 0
   VAR f_elapsedTime INIT 0
   VAR f_loopIndex INIT 0
   METHOD initFields_IndexedAnimationBehavior()
   METHOD jinit_IndexedAnimationBehavior_2(l_loopTotal, l_frameDelayTime)
   METHOD reset_0()
ENDCLASS

CREATE CLASS IndexedAnimationBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION IndexedAnimationBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IndexedAnimationBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IndexedAnimationBehavior_jstatics
   RETURN Self

METHOD initFields_IndexedAnimationBehavior() CLASS IndexedAnimationBehavior
   IndexedAnimationBehavior_jcls()
   RETURN Self

    
METHOD jinit_IndexedAnimationBehavior_2(l_loopTotal, l_frameDelayTime) CLASS IndexedAnimationBehavior
   ::AnimationBehavior:jinit_AnimationBehavior_0()
   ::initFields_IndexedAnimationBehavior()
        Self:f_loopTotal := l_loopTotal
        Self:f_frameDelayTime := l_frameDelayTime
   RETURN Self

    
METHOD reset_0() CLASS IndexedAnimationBehavior
        Self:f_loopIndex := 0
    RETURN NIL



