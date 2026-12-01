// Generated Code Do Not Modify
// package org.allbinary.platform.graphics
#include "hbclass.ch"

CREATE CLASS PlatformBitmapBaseFactory INHERIT JObject
   METHOD initFields_PlatformBitmapBaseFactory()
   METHOD jinit_PlatformBitmapBaseFactory_0()
   METHOD createBitmap_1(l_image)
ENDCLASS

CREATE CLASS PlatformBitmapBaseFactory_jstatics
   VAR f_NULL_PLATFORM_BITMAP_BASE_FACTORY
   METHOD jclinit()
ENDCLASS

FUNCTION PlatformBitmapBaseFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlatformBitmapBaseFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlatformBitmapBaseFactory_jstatics
    ::f_NULL_PLATFORM_BITMAP_BASE_FACTORY := PlatformBitmapBaseFactory():jinit_PlatformBitmapBaseFactory_0()
   RETURN Self

METHOD initFields_PlatformBitmapBaseFactory() CLASS PlatformBitmapBaseFactory
   PlatformBitmapBaseFactory_jcls()
   RETURN Self

METHOD jinit_PlatformBitmapBaseFactory_0() CLASS PlatformBitmapBaseFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PlatformBitmapBaseFactory()
   RETURN Self

    
METHOD createBitmap_1(l_image) CLASS PlatformBitmapBaseFactory
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



