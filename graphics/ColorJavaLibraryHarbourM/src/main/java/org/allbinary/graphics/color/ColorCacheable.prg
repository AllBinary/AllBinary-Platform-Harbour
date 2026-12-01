// Generated Code Do Not Modify
// package org.allbinary.graphics.color
#include "hbclass.ch"

CREATE CLASS ColorCacheable INHERIT JObject
   VAR f_key
   VAR f_color
   METHOD initFields_ColorCacheable()
   METHOD jifaces()
   METHOD jinit_ColorCacheable_1(l_key)
   METHOD getKey_0()
   METHOD getColor_0()
   METHOD setColor_1(l_color)
ENDCLASS

CREATE CLASS ColorCacheable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ColorCacheable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorCacheable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorCacheable_jstatics
   RETURN Self

METHOD initFields_ColorCacheable() CLASS ColorCacheable
   ColorCacheable_jcls()
   RETURN Self

METHOD jifaces() CLASS ColorCacheable
   RETURN " CacheableInterface " + ::JObject:jifaces()

    
METHOD jinit_ColorCacheable_1(l_key) CLASS ColorCacheable
   ::JObject:jinit_JObject_0()
   ::initFields_ColorCacheable()
        Self:f_key := l_key
        Self:f_color := Color():jinit_Color_1( (l_key):intValue_0() )
   RETURN Self

    
METHOD getKey_0() CLASS ColorCacheable
        RETURN Self:f_key

    
METHOD getColor_0() CLASS ColorCacheable
        RETURN Self:f_color

    
METHOD setColor_1(l_color) CLASS ColorCacheable
        Self:f_color := l_color
    RETURN NIL



