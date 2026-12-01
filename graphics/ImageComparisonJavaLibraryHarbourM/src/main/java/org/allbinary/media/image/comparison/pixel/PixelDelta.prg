// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison.pixel
#include "hbclass.ch"

CREATE CLASS PixelDelta INHERIT JObject
   VAR f_point
   VAR f_colorDelta
   VAR f_key
   METHOD initFields_PixelDelta()
   METHOD jifaces()
   METHOD jinit_PixelDelta_2(l_point, l_colorDelta)
   METHOD getKey_0()
   METHOD getPoint_0()
   METHOD setPoint_1(l_point)
   METHOD getColorDelta_0()
   METHOD setColorDelta_1(l_colorDelta)
   METHOD toString_0()
ENDCLASS

CREATE CLASS PixelDelta_jstatics
   METHOD jclinit()
   METHOD getKey_2(l_point, l_colorDelta)
ENDCLASS

FUNCTION PixelDelta_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PixelDelta_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PixelDelta_jstatics
   RETURN Self

METHOD initFields_PixelDelta() CLASS PixelDelta
   PixelDelta_jcls()
   RETURN Self

METHOD jifaces() CLASS PixelDelta
   RETURN " CacheableInterface " + ::JObject:jifaces()

    
METHOD jinit_PixelDelta_2(l_point, l_colorDelta) CLASS PixelDelta
   ::JObject:jinit_JObject_0()
   ::initFields_PixelDelta()
        ::setPoint_1( l_point )
        ::setColorDelta_1( l_colorDelta )
        Self:f_key := PixelDelta_jcls():getKey_2( ::getPoint_0(), ::getColorDelta_0() )
   RETURN Self

    
METHOD getKey_0() CLASS PixelDelta
        RETURN Self:f_key

    
METHOD getKey_2(l_point, l_colorDelta) CLASS PixelDelta_jstatics
        RETURN StringMaker():jinit_StringMaker_0():appendint_1( TsUtil_jcls():getInstance_0():hashCode_1( l_point ) ):append_1( CommonSeps_jcls():getInstance_0():f_UNDERSCORE ):append_1( l_colorDelta:getKey_0():toString_0() ):toString_0()

    
METHOD getPoint_0() CLASS PixelDelta
        RETURN Self:f_point

    
METHOD setPoint_1(l_point) CLASS PixelDelta
        Self:f_point := l_point
    RETURN NIL

    
METHOD getColorDelta_0() CLASS PixelDelta
        RETURN Self:f_colorDelta

    
METHOD setColorDelta_1(l_colorDelta) CLASS PixelDelta
        Self:f_colorDelta := l_colorDelta
    RETURN NIL

    
METHOD toString_0() CLASS PixelDelta
        RETURN StringMaker():jinit_StringMaker_0():append_1( e"PixelDelta: Point: " ):append_1( Self:f_point:toString_0() ):append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( Self:f_colorDelta:toString_0() ):toString_0()



