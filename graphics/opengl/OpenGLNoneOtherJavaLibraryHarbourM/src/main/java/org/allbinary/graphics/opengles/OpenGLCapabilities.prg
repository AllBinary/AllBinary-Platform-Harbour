// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLCapabilities INHERIT JObject
   VAR f_CUSTOM_GL_SURFACE_VIEW INIT .F.
   VAR f_VERSION_1_0
   VAR f_VERSION_1_1
   VAR f_VERSION_2_0
   VAR f_VERSION_3_0
   VAR f_VERSION_3_1
   VAR f_VERSION_3_2
   VAR f_VERSION_HIGHER_THAN_EXISTS
   VAR f_glVersion
   VAR f_shaderVersion INIT 0
   VAR f_glInstanceVersion
   VAR f_maxTextureSize INIT 0
   METHOD initFields_OpenGLCapabilities()
   METHOD jinit_OpenGLCapabilities_0()
   METHOD isInitialized_0()
   METHOD initCapabilities_1(l_gl)
   METHOD isGlExtensionDrawTexture_0()
   METHOD getGlVersion_0()
   METHOD isVertexBufferObjectSupport_0()
   METHOD isTextureSizeValid_1(l_widthAndHeight)
ENDCLASS

CREATE CLASS OpenGLCapabilities_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLCapabilities_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLCapabilities_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLCapabilities_jstatics
    ::f_instance := OpenGLCapabilities():jinit_OpenGLCapabilities_0()
   RETURN Self

METHOD initFields_OpenGLCapabilities() CLASS OpenGLCapabilities
   OpenGLCapabilities_jcls()
    ::f_CUSTOM_GL_SURFACE_VIEW := .T.
    ::f_VERSION_1_0 := e"1.0"
    ::f_VERSION_1_1 := e"1.1"
    ::f_VERSION_2_0 := e"2.0"
    ::f_VERSION_3_0 := e"3.0"
    ::f_VERSION_3_1 := e"3.1"
    ::f_VERSION_3_2 := e"3.2"
    ::f_VERSION_HIGHER_THAN_EXISTS := e"999.999"
    ::f_glVersion := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_shaderVersion := 0
    ::f_glInstanceVersion := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_maxTextureSize := 64
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLCapabilities_jstatics
        RETURN OpenGLCapabilities_jcls():f_instance

    
METHOD jinit_OpenGLCapabilities_0() CLASS OpenGLCapabilities
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLCapabilities()
   RETURN Self

    
METHOD isInitialized_0() CLASS OpenGLCapabilities
        RETURN .T.

    
METHOD initCapabilities_1(l_gl) CLASS OpenGLCapabilities
    RETURN NIL

    
METHOD isGlExtensionDrawTexture_0() CLASS OpenGLCapabilities
        RETURN .F.

    
METHOD getGlVersion_0() CLASS OpenGLCapabilities
        RETURN Self:f_glVersion

    
METHOD isVertexBufferObjectSupport_0() CLASS OpenGLCapabilities
        RETURN .F.

    
METHOD isTextureSizeValid_1(l_widthAndHeight) CLASS OpenGLCapabilities
        RETURN .T.



