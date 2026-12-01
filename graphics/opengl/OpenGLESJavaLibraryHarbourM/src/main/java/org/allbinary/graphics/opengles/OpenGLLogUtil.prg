// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLLogUtil INHERIT JObject
   VAR f_MAX_TEXTURE
   VAR f_LOG_ERROR
   VAR f_IMAGE
   METHOD initFields_OpenGLLogUtil()
   METHOD jinit_OpenGLLogUtil_0()
   METHOD logError_1(l_gl)
   METHOD logError_2(l_gl, l_image)
ENDCLASS

CREATE CLASS OpenGLLogUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLLogUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLLogUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLLogUtil_jstatics
    ::f_instance := OpenGLLogUtil():jinit_OpenGLLogUtil_0()
   RETURN Self

METHOD initFields_OpenGLLogUtil() CLASS OpenGLLogUtil
   OpenGLLogUtil_jcls()
    ::f_MAX_TEXTURE := e" Max Texture Size: "
    ::f_LOG_ERROR := e"logError"
    ::f_IMAGE := e" Image: "
   RETURN Self

METHOD jinit_OpenGLLogUtil_0() CLASS OpenGLLogUtil
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLLogUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLLogUtil_jstatics
        RETURN OpenGLLogUtil_jcls():f_instance

    
METHOD logError_1(l_gl) CLASS OpenGLLogUtil
   LOCAL l_error, l_stringBuffer, l_maxTextureSize
        l_error := l_gl:glGetError_0()
        IF ( l_error != GL10_jcls():f_GL_NO_ERROR )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( OpenGLStrings_jcls():getInstance_0():f_GL_ERROR_LABEL )
            l_stringBuffer:appendint_1( l_error )
            IF ( l_error == 1281 )
                l_stringBuffer:append_1( Self:f_MAX_TEXTURE )
                l_maxTextureSize := JR_NewArray( 1, 0 )
                l_gl:glGetIntegerv_3( GL10_jcls():f_GL_MAX_TEXTURE_SIZE, l_maxTextureSize, 0 )
                l_stringBuffer:appendint_1( l_maxTextureSize[ 1 ] )
            ENDIF
            IF ( l_error == 1280 )
                PreLogUtil_jcls():put_3( l_stringBuffer:toString_0(), Self, OpenGLStrings_jcls():getInstance_0():f_SET )
            ELSE
                ForcedLogUtil_jcls():log_2( l_stringBuffer:toString_0(), Self )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD logError_2(l_gl, l_image) CLASS OpenGLLogUtil
   LOCAL l_error, l_stringBuffer, l_maxTextureSize
        l_error := l_gl:glGetError_0()
        IF ( l_error != GL10_jcls():f_GL_NO_ERROR )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( OpenGLStrings_jcls():getInstance_0():f_GL_ERROR_LABEL )
            l_stringBuffer:appendint_1( l_error )
            IF ( l_error == 1281 )
                l_stringBuffer:append_1( Self:f_MAX_TEXTURE )
                l_maxTextureSize := JR_NewArray( 1, 0 )
                l_gl:glGetIntegerv_3( GL10_jcls():f_GL_MAX_TEXTURE_SIZE, l_maxTextureSize, 0 )
                l_stringBuffer:appendint_1( l_maxTextureSize[ 1 ] )
            ENDIF
            l_stringBuffer:append_1( Self:f_IMAGE )
            l_stringBuffer:append_1( l_image:toString_0() )
            PreLogUtil_jcls():put_3( l_stringBuffer:toString_0(), Self, Self:f_LOG_ERROR )
        ENDIF
    RETURN NIL



