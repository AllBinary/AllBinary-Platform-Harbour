// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLESImage INHERIT Image
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_textureFactory
   VAR f_openGLBitmap
   VAR f_imageProcessor
   VAR f_openGLESImageTranslate
   VAR f_openGLESImageProperties
   METHOD initFields_OpenGLESImage()
   METHOD jifaces()
   METHOD jinit_OpenGLESImage_3(l_image, l_bitmapFactory, l_textureFactory)
   METHOD getHeight_0()
   METHOD getWidth_0()
   METHOD set_1(l_gl)
   METHOD initTexture_1(l_gl)
   METHOD drawRegion_9(l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z)
   METHOD draw_4(l_gl, l_x, l_y, l_z)
   METHOD getType_0()
   METHOD toString_0()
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
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_imageProcessor := OpenGLESImageProcessor_jcls():getInstance_0()
    ::f_openGLESImageTranslate := OpenGLESImageTranslate_jcls():getInstance_0()
    ::f_openGLESImageProperties := OpenGLESImageProperties():jinit_OpenGLESImageProperties_0()
   RETURN Self

METHOD jifaces() CLASS OpenGLESImage
   RETURN " OpenGLSurfaceChangedInterface " + ::Image:jifaces()

    
METHOD jinit_OpenGLESImage_3(l_image, l_bitmapFactory, l_textureFactory) CLASS OpenGLESImage
        ::Image:jinit_Image_2( l_image:getName_0(), PostLoadImageProcessor_jcls():f_NULL_POST_LOAD_IMAGE_PROCESSOR )
        ::initFields_OpenGLESImage()
        Self:f_openGLBitmap := l_bitmapFactory:createBitmap_1( l_image )
        Self:f_textureFactory := l_textureFactory
        OpenGLImageCacheFactory_jcls():getInstance_0():init_1( Self )
        Self:f_platformImage := OpenGLESPostLoadPlatformImage_jcls():getInstance_0()
   RETURN Self

    
METHOD getHeight_0() CLASS OpenGLESImage
        RETURN JR_D2I( (( Self:f_openGLBitmap:getHeight_0() * Self:f_openGLESImageProperties:f_scaleY2 )) )

    
METHOD getWidth_0() CLASS OpenGLESImage
        RETURN JR_D2I( (( Self:f_openGLBitmap:getWidth_0() * Self:f_openGLESImageProperties:f_scaleX2 )) )

    
METHOD set_1(l_gl) CLASS OpenGLESImage
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD initTexture_1(l_gl) CLASS OpenGLESImage
   LOCAL l_textures
        IF ( ! OpenGLESImage_jcls():f_texture2dList:contains_1( Self ) )
            OpenGLESImage_jcls():f_texture2dList:add_1( Self )
            l_textures := JR_NewArray( 1, 0 )
            l_gl:glEnable_1( GL10_jcls():f_GL_TEXTURE_2D )
            IF ( Self:f_openGLESImageProperties:f_textureID != JR_I32( - ( 1 ) ) )
                l_textures[ 1 ] := Self:f_openGLESImageProperties:f_textureID
                l_gl:glDeleteTextures_3( 1, l_textures, 0 )
            ENDIF
            l_gl:glGenTextures_3( 1, l_textures, 0 )
            Self:f_openGLESImageProperties:f_textureID := l_textures[ 1 ]
            l_gl:glBindTexture_2( GL10_jcls():f_GL_TEXTURE_2D, Self:f_openGLESImageProperties:f_textureID )
            l_gl:glTexParameterf_3( GL10_jcls():f_GL_TEXTURE_2D, GL10_jcls():f_GL_TEXTURE_MIN_FILTER, GL10_jcls():f_GL_NEAREST )
            l_gl:glTexParameterf_3( GL10_jcls():f_GL_TEXTURE_2D, GL10_jcls():f_GL_TEXTURE_WRAP_S, GL10_jcls():f_GL_CLAMP_TO_EDGE )
            l_gl:glTexParameterf_3( GL10_jcls():f_GL_TEXTURE_2D, GL10_jcls():f_GL_TEXTURE_WRAP_T, GL10_jcls():f_GL_CLAMP_TO_EDGE )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD drawRegion_9(l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z) CLASS OpenGLESImage
    RETURN NIL

    
METHOD draw_4(l_gl, l_x, l_y, l_z) CLASS OpenGLESImage
    RETURN NIL

    
METHOD getType_0() CLASS OpenGLESImage
        RETURN OpenGLESImage_jcls():f_TYPE

    
METHOD toString_0() CLASS OpenGLESImage
   LOCAL l_graphicsStrings
        l_graphicsStrings := GraphicsStrings_jcls():getInstance_0()
        RETURN StringMaker():jinit_StringMaker_0():append_1( ::getName_0() ):append_1( ::Image:toString_0() ):append_1( l_graphicsStrings:f_OPACITY ):appendfloat_1( Self:f_openGLESImageProperties:f_alphaf ):toString_0()



