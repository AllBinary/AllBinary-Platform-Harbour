// Generated Code Do Not Modify
// package org.allbinary.graphics.color
#include "hbclass.ch"

CREATE CLASS ColorCacheableFactory INHERIT JObject
   METHOD initFields_ColorCacheableFactory()
   METHOD jifaces()
   METHOD jinit_ColorCacheableFactory_0()
   METHOD getInstance_1(l_key)
ENDCLASS

CREATE CLASS ColorCacheableFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ColorCacheableFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorCacheableFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorCacheableFactory_jstatics
   RETURN Self

METHOD initFields_ColorCacheableFactory() CLASS ColorCacheableFactory
   ColorCacheableFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS ColorCacheableFactory
   RETURN " CacheableInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_ColorCacheableFactory_0() CLASS ColorCacheableFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ColorCacheableFactory()
   RETURN Self

    
METHOD getInstance_1(l_key) CLASS ColorCacheableFactory
        RETURN ColorCacheable():jinit_ColorCacheable_1( l_key )



