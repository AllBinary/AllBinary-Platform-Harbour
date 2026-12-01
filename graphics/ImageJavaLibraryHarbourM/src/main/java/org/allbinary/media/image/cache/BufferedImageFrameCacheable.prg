// Generated Code Do Not Modify
// package org.allbinary.media.image.cache
#include "hbclass.ch"

CREATE CLASS BufferedImageFrameCacheable INHERIT JObject
   VAR f_frame
   VAR f_bufferedImage
   MESSAGE initFields_BufferedImageFrameCacheable METHOD jm1()
   METHOD jifaces()
   METHOD jinit_BufferedImageFrameCacheable_2(l_bufferedImage, l_frame)
   METHOD getKey_0()
   METHOD getBufferedImage_0()
   METHOD setBufferedImage_1(l_bufferedImage)
   METHOD getFrame_0()
   METHOD setFrame_1(l_frame)
   METHOD toString_0()
ENDCLASS

CREATE CLASS BufferedImageFrameCacheable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BufferedImageFrameCacheable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BufferedImageFrameCacheable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BufferedImageFrameCacheable_jstatics
   RETURN Self

METHOD jm1() CLASS BufferedImageFrameCacheable
   BufferedImageFrameCacheable_jcls()
   RETURN Self

METHOD jifaces() CLASS BufferedImageFrameCacheable
   RETURN " CacheableInterface " + ::JObject:jifaces()

    
METHOD jinit_BufferedImageFrameCacheable_2(l_bufferedImage, l_frame) CLASS BufferedImageFrameCacheable
   ::JObject:jinit_JObject_0()
   ::initFields_BufferedImageFrameCacheable()
        Self:f_frame := l_frame
        ::setBufferedImage_1( l_bufferedImage )
   RETURN Self

    
METHOD getKey_0() CLASS BufferedImageFrameCacheable
        RETURN Self:f_frame

    
METHOD getBufferedImage_0() CLASS BufferedImageFrameCacheable
        RETURN Self:f_bufferedImage

    
METHOD setBufferedImage_1(l_bufferedImage) CLASS BufferedImageFrameCacheable
        Self:f_bufferedImage := l_bufferedImage
    RETURN NIL

    
METHOD getFrame_0() CLASS BufferedImageFrameCacheable
        RETURN Self:f_frame

    
METHOD setFrame_1(l_frame) CLASS BufferedImageFrameCacheable
        Self:f_frame := l_frame
    RETURN NIL

    
METHOD toString_0() CLASS BufferedImageFrameCacheable
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( JR_GetClass( Self ):getName_0() )
        l_stringBuffer:append_1( e" Frame: " )
        l_stringBuffer:appendlong_1( ::getFrame_0() )
        RETURN l_stringBuffer:toString_0()



