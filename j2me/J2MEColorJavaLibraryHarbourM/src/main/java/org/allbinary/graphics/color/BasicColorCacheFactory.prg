// Generated Code Do Not Modify
// package org.allbinary.graphics.color
#include "hbclass.ch"

CREATE CLASS BasicColorCacheFactory INHERIT JObject
   VAR f_hashtable
   METHOD initFields_BasicColorCacheFactory()
   METHOD jinit_BasicColorCacheFactory_0()
   METHOD add_1(l_basicDefaultColor)
   METHOD getAndOrCreate_1(l_integer)
ENDCLASS

CREATE CLASS BasicColorCacheFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicColorCacheFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicColorCacheFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicColorCacheFactory_jstatics
    ::f_instance := BasicColorCacheFactory():jinit_BasicColorCacheFactory_0()
   RETURN Self

METHOD initFields_BasicColorCacheFactory() CLASS BasicColorCacheFactory
   BasicColorCacheFactory_jcls()
    ::f_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicColorCacheFactory_jstatics
        RETURN BasicColorCacheFactory_jcls():f_instance

    
METHOD jinit_BasicColorCacheFactory_0() CLASS BasicColorCacheFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicColorCacheFactory()
   RETURN Self

    
METHOD add_1(l_basicDefaultColor) CLASS BasicColorCacheFactory
        Self:f_hashtable:put_2( l_basicDefaultColor:intValue_0(), l_basicDefaultColor )
    RETURN NIL

    
METHOD getAndOrCreate_1(l_integer) CLASS BasicColorCacheFactory
   LOCAL l_basicColor
        l_basicColor := Self:f_hashtable:get_1( l_integer )
        IF ( l_basicColor == NIL )
            l_basicColor := BasicColorFactory_jcls():getInstance_0():createInstance_1( l_integer:intValue_0() )
            Self:f_hashtable:put_2( l_integer, l_basicColor )
        ENDIF
        RETURN l_basicColor



