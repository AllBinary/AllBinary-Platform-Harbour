// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS AutomaticCacheInterfaceFactory INHERIT JObject
   MESSAGE initFields_AutomaticCacheInterfaceFactory METHOD jm1()
   MESSAGE jinit_AutomaticCacheInterfaceFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS AutomaticCacheInterfaceFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_3(l_cacheableInterfaceFactoryInterface, l_cacheType, l_cachePolicy)
ENDCLASS

FUNCTION AutomaticCacheInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AutomaticCacheInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AutomaticCacheInterfaceFactory_jstatics
   RETURN Self

METHOD jm1() CLASS AutomaticCacheInterfaceFactory
   AutomaticCacheInterfaceFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS AutomaticCacheInterfaceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AutomaticCacheInterfaceFactory()
   RETURN Self

    
METHOD getInstance_3(l_cacheableInterfaceFactoryInterface, l_cacheType, l_cachePolicy) CLASS AutomaticCacheInterfaceFactory_jstatics
        Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No such " + l_cacheType:toString_0() ) ) ) )



