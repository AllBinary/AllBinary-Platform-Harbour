// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS OpenGLBitmapFactory INHERIT PlatformBitmapBaseFactory
   VAR f_ARGB_8888
   METHOD initFields_OpenGLBitmapFactory()
   METHOD jinit_OpenGLBitmapFactory_0()
   METHOD createBitmap_3(l_width, l_height, l_config)
   METHOD decodeStream_1(l_inputStream)
   METHOD createBitmap_1(l_image)
ENDCLASS

CREATE CLASS OpenGLBitmapFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLBitmapFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLBitmapFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLBitmapFactory_jstatics
    ::f_instance := OpenGLBitmapFactory():jinit_OpenGLBitmapFactory_0()
   RETURN Self

METHOD initFields_OpenGLBitmapFactory() CLASS OpenGLBitmapFactory
   OpenGLBitmapFactory_jcls()
    ::f_ARGB_8888 := OpenGLBitmapConfig():jinit_OpenGLBitmapConfig_1( Bitmap_jcls():f_Config:f_ARGB_8888 )
   RETURN Self

METHOD jinit_OpenGLBitmapFactory_0() CLASS OpenGLBitmapFactory
   ::PlatformBitmapBaseFactory:jinit_PlatformBitmapBaseFactory_0()
   ::initFields_OpenGLBitmapFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLBitmapFactory_jstatics
        RETURN OpenGLBitmapFactory_jcls():f_instance

    
METHOD createBitmap_3(l_width, l_height, l_config) CLASS OpenGLBitmapFactory
        RETURN OpenGLBitmap():jinit_OpenGLBitmap_1( Bitmap_jcls():createBitmap_3( l_width, l_height, l_config:f_bitmapConfig ) )

    
METHOD decodeStream_1(l_inputStream) CLASS OpenGLBitmapFactory
        RETURN OpenGLBitmap():jinit_OpenGLBitmap_1( BitmapFactory_jcls():decodeStream_1( l_inputStream ) )

    
METHOD createBitmap_1(l_image) CLASS OpenGLBitmapFactory
        RETURN OpenGLBitmap():jinit_OpenGLBitmap_1( (l_image):getBitmap_0() )



