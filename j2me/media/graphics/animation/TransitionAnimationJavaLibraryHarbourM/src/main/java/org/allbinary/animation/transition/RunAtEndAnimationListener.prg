// Generated Code Do Not Modify
// package org.allbinary.animation.transition
#include "hbclass.ch"

CREATE CLASS RunAtEndAnimationListener INHERIT JObject
   VAR f_runnable
   METHOD initFields_RunAtEndAnimationListener()
   METHOD jifaces()
   METHOD jinit_RunAtEndAnimationListener_1(l_runnable)
   METHOD onPlatformAnimationStart_0()
   METHOD onPlatformAnimationEnd_0()
   METHOD onPlatformAnimationRepeat_0()
ENDCLASS

CREATE CLASS RunAtEndAnimationListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RunAtEndAnimationListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RunAtEndAnimationListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RunAtEndAnimationListener_jstatics
   RETURN Self

METHOD initFields_RunAtEndAnimationListener() CLASS RunAtEndAnimationListener
   RunAtEndAnimationListener_jcls()
   RETURN Self

METHOD jifaces() CLASS RunAtEndAnimationListener
   RETURN " AnimationListenerInterface " + ::JObject:jifaces()

    
METHOD jinit_RunAtEndAnimationListener_1(l_runnable) CLASS RunAtEndAnimationListener
   ::JObject:jinit_JObject_0()
   ::initFields_RunAtEndAnimationListener()
        Self:f_runnable := l_runnable
   RETURN Self

    
METHOD onPlatformAnimationStart_0() CLASS RunAtEndAnimationListener
    RETURN NIL

    
METHOD onPlatformAnimationEnd_0() CLASS RunAtEndAnimationListener
    RETURN NIL

    
METHOD onPlatformAnimationRepeat_0() CLASS RunAtEndAnimationListener
    RETURN NIL



