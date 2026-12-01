// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS CachePolicy INHERIT JObject
   VAR f_name
   VAR f_maxTime INIT 0
   VAR f_maxSize INIT 0
   METHOD initFields_CachePolicy()
   METHOD jinit_CachePolicy_3(l_name, l_maxTime, l_maxSize)
   METHOD getMaxTime_0()
   METHOD setMaxTime_1(l_maxTime)
   METHOD getMaxSize_0()
   METHOD setMaxSize_1(l_maxSize)
   METHOD getName_0()
ENDCLASS

CREATE CLASS CachePolicy_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CachePolicy_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CachePolicy_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CachePolicy_jstatics
   RETURN Self

METHOD initFields_CachePolicy() CLASS CachePolicy
   CachePolicy_jcls()
   RETURN Self

    
METHOD jinit_CachePolicy_3(l_name, l_maxTime, l_maxSize) CLASS CachePolicy
   ::JObject:jinit_JObject_0()
   ::initFields_CachePolicy()
        Self:f_name := l_name
        ::setMaxTime_1( l_maxTime )
        ::setMaxSize_1( l_maxSize )
   RETURN Self

    
METHOD getMaxTime_0() CLASS CachePolicy
        RETURN Self:f_maxTime

    
METHOD setMaxTime_1(l_maxTime) CLASS CachePolicy
        Self:f_maxTime := l_maxTime
    RETURN NIL

    
METHOD getMaxSize_0() CLASS CachePolicy
        RETURN Self:f_maxSize

    
METHOD setMaxSize_1(l_maxSize) CLASS CachePolicy
        Self:f_maxSize := l_maxSize
    RETURN NIL

    
METHOD getName_0() CLASS CachePolicy
        RETURN Self:f_name



