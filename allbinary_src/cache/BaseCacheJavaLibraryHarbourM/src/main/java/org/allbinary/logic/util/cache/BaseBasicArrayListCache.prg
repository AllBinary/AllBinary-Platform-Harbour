// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS BaseBasicArrayListCache INHERIT JObject
   VAR f_list
   METHOD initFields_BaseBasicArrayListCache()
   METHOD jinit_BaseBasicArrayListCache_0()
   METHOD log_0()
ENDCLASS

CREATE CLASS BaseBasicArrayListCache_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BaseBasicArrayListCache_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseBasicArrayListCache_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseBasicArrayListCache_jstatics
   RETURN Self

METHOD initFields_BaseBasicArrayListCache() CLASS BaseBasicArrayListCache
   BaseBasicArrayListCache_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jinit_BaseBasicArrayListCache_0() CLASS BaseBasicArrayListCache
   ::JObject:jinit_JObject_0()
   ::initFields_BaseBasicArrayListCache()
   RETURN Self

    
METHOD log_0() CLASS BaseBasicArrayListCache
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"S: " )
        l_stringBuffer:appendint_1( Self:f_list:size_0() )
        RETURN l_stringBuffer:toString_0()



