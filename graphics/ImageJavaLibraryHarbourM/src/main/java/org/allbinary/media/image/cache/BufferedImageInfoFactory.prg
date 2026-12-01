// Generated Code Do Not Modify
// package org.allbinary.media.image.cache
#include "hbclass.ch"

CREATE CLASS BufferedImageInfoFactory INHERIT JObject
   METHOD initFields_BufferedImageInfoFactory()
   METHOD jinit_BufferedImageInfoFactory_0()
ENDCLASS

CREATE CLASS BufferedImageInfoFactory_jstatics
   VAR f_hashMap
   METHOD jclinit()
   METHOD getInstance_3(l_width, l_height, l_type)
ENDCLASS

FUNCTION BufferedImageInfoFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BufferedImageInfoFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BufferedImageInfoFactory_jstatics
    ::f_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
   RETURN Self

METHOD initFields_BufferedImageInfoFactory() CLASS BufferedImageInfoFactory
   BufferedImageInfoFactory_jcls()
   RETURN Self

    
METHOD jinit_BufferedImageInfoFactory_0() CLASS BufferedImageInfoFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BufferedImageInfoFactory()
   RETURN Self

    
METHOD getInstance_3(l_width, l_height, l_type) CLASS BufferedImageInfoFactory_jstatics
   LOCAL l_stringbuffer, l_key, l_bufferedImageInfo
        l_stringbuffer := StringMaker():jinit_StringMaker_0()
        l_stringbuffer:appendint_1( l_width )
        l_stringbuffer:appendint_1( l_height )
        l_stringbuffer:appendint_1( l_type )
        l_key := l_stringbuffer:toString_0()
        l_bufferedImageInfo := BufferedImageInfoFactory_jcls():f_hashMap:get_1( l_key )
        IF ( l_bufferedImageInfo == NIL )
            l_bufferedImageInfo := BufferedImageInfo():jinit_BufferedImageInfo_3( l_width, l_height, l_type )
            BufferedImageInfoFactory_jcls():f_hashMap:put_2( l_key, l_bufferedImageInfo )
        ENDIF
        RETURN l_bufferedImageInfo



