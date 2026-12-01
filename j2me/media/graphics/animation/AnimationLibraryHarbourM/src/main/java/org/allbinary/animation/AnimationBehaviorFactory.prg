// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS AnimationBehaviorFactory INHERIT JObject
   METHOD initFields_AnimationBehaviorFactory()
   METHOD jinit_AnimationBehaviorFactory_0()
   METHOD getOrCreateInstance_0()
ENDCLASS

CREATE CLASS AnimationBehaviorFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AnimationBehaviorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnimationBehaviorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnimationBehaviorFactory_jstatics
    ::f_instance := AnimationBehaviorFactory():jinit_AnimationBehaviorFactory_0()
   RETURN Self

METHOD initFields_AnimationBehaviorFactory() CLASS AnimationBehaviorFactory
   AnimationBehaviorFactory_jcls()
   RETURN Self

METHOD jinit_AnimationBehaviorFactory_0() CLASS AnimationBehaviorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AnimationBehaviorFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS AnimationBehaviorFactory_jstatics
        RETURN AnimationBehaviorFactory_jcls():f_instance

    
METHOD getOrCreateInstance_0() CLASS AnimationBehaviorFactory
        RETURN AnimationBehavior_jcls():getInstance_0()



