// Generated Code Do Not Modify
// package org.allbinary.media.image.io
#include "hbclass.ch"

CREATE CLASS IIOImageCacheable INHERIT JObject
   VAR f_key
   VAR f_iioImage
   METHOD initFields_IIOImageCacheable()
   METHOD jifaces()
   METHOD jinit_IIOImageCacheable_1(l_key)
   METHOD getKey_0()
   METHOD setBufferedImage_1(l_bufferedImage)
   METHOD getIioImage_0()
   METHOD setIioImage_1(l_iioImage)
   METHOD toString_0()
ENDCLASS

CREATE CLASS IIOImageCacheable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION IIOImageCacheable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IIOImageCacheable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IIOImageCacheable_jstatics
   RETURN Self

METHOD initFields_IIOImageCacheable() CLASS IIOImageCacheable
   IIOImageCacheable_jcls()
   RETURN Self

METHOD jifaces() CLASS IIOImageCacheable
   RETURN " CacheableInterface " + ::JObject:jifaces()

    
METHOD jinit_IIOImageCacheable_1(l_key) CLASS IIOImageCacheable
   ::JObject:jinit_JObject_0()
   ::initFields_IIOImageCacheable()
        Self:f_key := l_key
   RETURN Self

    
METHOD getKey_0() CLASS IIOImageCacheable
        RETURN Self:f_key

    
METHOD setBufferedImage_1(l_bufferedImage) CLASS IIOImageCacheable
        ::setIioImage_1( IIOImage():jinit_IIOImage_3( l_bufferedImage, NIL, NIL ) )
    RETURN NIL

    
METHOD getIioImage_0() CLASS IIOImageCacheable
        RETURN Self:f_iioImage

    
METHOD setIioImage_1(l_iioImage) CLASS IIOImageCacheable
        Self:f_iioImage := l_iioImage
    RETURN NIL

    
METHOD toString_0() CLASS IIOImageCacheable
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( JR_GetClass( Self ):getName_0() )
        l_stringBuffer:append_1( e" Reusable IIOImage" )
        RETURN l_stringBuffer:toString_0()



