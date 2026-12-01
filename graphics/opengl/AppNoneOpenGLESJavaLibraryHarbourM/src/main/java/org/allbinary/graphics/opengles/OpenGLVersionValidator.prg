// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLVersionValidator INHERIT JObject
   VAR f_EGL_CONTEXT_CLIENT_VERSION_VALUE INIT 0
   METHOD initFields_OpenGLVersionValidator()
   METHOD jinit_OpenGLVersionValidator_0()
   METHOD isGL31OrHigher_0()
   METHOD isAvailable_1(l_glVersionRequired)
   METHOD setShaderComposite_2(l_shaderComposite, l_anyType)
ENDCLASS

CREATE CLASS OpenGLVersionValidator_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLVersionValidator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLVersionValidator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLVersionValidator_jstatics
    ::f_instance := OpenGLVersionValidator():jinit_OpenGLVersionValidator_0()
   RETURN Self

METHOD initFields_OpenGLVersionValidator() CLASS OpenGLVersionValidator
   OpenGLVersionValidator_jcls()
    ::f_EGL_CONTEXT_CLIENT_VERSION_VALUE := JR_I32( - ( 1 ) )
   RETURN Self

METHOD jinit_OpenGLVersionValidator_0() CLASS OpenGLVersionValidator
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLVersionValidator()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLVersionValidator_jstatics
        RETURN OpenGLVersionValidator_jcls():f_instance

    
METHOD isGL31OrHigher_0() CLASS OpenGLVersionValidator
        RETURN .F.

    
METHOD isAvailable_1(l_glVersionRequired) CLASS OpenGLVersionValidator
        RETURN .F.

    
METHOD setShaderComposite_2(l_shaderComposite, l_anyType) CLASS OpenGLVersionValidator
    RETURN NIL



