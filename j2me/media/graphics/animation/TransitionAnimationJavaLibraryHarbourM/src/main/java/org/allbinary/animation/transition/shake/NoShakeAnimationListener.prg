// Generated Code Do Not Modify
// package org.allbinary.animation.transition.shake
#include "hbclass.ch"

CREATE CLASS NoShakeAnimationListener INHERIT ShakeAnimationListener
   METHOD initFields_NoShakeAnimationListener()
   METHOD jinit_NoShakeAnimationListener_0()
ENDCLASS

CREATE CLASS NoShakeAnimationListener_jstatics
   VAR f_NO_SHAKE_ANIMATION_LISTENER
   METHOD jclinit()
ENDCLASS

FUNCTION NoShakeAnimationListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoShakeAnimationListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoShakeAnimationListener_jstatics
    ::f_NO_SHAKE_ANIMATION_LISTENER := NoShakeAnimationListener():jinit_NoShakeAnimationListener_0()
   RETURN Self

METHOD initFields_NoShakeAnimationListener() CLASS NoShakeAnimationListener
   NoShakeAnimationListener_jcls()
   RETURN Self

METHOD jinit_NoShakeAnimationListener_0() CLASS NoShakeAnimationListener
   ::ShakeAnimationListener:jinit_ShakeAnimationListener_0()
   ::initFields_NoShakeAnimationListener()
   RETURN Self



