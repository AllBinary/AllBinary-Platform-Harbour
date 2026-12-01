// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS ImageCacheable INHERIT JObject
   VAR f_name
   METHOD initFields_ImageCacheable()
   METHOD jinit_ImageCacheable_2(l_name, l_anyType)
   METHOD getKey_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS ImageCacheable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageCacheable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageCacheable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageCacheable_jstatics
   RETURN Self

METHOD initFields_ImageCacheable() CLASS ImageCacheable
   ImageCacheable_jcls()
    ::f_name := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

    
METHOD jinit_ImageCacheable_2(l_name, l_anyType) CLASS ImageCacheable
   ::JObject:jinit_JObject_0()
   ::initFields_ImageCacheable()
   RETURN Self

    
METHOD getKey_0() CLASS ImageCacheable
        RETURN Self:f_name

    
METHOD toString_0() CLASS ImageCacheable
        RETURN Self:f_name



