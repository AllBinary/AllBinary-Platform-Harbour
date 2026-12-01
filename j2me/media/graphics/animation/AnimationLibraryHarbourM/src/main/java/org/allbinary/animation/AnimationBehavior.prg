// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS AnimationBehavior INHERIT JObject
   METHOD initFields_AnimationBehavior()
   METHOD jinit_AnimationBehavior_0()
   METHOD reset_0()
ENDCLASS

CREATE CLASS AnimationBehavior_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AnimationBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnimationBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnimationBehavior_jstatics
    ::f_instance := AnimationBehavior():jinit_AnimationBehavior_0()
   RETURN Self

METHOD initFields_AnimationBehavior() CLASS AnimationBehavior
   AnimationBehavior_jcls()
   RETURN Self

METHOD jinit_AnimationBehavior_0() CLASS AnimationBehavior
   ::JObject:jinit_JObject_0()
   ::initFields_AnimationBehavior()
   RETURN Self

    
METHOD getInstance_0() CLASS AnimationBehavior_jstatics
        RETURN AnimationBehavior_jcls():f_instance

    
METHOD reset_0() CLASS AnimationBehavior
    RETURN NIL



