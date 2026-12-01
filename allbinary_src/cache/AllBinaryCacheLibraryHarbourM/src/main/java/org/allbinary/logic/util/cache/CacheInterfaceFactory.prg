// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS CacheInterfaceFactory INHERIT JObject
   METHOD initFields_CacheInterfaceFactory()
   METHOD jinit_CacheInterfaceFactory_0()
ENDCLASS

CREATE CLASS CacheInterfaceFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_2(l_cacheType, l_cachePolicy)
ENDCLASS

FUNCTION CacheInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CacheInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CacheInterfaceFactory_jstatics
   RETURN Self

METHOD initFields_CacheInterfaceFactory() CLASS CacheInterfaceFactory
   CacheInterfaceFactory_jcls()
   RETURN Self

    
METHOD jinit_CacheInterfaceFactory_0() CLASS CacheInterfaceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CacheInterfaceFactory()
   RETURN Self

    
METHOD getInstance_2(l_cacheType, l_cachePolicy) CLASS CacheInterfaceFactory_jstatics
        Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No such " + l_cacheType:toString_0() ) ) ) )



