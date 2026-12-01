// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS BasicArrayListCacheable INHERIT BasicArrayListD
   METHOD initFields_BasicArrayListCacheable()
   METHOD jifaces()
   METHOD jinit_BasicArrayListCacheable_0()
   METHOD getKey_0()
ENDCLASS

CREATE CLASS BasicArrayListCacheable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicArrayListCacheable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicArrayListCacheable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicArrayListCacheable_jstatics
   RETURN Self

METHOD initFields_BasicArrayListCacheable() CLASS BasicArrayListCacheable
   BasicArrayListCacheable_jcls()
   RETURN Self

METHOD jifaces() CLASS BasicArrayListCacheable
   RETURN " CacheableInterface " + ::BasicArrayListD:jifaces()

METHOD jinit_BasicArrayListCacheable_0() CLASS BasicArrayListCacheable
   ::BasicArrayListD:jinit_BasicArrayListD_0()
   ::initFields_BasicArrayListCacheable()
   RETURN Self

    
METHOD getKey_0() CLASS BasicArrayListCacheable
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING



