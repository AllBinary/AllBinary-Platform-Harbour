// Generated Code Do Not Modify
// package org.allbinary.animation.transition.shake
#include "hbclass.ch"

CREATE CLASS ShakeAnimationListenerFactory INHERIT JObject
   MESSAGE initFields_ShakeAnimationListenerFactory METHOD jm1()
   MESSAGE jinit_ShakeAnimationListenerFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS ShakeAnimationListenerFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ShakeAnimationListenerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShakeAnimationListenerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShakeAnimationListenerFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ShakeAnimationListenerFactory
   ShakeAnimationListenerFactory_jcls()
   RETURN Self

METHOD jm2() CLASS ShakeAnimationListenerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ShakeAnimationListenerFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ShakeAnimationListenerFactory_jstatics
        RETURN NoShakeAnimationListener():jinit_NoShakeAnimationListener_0()



