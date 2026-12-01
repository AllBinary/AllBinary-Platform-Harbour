// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison.color
#include "hbclass.ch"

CREATE CLASS ColorDelta INHERIT JObject
   VAR f_rgb1 INIT 0
   VAR f_rgb2 INIT 0
   VAR f_key
   METHOD initFields_ColorDelta()
   METHOD jifaces()
   METHOD jinit_ColorDelta_2(l_rgb1, l_rgb2)
   METHOD getKey_0()
   METHOD getRgb1_0()
   METHOD setRgb1_1(l_rgb1)
   METHOD getRgb2_0()
   METHOD setRgb2_1(l_rgb2)
   METHOD toString_0()
ENDCLASS

CREATE CLASS ColorDelta_jstatics
   METHOD jclinit()
   METHOD getKey_2(l_rgb1, l_rgb2)
ENDCLASS

FUNCTION ColorDelta_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorDelta_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorDelta_jstatics
   RETURN Self

METHOD initFields_ColorDelta() CLASS ColorDelta
   ColorDelta_jcls()
   RETURN Self

METHOD jifaces() CLASS ColorDelta
   RETURN " CacheableInterface " + ::JObject:jifaces()

    
METHOD jinit_ColorDelta_2(l_rgb1, l_rgb2) CLASS ColorDelta
   ::JObject:jinit_JObject_0()
   ::initFields_ColorDelta()
        ::setRgb1_1( l_rgb1 )
        ::setRgb2_1( l_rgb2 )
        Self:f_key := ColorDelta_jcls():getKey_2( l_rgb1, l_rgb2 )
   RETURN Self

    
METHOD getKey_0() CLASS ColorDelta
        RETURN Self:f_key

    
METHOD getKey_2(l_rgb1, l_rgb2) CLASS ColorDelta_jstatics
        RETURN StringMaker():jinit_StringMaker_0():append_1( Integer_jcls():toString_1( l_rgb1 ) ):append_1( CommonSeps_jcls():getInstance_0():f_UNDERSCORE ):append_1( Integer_jcls():toString_1( l_rgb2 ) ):toString_0()

    
METHOD getRgb1_0() CLASS ColorDelta
        RETURN Self:f_rgb1

    
METHOD setRgb1_1(l_rgb1) CLASS ColorDelta
        Self:f_rgb1 := l_rgb1
    RETURN NIL

    
METHOD getRgb2_0() CLASS ColorDelta
        RETURN Self:f_rgb2

    
METHOD setRgb2_1(l_rgb2) CLASS ColorDelta
        Self:f_rgb2 := l_rgb2
    RETURN NIL

    
METHOD toString_0() CLASS ColorDelta
        RETURN StringMaker():jinit_StringMaker_0():append_1( e"ColorDelta: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( ::getKey_0() ) ):append_1( e" RGB1: " ):appendint_1( ::getRgb1_0() ):append_1( e" RGB2: " ):appendint_1( ::getRgb2_0() ):toString_0()



