// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS AnimationEventHandler INHERIT BasicEventHandler
   METHOD initFields_AnimationEventHandler()
   METHOD jinit_AnimationEventHandler_0()
ENDCLASS

CREATE CLASS AnimationEventHandler_jstatics
   VAR f_eventHandler
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AnimationEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnimationEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnimationEventHandler_jstatics
    ::f_eventHandler := AnimationEventHandler():jinit_AnimationEventHandler_0()
   RETURN Self

METHOD initFields_AnimationEventHandler() CLASS AnimationEventHandler
   AnimationEventHandler_jcls()
   RETURN Self

    
METHOD jinit_AnimationEventHandler_0() CLASS AnimationEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_AnimationEventHandler()
   RETURN Self

    
METHOD getInstance_0() CLASS AnimationEventHandler_jstatics
        RETURN AnimationEventHandler_jcls():f_eventHandler



