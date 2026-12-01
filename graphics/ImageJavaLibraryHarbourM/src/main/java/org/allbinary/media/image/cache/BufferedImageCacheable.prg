// Generated Code Do Not Modify
// package org.allbinary.media.image.cache
#include "hbclass.ch"

CREATE CLASS BufferedImageCacheable INHERIT JObject
   VAR f_key
   VAR f_bufferedImage
   METHOD initFields_BufferedImageCacheable()
   METHOD jifaces()
   METHOD jinit_BufferedImageCacheable_1(l_key)
   METHOD getKey_0()
   METHOD getBufferedImage_0()
   METHOD setBufferedImage_1(l_bufferedImage)
   METHOD toString_0()
ENDCLASS

CREATE CLASS BufferedImageCacheable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BufferedImageCacheable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BufferedImageCacheable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BufferedImageCacheable_jstatics
   RETURN Self

METHOD initFields_BufferedImageCacheable() CLASS BufferedImageCacheable
   BufferedImageCacheable_jcls()
   RETURN Self

METHOD jifaces() CLASS BufferedImageCacheable
   RETURN " CacheableInterface " + ::JObject:jifaces()

    
METHOD jinit_BufferedImageCacheable_1(l_key) CLASS BufferedImageCacheable
   ::JObject:jinit_JObject_0()
   ::initFields_BufferedImageCacheable()
        Self:f_key := l_key
        ::setBufferedImage_1( BufferedImage():jinit_BufferedImage_3( l_key:getWidth_0(), l_key:getHeight_0(), l_key:getType_0() ) )
   RETURN Self

    
METHOD getKey_0() CLASS BufferedImageCacheable
        RETURN Self:f_key

    
METHOD getBufferedImage_0() CLASS BufferedImageCacheable
        RETURN Self:f_bufferedImage

    
METHOD setBufferedImage_1(l_bufferedImage) CLASS BufferedImageCacheable
        Self:f_bufferedImage := l_bufferedImage
    RETURN NIL

    
METHOD toString_0() CLASS BufferedImageCacheable
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( JR_GetClass( Self ):getName_0() )
        l_stringBuffer:append_1( e" " )
        l_stringBuffer:append_1( ::getKey_0():toString_0() )
        RETURN l_stringBuffer:toString_0()



