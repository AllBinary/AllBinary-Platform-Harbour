// Generated Code Do Not Modify
// package org.allbinary.debug
#include "hbclass.ch"

CREATE CLASS DebugFactory INHERIT JObject
   METHOD initFields_DebugFactory()
   METHOD jinit_DebugFactory_0()
ENDCLASS

CREATE CLASS DebugFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DebugFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DebugFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DebugFactory_jstatics
   RETURN Self

METHOD initFields_DebugFactory() CLASS DebugFactory
   DebugFactory_jcls()
   RETURN Self

METHOD jinit_DebugFactory_0() CLASS DebugFactory
   ::JObject:jinit_JObject_0()
   ::initFields_DebugFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS DebugFactory_jstatics
        RETURN NoDebug_jcls():getInstance_0()



