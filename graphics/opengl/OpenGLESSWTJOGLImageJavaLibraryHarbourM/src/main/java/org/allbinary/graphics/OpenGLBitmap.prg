// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS OpenGLBitmap INHERIT PlatformBitmapBase
   VAR f_image
   METHOD initFields_OpenGLBitmap()
   METHOD jinit_OpenGLBitmap_1(l_bitmap)
   METHOD getImage_0()
   METHOD getDepth_0()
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
        Self:f_image := l_bitmap
   RETURN Self

    
METHOD getImage_0() CLASS OpenGLBitmap
        RETURN Self:f_image

    
METHOD getDepth_0() CLASS OpenGLBitmap
   LOCAL l_mutableImage, l_immutableImage
        IF Self:f_image:isMutable_0()
            l_mutableImage := Self:f_image
            RETURN l_mutableImage:getDepth_0()
        ELSE
            l_immutableImage := Self:f_image
            RETURN l_immutableImage:getDepth_0()
        ENDIF
    RETURN NIL

    
METHOD getPixels_7(l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height) CLASS OpenGLBitmap
   LOCAL l_mutableImage, l_immutableImage
        IF Self:f_image:isMutable_0()
            l_mutableImage := Self:f_image
            l_mutableImage:getRGB_7( l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height )
        ELSE
            l_immutableImage := Self:f_image
            l_immutableImage:getRGB_7( l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height )
        ENDIF
    RETURN NIL

    
METHOD setPixels_7(l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height) CLASS OpenGLBitmap
        Self:f_image:setRGB2_7( l_pixels, l_offset, l_height, l_x, l_y, l_width, l_height )
    RETURN NIL

    
METHOD getWidth_0() CLASS OpenGLBitmap
        RETURN Self:f_image:getWidth_0()

    
METHOD getHeight_0() CLASS OpenGLBitmap
        RETURN Self:f_image:getHeight_0()

    
METHOD recycle_0() CLASS OpenGLBitmap
        DisposalUtil_jcls():getInstance_0():disposeImage_1( Self:f_image )
    RETURN NIL



