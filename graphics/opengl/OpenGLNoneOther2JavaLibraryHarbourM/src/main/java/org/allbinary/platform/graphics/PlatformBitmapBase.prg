// Generated Code Do Not Modify
// package org.allbinary.platform.graphics
#include "hbclass.ch"

CREATE CLASS PlatformBitmapBase INHERIT JObject
   VAR f_alpha INIT 0
   VAR f_basicColor
   METHOD initFields_PlatformBitmapBase()
   METHOD jinit_PlatformBitmapBase_0()
   METHOD getWidth_0()
   METHOD getHeight_0()
   METHOD getImage_0()
ENDCLASS

CREATE CLASS PlatformBitmapBase_jstatics
   VAR f_NULL_PLATFORM_BITMAP_BASE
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
    ::f_NULL_PLATFORM_BITMAP_BASE := PlatformBitmapBase():jinit_PlatformBitmapBase_0()
   RETURN Self

METHOD initFields_PlatformBitmapBase() CLASS PlatformBitmapBase
   PlatformBitmapBase_jcls()
    ::f_alpha := 255
    ::f_basicColor := BasicColorFactory_jcls():getInstance_0():f_NULL_COLOR
   RETURN Self

METHOD jinit_PlatformBitmapBase_0() CLASS PlatformBitmapBase
   ::JObject:jinit_JObject_0()
   ::initFields_PlatformBitmapBase()
   RETURN Self

    
METHOD getWidth_0() CLASS PlatformBitmapBase
        RETURN 0

    
METHOD getHeight_0() CLASS PlatformBitmapBase
        RETURN 0

    
METHOD getImage_0() CLASS PlatformBitmapBase
        RETURN NullImage_jcls():f_NULL_IMAGE



