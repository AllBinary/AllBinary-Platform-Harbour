// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS CacheTypeFactory INHERIT JObject
   VAR f_NO_CACHE
   VAR f_CACHE
   VAR f_SET
   VAR f_CACHE_VECTOR
   METHOD initFields_CacheTypeFactory()
   METHOD jinit_CacheTypeFactory_0()
ENDCLASS

CREATE CLASS CacheTypeFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CacheTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CacheTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CacheTypeFactory_jstatics
    ::f_instance := CacheTypeFactory():jinit_CacheTypeFactory_0()
   RETURN Self

METHOD initFields_CacheTypeFactory() CLASS CacheTypeFactory
   CacheTypeFactory_jcls()
    ::f_NO_CACHE := CacheType():jinit_CacheType_2( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
    ::f_CACHE := CacheType():jinit_CacheType_2( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
    ::f_SET := CacheType():jinit_CacheType_2( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, e"Set" )
    ::f_CACHE_VECTOR := CacheType():jinit_CacheType_2( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
   RETURN Self

METHOD jinit_CacheTypeFactory_0() CLASS CacheTypeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CacheTypeFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS CacheTypeFactory_jstatics
        RETURN CacheTypeFactory_jcls():f_instance



