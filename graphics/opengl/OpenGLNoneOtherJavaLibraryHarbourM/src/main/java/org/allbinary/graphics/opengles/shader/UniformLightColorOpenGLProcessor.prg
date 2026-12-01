// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS UniformLightColorOpenGLProcessor INHERIT OpenGLObject3dProcessor
   MESSAGE initFields_UniformLightColorOpenGLProcessor METHOD jm1()
   MESSAGE jinit_UniformLightColorOpenGLProcessor_2 METHOD jm2(l_shaderComposite, l_handleIndex)
   METHOD process_2(l_gl, l_unused)
ENDCLASS

CREATE CLASS UniformLightColorOpenGLProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UniformLightColorOpenGLProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UniformLightColorOpenGLProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UniformLightColorOpenGLProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS UniformLightColorOpenGLProcessor
   UniformLightColorOpenGLProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_shaderComposite, l_handleIndex) CLASS UniformLightColorOpenGLProcessor
   ::OpenGLObject3dProcessor:jinit_OpenGLObject3dProcessor_0()
   ::initFields_UniformLightColorOpenGLProcessor()
   RETURN Self

    
METHOD process_2(l_gl, l_unused) CLASS UniformLightColorOpenGLProcessor
    RETURN NIL



