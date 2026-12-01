// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS PoolType INHERIT JObject
   VAR f_cacheType
   METHOD initFields_PoolType()
   METHOD jinit_PoolType_1(l_cacheType)
   METHOD getCacheType_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS PoolType_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PoolType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PoolType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PoolType_jstatics
   RETURN Self

METHOD initFields_PoolType() CLASS PoolType
   PoolType_jcls()
   RETURN Self

    
METHOD jinit_PoolType_1(l_cacheType) CLASS PoolType
   ::JObject:jinit_JObject_0()
   ::initFields_PoolType()
        Self:f_cacheType := l_cacheType
   RETURN Self

    
METHOD getCacheType_0() CLASS PoolType
        RETURN Self:f_cacheType

    
METHOD toString_0() CLASS PoolType
   LOCAL l_POOL_TYPE
        l_POOL_TYPE := e"PoolType: "
        RETURN ( l_POOL_TYPE + ::getCacheType_0():toString_0() )



