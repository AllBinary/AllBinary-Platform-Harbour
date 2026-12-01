// Generated Code Do Not Modify
// package org.allbinary.animation.transition.shake
#include "hbclass.ch"

CREATE CLASS ShakeEvent INHERIT JObject
   METHOD initFields_ShakeEvent()
   METHOD jinit_ShakeEvent_0()
ENDCLASS

CREATE CLASS ShakeEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShakeEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShakeEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShakeEvent_jstatics
   RETURN Self

METHOD initFields_ShakeEvent() CLASS ShakeEvent
   ShakeEvent_jcls()
   RETURN Self

    
METHOD jinit_ShakeEvent_0() CLASS ShakeEvent
   ::JObject:jinit_JObject_0()
   ::initFields_ShakeEvent()
   RETURN Self



