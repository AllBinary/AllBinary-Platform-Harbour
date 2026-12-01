// Generated Code Do Not Modify
// package org.allbinary.media.image.cache
#include "hbclass.ch"

CREATE CLASS BufferedImageCacheableFactory INHERIT JObject
   MESSAGE initFields_BufferedImageCacheableFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_BufferedImageCacheableFactory_0 METHOD jm2()
   METHOD getInstance_1(l_key)
ENDCLASS

CREATE CLASS BufferedImageCacheableFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BufferedImageCacheableFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BufferedImageCacheableFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BufferedImageCacheableFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BufferedImageCacheableFactory
   BufferedImageCacheableFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS BufferedImageCacheableFactory
   RETURN " CacheableInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS BufferedImageCacheableFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BufferedImageCacheableFactory()
   RETURN Self

    
METHOD getInstance_1(l_key) CLASS BufferedImageCacheableFactory
        RETURN BufferedImageCacheable():jinit_BufferedImageCacheable_1( l_key )



