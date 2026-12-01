// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS PoolTypeFactory INHERIT JObject
   VAR f_VECTOR_POOL
   METHOD initFields_PoolTypeFactory()
   METHOD jinit_PoolTypeFactory_0()
ENDCLASS

CREATE CLASS PoolTypeFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PoolTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PoolTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PoolTypeFactory_jstatics
    ::f_instance := PoolTypeFactory():jinit_PoolTypeFactory_0()
   RETURN Self

METHOD initFields_PoolTypeFactory() CLASS PoolTypeFactory
   PoolTypeFactory_jcls()
    ::f_VECTOR_POOL := PoolType():jinit_PoolType_1( CacheTypeFactory_jcls():getInstance_0():f_NO_CACHE )
   RETURN Self

METHOD jinit_PoolTypeFactory_0() CLASS PoolTypeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PoolTypeFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS PoolTypeFactory_jstatics
        RETURN PoolTypeFactory_jcls():f_instance



