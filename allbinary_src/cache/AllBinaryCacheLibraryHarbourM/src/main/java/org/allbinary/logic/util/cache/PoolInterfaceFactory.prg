// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS PoolInterfaceFactory INHERIT JObject
   METHOD initFields_PoolInterfaceFactory()
   METHOD jinit_PoolInterfaceFactory_0()
ENDCLASS

CREATE CLASS PoolInterfaceFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_3(l_cacheableInterfaceFactoryInterface, l_poolType, l_cachePolicy)
ENDCLASS

FUNCTION PoolInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PoolInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PoolInterfaceFactory_jstatics
   RETURN Self

METHOD initFields_PoolInterfaceFactory() CLASS PoolInterfaceFactory
   PoolInterfaceFactory_jcls()
   RETURN Self

    
METHOD jinit_PoolInterfaceFactory_0() CLASS PoolInterfaceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PoolInterfaceFactory()
   RETURN Self

    
METHOD getInstance_3(l_cacheableInterfaceFactoryInterface, l_poolType, l_cachePolicy) CLASS PoolInterfaceFactory_jstatics
        Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No Such PoolType: " + l_poolType:toString_0() ) ) ) )



