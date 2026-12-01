// Generated Code Do Not Modify
// package org.allbinary.animation.transition.shake
#include "hbclass.ch"

CREATE CLASS ShakeEventFactory INHERIT JObject
   VAR f_MICRO
   VAR f_SMALL
   VAR f_MEDIUM
   VAR f_LARGE
   METHOD initFields_ShakeEventFactory()
   METHOD jinit_ShakeEventFactory_0()
   METHOD init_0()
ENDCLASS

CREATE CLASS ShakeEventFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ShakeEventFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShakeEventFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShakeEventFactory_jstatics
    ::f_instance := ShakeEventFactory():jinit_ShakeEventFactory_0()
   RETURN Self

METHOD initFields_ShakeEventFactory() CLASS ShakeEventFactory
   ShakeEventFactory_jcls()
    ::f_MICRO := ShakeEvent():jinit_ShakeEvent_0()
    ::f_SMALL := ShakeEvent():jinit_ShakeEvent_0()
    ::f_MEDIUM := ShakeEvent():jinit_ShakeEvent_0()
    ::f_LARGE := ShakeEvent():jinit_ShakeEvent_0()
   RETURN Self

METHOD jinit_ShakeEventFactory_0() CLASS ShakeEventFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ShakeEventFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ShakeEventFactory_jstatics
        RETURN ShakeEventFactory_jcls():f_instance

    
METHOD init_0() CLASS ShakeEventFactory
    RETURN NIL



