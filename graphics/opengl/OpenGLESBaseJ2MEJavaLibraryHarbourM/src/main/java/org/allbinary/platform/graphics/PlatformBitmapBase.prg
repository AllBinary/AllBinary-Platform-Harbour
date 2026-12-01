// Generated Code Do Not Modify
// package org.allbinary.platform.graphics
#include "hbclass.ch"

CREATE CLASS PlatformBitmapBase INHERIT JObject
   METHOD initFields_PlatformBitmapBase()
   METHOD jinit_PlatformBitmapBase_0()
   METHOD getImage_0()
ENDCLASS

CREATE CLASS PlatformBitmapBase_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PlatformBitmapBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlatformBitmapBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlatformBitmapBase_jstatics
   RETURN Self

METHOD initFields_PlatformBitmapBase() CLASS PlatformBitmapBase
   PlatformBitmapBase_jcls()
   RETURN Self

METHOD jinit_PlatformBitmapBase_0() CLASS PlatformBitmapBase
   ::JObject:jinit_JObject_0()
   ::initFields_PlatformBitmapBase()
   RETURN Self

    
METHOD getImage_0() CLASS PlatformBitmapBase
        RETURN NullImage_jcls():f_NULL_IMAGE



