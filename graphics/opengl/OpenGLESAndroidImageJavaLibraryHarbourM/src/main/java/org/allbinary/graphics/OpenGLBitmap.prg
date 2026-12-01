// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS OpenGLBitmap INHERIT PlatformBitmapBase
   VAR f_bitmap
   METHOD initFields_OpenGLBitmap()
   METHOD jinit_OpenGLBitmap_1(l_bitmap)
   METHOD getPixels_7(l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height)
   METHOD setPixels_7(l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height)
   METHOD getWidth_0()
   METHOD getHeight_0()
   METHOD recycle_0()
ENDCLASS

CREATE CLASS OpenGLBitmap_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLBitmap_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLBitmap_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLBitmap_jstatics
   RETURN Self

METHOD initFields_OpenGLBitmap() CLASS OpenGLBitmap
   OpenGLBitmap_jcls()
   RETURN Self

    
METHOD jinit_OpenGLBitmap_1(l_bitmap) CLASS OpenGLBitmap
   ::PlatformBitmapBase:jinit_PlatformBitmapBase_0()
   ::initFields_OpenGLBitmap()
        Self:f_bitmap := l_bitmap
   RETURN Self

    
METHOD getPixels_7(l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height) CLASS OpenGLBitmap
        Self:f_bitmap:getPixels_7( l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height )
    RETURN NIL

    
METHOD setPixels_7(l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height) CLASS OpenGLBitmap
        Self:f_bitmap:setPixels_7( l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height )
    RETURN NIL

    
METHOD getWidth_0() CLASS OpenGLBitmap
        RETURN Self:f_bitmap:getWidth_0()

    
METHOD getHeight_0() CLASS OpenGLBitmap
        RETURN Self:f_bitmap:getHeight_0()

    
METHOD recycle_0() CLASS OpenGLBitmap
        Self:f_bitmap:recycle_0()
    RETURN NIL



