// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLImageCacheFactory INHERIT JObject
   METHOD initFields_OpenGLImageCacheFactory()
   METHOD jinit_OpenGLImageCacheFactory_0()
ENDCLASS

CREATE CLASS OpenGLImageCacheFactory_jstatics
   VAR f_IMAGE_CACHE
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD init_0()
ENDCLASS

FUNCTION OpenGLImageCacheFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLImageCacheFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLImageCacheFactory_jstatics
    ::f_IMAGE_CACHE := ImageCache_jcls():f_NULL_IMAGE_CACHE
   RETURN Self

METHOD initFields_OpenGLImageCacheFactory() CLASS OpenGLImageCacheFactory
   OpenGLImageCacheFactory_jcls()
   RETURN Self

METHOD jinit_OpenGLImageCacheFactory_0() CLASS OpenGLImageCacheFactory
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLImageCacheFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLImageCacheFactory_jstatics
        RETURN OpenGLImageCacheFactory_jcls():f_IMAGE_CACHE

    
METHOD init_0() CLASS OpenGLImageCacheFactory_jstatics
        IF ( OpenGLImageCacheFactory_jcls():f_IMAGE_CACHE == NIL )
        ENDIF
    RETURN NIL



