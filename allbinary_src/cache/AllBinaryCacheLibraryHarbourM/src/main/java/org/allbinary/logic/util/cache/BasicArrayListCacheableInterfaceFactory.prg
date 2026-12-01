// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS BasicArrayListCacheableInterfaceFactory INHERIT JObject
   MESSAGE initFields_BasicArrayListCacheab_41b7d461b3 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_BasicArrayListCacheableInt_df9b988a0b METHOD jm2()
   METHOD getInstance_1(l_key)
ENDCLASS

CREATE CLASS BasicArrayListCacheableInterfaceFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicArrayListCacheableInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicArrayListCacheableInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicArrayListCacheableInterfaceFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BasicArrayListCacheableInterfaceFactory
   BasicArrayListCacheableInterfaceFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS BasicArrayListCacheableInterfaceFactory
   RETURN " CacheableInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jm2() CLASS BasicArrayListCacheableInterfaceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicArrayListCacheab_41b7d461b3()
   RETURN Self

    
METHOD getInstance_1(l_key) CLASS BasicArrayListCacheableInterfaceFactory
        RETURN BasicArrayListCacheable():jinit_BasicArrayListCacheable_0()



