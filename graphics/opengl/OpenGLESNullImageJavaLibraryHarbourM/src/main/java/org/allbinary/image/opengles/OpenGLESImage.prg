// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLESImage INHERIT Image
   VAR f_commonStrings
   VAR f_textureFactory
   VAR f_openGLBitmap
   VAR f_openGLESImageProperties
   VAR f_imageProcessor
   VAR f_openGLESImageTranslate
   METHOD initFields_OpenGLESImage()
   METHOD jifaces()
   METHOD jinit_OpenGLESImage_3(l_image, l_bitmapFactory, l_textureFactory)
   METHOD set_1(l_gl)
   METHOD initTexture_1(l_gl)
   METHOD drawRegion_9(l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z)
   METHOD draw_4(l_gl, l_x, l_y, l_z)
   METHOD getType_0()
ENDCLASS

CREATE CLASS OpenGLESImage_jstatics
   VAR f_NULL_OPENGL_IMAGE
   VAR f_texture2dList
   VAR f_TYPE INIT 4
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLESImage_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLESImage_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLESImage_jstatics
    ::f_NULL_OPENGL_IMAGE := OpenGLESImage():jinit_OpenGLESImage_3( NullImage_jcls():f_NULL_IMAGE, PlatformBitmapBaseFactory_jcls():f_NULL_PLATFORM_BITMAP_BASE_FACTORY, PlatformTextureBaseFactory_jcls():f_NULL_PLATFORM_TEXTURE_BASE_FACTORY )
    ::f_texture2dList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD initFields_OpenGLESImage() CLASS OpenGLESImage
   OpenGLESImage_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_openGLESImageProperties := OpenGLESImageProperties():jinit_OpenGLESImageProperties_0()
    ::f_imageProcessor := OpenGLESImageProcessor_jcls():getInstance_0()
    ::f_openGLESImageTranslate := OpenGLESImageTranslate_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS OpenGLESImage
   RETURN " OpenGLSurfaceChangedInterface " + ::Image:jifaces()

    
METHOD jinit_OpenGLESImage_3(l_image, l_bitmapFactory, l_textureFactory) CLASS OpenGLESImage
   ::Image:jinit_Image_0()
   ::initFields_OpenGLESImage()
        Self:f_openGLBitmap := l_bitmapFactory:createBitmap_1( l_image )
        Self:f_textureFactory := l_textureFactory
   RETURN Self

    
METHOD set_1(l_gl) CLASS OpenGLESImage
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD initTexture_1(l_gl) CLASS OpenGLESImage
        RETURN .F.

    
METHOD drawRegion_9(l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z) CLASS OpenGLESImage
    RETURN NIL

    
METHOD draw_4(l_gl, l_x, l_y, l_z) CLASS OpenGLESImage
    RETURN NIL

    
METHOD getType_0() CLASS OpenGLESImage
        RETURN OpenGLESImage_jcls():f_TYPE



