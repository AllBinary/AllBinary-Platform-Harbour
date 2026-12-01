// Generated Code Do Not Modify
// package org.allbinary.graphics.color
#include "hbclass.ch"

CREATE CLASS BasicColorUtilFactory INHERIT JObject
   METHOD initFields_BasicColorUtilFactory()
   METHOD jinit_BasicColorUtilFactory_0()
ENDCLASS

CREATE CLASS BasicColorUtilFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicColorUtilFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicColorUtilFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicColorUtilFactory_jstatics
   RETURN Self

METHOD initFields_BasicColorUtilFactory() CLASS BasicColorUtilFactory
   BasicColorUtilFactory_jcls()
   RETURN Self

METHOD jinit_BasicColorUtilFactory_0() CLASS BasicColorUtilFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicColorUtilFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicColorUtilFactory_jstatics
        RETURN BasicColorUtil_jcls():getInstance_0()



