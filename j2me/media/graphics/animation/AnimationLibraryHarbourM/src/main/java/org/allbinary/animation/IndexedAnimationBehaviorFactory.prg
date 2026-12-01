// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS IndexedAnimationBehaviorFactory INHERIT AnimationBehaviorFactory
   VAR f_frameDelayTime INIT 0
   VAR f_loopTotal INIT 0
   MESSAGE initFields_IndexedAnimationBehaviorFactory METHOD jm1()
   MESSAGE jinit_IndexedAnimationBehaviorFactory_2 METHOD jm2(l_loopTotal, l_frameDelayTime)
   METHOD getOrCreateInstance_0()
ENDCLASS

CREATE CLASS IndexedAnimationBehaviorFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION IndexedAnimationBehaviorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IndexedAnimationBehaviorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IndexedAnimationBehaviorFactory_jstatics
   RETURN Self

METHOD jm1() CLASS IndexedAnimationBehaviorFactory
   IndexedAnimationBehaviorFactory_jcls()
   RETURN Self

    
METHOD jm2(l_loopTotal, l_frameDelayTime) CLASS IndexedAnimationBehaviorFactory
   ::AnimationBehaviorFactory:jinit_AnimationBehaviorFactory_0()
   ::initFields_IndexedAnimationBehaviorFactory()
        Self:f_loopTotal := l_loopTotal
        Self:f_frameDelayTime := l_frameDelayTime
   RETURN Self

    
METHOD getOrCreateInstance_0() CLASS IndexedAnimationBehaviorFactory
        RETURN IndexedAnimationBehavior():jinit_IndexedAnimationBehavior_2( Self:f_loopTotal, Self:f_frameDelayTime )



