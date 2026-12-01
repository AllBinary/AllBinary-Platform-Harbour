// Generated Code Do Not Modify
// package org.allbinary.animation.transition.shake
#include "hbclass.ch"

CREATE CLASS ShakeAnimationListener INHERIT JObject
   METHOD initFields_ShakeAnimationListener()
   METHOD jinit_ShakeAnimationListener_0()
   METHOD onSmallShakeEvent_0()
   METHOD onMediumShakeEvent_0()
   METHOD onLargeShakeEvent_0()
   METHOD onShakeEvent_1(l_shakeEvent)
   METHOD getType_0()
ENDCLASS

CREATE CLASS ShakeAnimationListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShakeAnimationListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShakeAnimationListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShakeAnimationListener_jstatics
   RETURN Self

METHOD initFields_ShakeAnimationListener() CLASS ShakeAnimationListener
   ShakeAnimationListener_jcls()
   RETURN Self

METHOD jinit_ShakeAnimationListener_0() CLASS ShakeAnimationListener
   ::JObject:jinit_JObject_0()
   ::initFields_ShakeAnimationListener()
   RETURN Self

    
METHOD onSmallShakeEvent_0() CLASS ShakeAnimationListener
    RETURN NIL

    
METHOD onMediumShakeEvent_0() CLASS ShakeAnimationListener
    RETURN NIL

    
METHOD onLargeShakeEvent_0() CLASS ShakeAnimationListener
    RETURN NIL

    
METHOD onShakeEvent_1(l_shakeEvent) CLASS ShakeAnimationListener
    RETURN NIL

    
METHOD getType_0() CLASS ShakeAnimationListener
        RETURN 0



