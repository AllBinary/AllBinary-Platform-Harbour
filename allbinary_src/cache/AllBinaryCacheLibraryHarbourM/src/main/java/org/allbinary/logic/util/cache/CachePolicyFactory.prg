// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS CachePolicyFactory INHERIT JObject
   VAR f_NAME
   VAR f_MAX_TIME_THOUSAND_MAX
   VAR f_THIRTY_MINUTES_TEN_THOUSAND_MAX
   VAR f_THIRTY_MINUTES_FIFTY_THOUSAND_MAX
   VAR f_ONE_MINUTE_FIVE_MAX
   VAR f_ONE_MINUTE_TEN_MAX
   VAR f_ONE_MINUTE_ONE_HUNDRED_MAX
   METHOD initFields_CachePolicyFactory()
   METHOD jinit_CachePolicyFactory_0()
ENDCLASS

CREATE CLASS CachePolicyFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CachePolicyFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CachePolicyFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CachePolicyFactory_jstatics
    ::f_instance := CachePolicyFactory():jinit_CachePolicyFactory_0()
   RETURN Self

METHOD initFields_CachePolicyFactory() CLASS CachePolicyFactory
   CachePolicyFactory_jcls()
    ::f_NAME := e"lru"
    ::f_MAX_TIME_THOUSAND_MAX := CachePolicy():jinit_CachePolicy_3( Self:f_NAME, Long_jcls():f_MAX_VALUE, 1000 )
    ::f_THIRTY_MINUTES_TEN_THOUSAND_MAX := CachePolicy():jinit_CachePolicy_3( Self:f_NAME, JR_I32( JR_I32( 1000 * 60 ) * 30 ), 10000 )
    ::f_THIRTY_MINUTES_FIFTY_THOUSAND_MAX := CachePolicy():jinit_CachePolicy_3( Self:f_NAME, JR_I32( JR_I32( 1000 * 60 ) * 30 ), 100000 )
    ::f_ONE_MINUTE_FIVE_MAX := CachePolicy():jinit_CachePolicy_3( Self:f_NAME, JR_I32( JR_I32( 1000 * 60 ) * 1 ), 5 )
    ::f_ONE_MINUTE_TEN_MAX := CachePolicy():jinit_CachePolicy_3( Self:f_NAME, JR_I32( JR_I32( 1000 * 60 ) * 1 ), 10 )
    ::f_ONE_MINUTE_ONE_HUNDRED_MAX := CachePolicy():jinit_CachePolicy_3( Self:f_NAME, JR_I32( JR_I32( 1000 * 60 ) * 1 ), 100 )
   RETURN Self

METHOD jinit_CachePolicyFactory_0() CLASS CachePolicyFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CachePolicyFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS CachePolicyFactory_jstatics
        RETURN CachePolicyFactory_jcls():f_instance



