// Generated Code Do Not Modify
// package org.allbinary.media.image.io
#include "hbclass.ch"

CREATE CLASS IIOImageCacheableFactory INHERIT JObject
   METHOD initFields_IIOImageCacheableFactory()
   METHOD jifaces()
   METHOD jinit_IIOImageCacheableFactory_0()
   METHOD getInstance_1(l_key)
ENDCLASS

CREATE CLASS IIOImageCacheableFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION IIOImageCacheableFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IIOImageCacheableFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IIOImageCacheableFactory_jstatics
   RETURN Self

METHOD initFields_IIOImageCacheableFactory() CLASS IIOImageCacheableFactory
   IIOImageCacheableFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS IIOImageCacheableFactory
   RETURN " CacheableInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_IIOImageCacheableFactory_0() CLASS IIOImageCacheableFactory
   ::JObject:jinit_JObject_0()
   ::initFields_IIOImageCacheableFactory()
   RETURN Self

    
METHOD getInstance_1(l_key) CLASS IIOImageCacheableFactory
        RETURN IIOImageCacheable():jinit_IIOImageCacheable_1( l_key )



