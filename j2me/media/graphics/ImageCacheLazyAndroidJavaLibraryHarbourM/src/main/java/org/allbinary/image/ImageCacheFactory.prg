// Generated Code Do Not Modify
// package org.allbinary.image
#include "hbclass.ch"

CREATE CLASS ImageCacheFactory INHERIT JObject
   METHOD initFields_ImageCacheFactory()
   METHOD jinit_ImageCacheFactory_0()
ENDCLASS

CREATE CLASS ImageCacheFactory_jstatics
   VAR f_IMAGE_CACHE
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD init_0()
ENDCLASS

FUNCTION ImageCacheFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageCacheFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageCacheFactory_jstatics
    ::f_IMAGE_CACHE := ImageCache():jinit_ImageCache_0()
   RETURN Self

METHOD initFields_ImageCacheFactory() CLASS ImageCacheFactory
   ImageCacheFactory_jcls()
   RETURN Self

METHOD jinit_ImageCacheFactory_0() CLASS ImageCacheFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ImageCacheFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageCacheFactory_jstatics
        RETURN ImageCacheFactory_jcls():f_IMAGE_CACHE

    
METHOD init_0() CLASS ImageCacheFactory_jstatics
    RETURN NIL



