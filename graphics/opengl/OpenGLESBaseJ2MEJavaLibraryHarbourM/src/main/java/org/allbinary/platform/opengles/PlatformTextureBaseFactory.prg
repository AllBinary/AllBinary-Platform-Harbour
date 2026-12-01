// Generated Code Do Not Modify
// package org.allbinary.platform.opengles
#include "hbclass.ch"

CREATE CLASS PlatformTextureBaseFactory INHERIT JObject
   VAR f_commonStrings
   MESSAGE initFields_PlatformTextureBaseFactory METHOD jm1()
   METHOD jinit_PlatformTextureBaseFactory_0()
   METHOD load_6(l_gl, l_target, l_level, l_image, l_border, l_flip)
ENDCLASS

CREATE CLASS PlatformTextureBaseFactory_jstatics
   VAR f_NULL_PLATFORM_TEXTURE_BASE_FACTORY
   METHOD jclinit()
ENDCLASS

FUNCTION PlatformTextureBaseFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlatformTextureBaseFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlatformTextureBaseFactory_jstatics
    ::f_NULL_PLATFORM_TEXTURE_BASE_FACTORY := PlatformTextureBaseFactory():jinit_PlatformTextureBaseFactory_0()
   RETURN Self

METHOD jm1() CLASS PlatformTextureBaseFactory
   PlatformTextureBaseFactory_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jinit_PlatformTextureBaseFactory_0() CLASS PlatformTextureBaseFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PlatformTextureBaseFactory()
   RETURN Self

    
METHOD load_6(l_gl, l_target, l_level, l_image, l_border, l_flip) CLASS PlatformTextureBaseFactory
    RETURN NIL



