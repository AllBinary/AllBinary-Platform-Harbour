// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLESGL11ExtImage INHERIT OpenGLESImage
   VAR f_logUtil
   VAR f_a INIT 0
   VAR f_rectangle
   METHOD initFields_OpenGLESGL11ExtImage()
   METHOD jinit_OpenGLESGL11ExtImage_3(l_image, l_bitmapFactory, l_textureFactory)
   METHOD onDisplayChangeEvent_1(l_displayChangeEvent)
   METHOD set_1(l_gl)
   METHOD draw_4(l_gl, l_x, l_y, l_z)
ENDCLASS

CREATE CLASS OpenGLESGL11ExtImage_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLESGL11ExtImage_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLESGL11ExtImage_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLESGL11ExtImage_jstatics
   RETURN Self

METHOD initFields_OpenGLESGL11ExtImage() CLASS OpenGLESGL11ExtImage
   OpenGLESGL11ExtImage_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_OpenGLESGL11ExtImage_3(l_image, l_bitmapFactory, l_textureFactory) CLASS OpenGLESGL11ExtImage
        ::OpenGLESImage:jinit_OpenGLESImage_3( l_image, l_bitmapFactory, l_textureFactory )
        ::initFields_OpenGLESGL11ExtImage()
        ::onDisplayChangeEvent_1( DisplayInfoSingleton_jcls():getInstance_0():f_displayChangeEvent )
        Self:f_rectangle := { 0, ::getHeight_0(), ::getWidth_0(), JR_I32( - ( ::getHeight_0() ) ) }
   RETURN Self

    
METHOD onDisplayChangeEvent_1(l_displayChangeEvent) CLASS OpenGLESGL11ExtImage
   LOCAL jvcN76033, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"onResize" )
            Self:f_a := JR_I32( DisplayInfoSingleton_jcls():getInstance_0():getLastHeight_0() - ::getHeight_0() )
        RECOVER USING jvcN76033
            IF ValType( jvcN76033 ) != "C"
                jvcN76033 := JR_Caught( jvcN76033 )
                IF JR_InstanceOf( jvcN76033, "Exception" )
                l_e := jvcN76033
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"onResize", l_e )
                ELSE
                    Break( jvcN76033 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD set_1(l_gl) CLASS OpenGLESGL11ExtImage
   LOCAL l_gl11
        ::onDisplayChangeEvent_1( DisplayInfoSingleton_jcls():getInstance_0():f_displayChangeEvent )
        l_gl11 := l_gl
        IF ::OpenGLESImage:initTexture_1( l_gl11 )
            Self:f_textureFactory:load_6( l_gl11, GL10_jcls():f_GL_TEXTURE_2D, 0, Self, 0, .T. )
            l_gl11:glTexParameteriv_4( GL10_jcls():f_GL_TEXTURE_2D, GL11Ext_jcls():f_GL_TEXTURE_CROP_RECT_OES, Self:f_rectangle, 0 )
            l_gl11:glDisable_1( GL10_jcls():f_GL_TEXTURE_2D )
            OpenGLLogUtil_jcls():getInstance_0():logError_2( l_gl11, Self )
        ENDIF
    RETURN NIL

    
METHOD draw_4(l_gl, l_x, l_y, l_z) CLASS OpenGLESGL11ExtImage
   LOCAL l_gl11Ext
        l_gl:glEnable_1( GL10_jcls():f_GL_TEXTURE_2D )
        l_gl:glBindTexture_2( GL10_jcls():f_GL_TEXTURE_2D, Self:f_openGLESImageProperties:f_textureID )
        l_gl11Ext := l_gl
        l_gl11Ext:glDrawTexfOES_5( JR_F32( l_x ), JR_F32( (JR_I32( Self:f_a - l_y )) ), JR_F32( l_z ), JR_F32( ::getWidth_0() ), JR_F32( ::getHeight_0() ) )
        l_gl:glDisable_1( GL10_jcls():f_GL_TEXTURE_2D )
    RETURN NIL



