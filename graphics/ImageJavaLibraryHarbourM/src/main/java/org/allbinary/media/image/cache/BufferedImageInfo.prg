// Generated Code Do Not Modify
// package org.allbinary.media.image.cache
#include "hbclass.ch"

CREATE CLASS BufferedImageInfo INHERIT JObject
   VAR f_width INIT 0
   VAR f_height INIT 0
   VAR f_type INIT 0
   METHOD initFields_BufferedImageInfo()
   METHOD jinit_BufferedImageInfo_3(l_width, l_height, l_type)
   METHOD getWidth_0()
   METHOD setWidth_1(l_width)
   METHOD getHeight_0()
   METHOD setHeight_1(l_height)
   METHOD getType_0()
   METHOD setType_1(l_type)
   METHOD toString_0()
ENDCLASS

CREATE CLASS BufferedImageInfo_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BufferedImageInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BufferedImageInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BufferedImageInfo_jstatics
   RETURN Self

METHOD initFields_BufferedImageInfo() CLASS BufferedImageInfo
   BufferedImageInfo_jcls()
   RETURN Self

    
METHOD jinit_BufferedImageInfo_3(l_width, l_height, l_type) CLASS BufferedImageInfo
   ::JObject:jinit_JObject_0()
   ::initFields_BufferedImageInfo()
        Self:f_width := l_width
        Self:f_height := l_height
        Self:f_type := l_type
   RETURN Self

    
METHOD getWidth_0() CLASS BufferedImageInfo
        RETURN Self:f_width

    
METHOD setWidth_1(l_width) CLASS BufferedImageInfo
        Self:f_width := l_width
    RETURN NIL

    
METHOD getHeight_0() CLASS BufferedImageInfo
        RETURN Self:f_height

    
METHOD setHeight_1(l_height) CLASS BufferedImageInfo
        Self:f_height := l_height
    RETURN NIL

    
METHOD getType_0() CLASS BufferedImageInfo
        RETURN Self:f_type

    
METHOD setType_1(l_type) CLASS BufferedImageInfo
        Self:f_type := l_type
    RETURN NIL

    
METHOD toString_0() CLASS BufferedImageInfo
   LOCAL l_commonLabels, l_stringBuffer
        l_commonLabels := CommonLabels_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"BufferedImageInfo -" )
        l_stringBuffer:append_1( l_commonLabels:f_WIDTH_LABEL )
        l_stringBuffer:appendint_1( ::getWidth_0() )
        l_stringBuffer:append_1( l_commonLabels:f_HEIGHT_LABEL )
        l_stringBuffer:appendint_1( ::getHeight_0() )
        l_stringBuffer:append_1( e" Type: " )
        l_stringBuffer:appendint_1( ::getType_0() )
        RETURN l_stringBuffer:toString_0()



