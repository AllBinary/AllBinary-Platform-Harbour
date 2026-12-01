// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLImageCache INHERIT ImageCache
   VAR f_imageCache
   VAR f_preResourceImageUtil
   VAR f_gl
   VAR f_lock
   VAR f_list
   VAR f_renderer
   METHOD initFields_OpenGLImageCache()
   METHOD jinit_OpenGLImageCache_0()
   METHOD addListener_1(l_renderer)
   METHOD update_1(l_gl)
   METHOD createImage_3(l_caller, l_width, l_height)
   METHOD createImageFromInputStream_2(l_key, l_inputStream)
   METHOD getGlP_0()
   METHOD init_1(l_image)
ENDCLASS

CREATE CLASS OpenGLImageCache_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLImageCache_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLImageCache_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLImageCache_jstatics
   RETURN Self

METHOD initFields_OpenGLImageCache() CLASS OpenGLImageCache
   OpenGLImageCache_jcls()
    ::f_imageCache := ImageCacheFactory_jcls():getInstance_0()
    ::f_preResourceImageUtil := PreResourceImageUtil_jcls():getInstance_0()
    ::f_gl := NullGL10_jcls():f_NULL_GL10
    ::f_lock := SynchObject():jinit_SynchObject_0()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_renderer := AllBinaryRendererBase3():jinit_AllBinaryRendererBase3_0()
   RETURN Self

    
METHOD jinit_OpenGLImageCache_0() CLASS OpenGLImageCache
   ::ImageCache:jinit_ImageCache_0()
   ::initFields_OpenGLImageCache()
   RETURN Self

    
METHOD addListener_1(l_renderer) CLASS OpenGLImageCache
        Self:f_renderer := l_renderer
    RETURN NIL

    
METHOD update_1(l_gl) CLASS OpenGLImageCache
   LOCAL l_index, jvforN77477, l_openGLESImage
        Self:f_gl := l_gl
        // synchronized
            l_index := JR_I32( Self:f_list:size_0() - 1 )
            jvforN77477 := .T.
            DO WHILE IIF( jvforN77477, ( jvforN77477 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
                l_openGLESImage := (Self:f_list:f_objectArray[ l_index + 1 ])
                IF ( ! JR_Eq( l_openGLESImage, OpenGLESImage_jcls():f_NULL_OPENGL_IMAGE ) )
                    l_openGLESImage:set_1( l_gl )
                ENDIF
            ENDDO
    RETURN NIL

    
METHOD createImage_3(l_caller, l_width, l_height) CLASS OpenGLImageCache
   LOCAL l_textureSize, l_image2, l_image
        l_textureSize := l_width
        IF ( l_height > l_width )
            l_textureSize := l_height
        ENDIF
        DO WHILE ( (JR_IRem( l_textureSize, 4 )) != 0 )
            l_textureSize++
        ENDDO
        l_width := l_textureSize
        l_height := l_textureSize
        l_image2 := Self:f_imageCache:get_3( l_caller, l_width, l_height )
        l_image := Self:f_preResourceImageUtil:encapsulate_1( l_image2 )
        // synchronized
            IF ( ! JR_Eq( l_image, NullImage_jcls():f_NULL_IMAGE ) )
                Self:f_list:add_1( l_image )
            ENDIF
        RETURN l_image

    
METHOD createImageFromInputStream_2(l_key, l_inputStream) CLASS OpenGLImageCache
   LOCAL l_cachedImage, l_image
        l_cachedImage := Self:f_imageCache:getWithKey_1( l_key )
        l_image := Self:f_preResourceImageUtil:encapsulate_1( l_cachedImage )
        // synchronized
            IF ( ! JR_Eq( l_image, NullImage_jcls():f_NULL_IMAGE ) )
                Self:f_list:add_1( l_image )
            ENDIF
        RETURN l_image

    
METHOD getGlP_0() CLASS OpenGLImageCache
        RETURN Self:f_gl

    
METHOD init_1(l_image) CLASS OpenGLImageCache
   LOCAL jvcN78750, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            // synchronized
                IF Self:f_list:contains_1( l_image )
                    Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )
                ENDIF
                Self:f_list:add_1( l_image )
            Self:f_renderer:add_1( l_image )
        RECOVER USING jvcN78750
            IF ValType( jvcN78750 ) != "C"
                jvcN78750 := JR_Caught( jvcN78750 )
                IF JR_InstanceOf( jvcN78750, "Exception" )
                l_e := jvcN78750
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_INIT, l_e )
                ELSE
                    Break( jvcN78750 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



