// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS UniformTextureOpenGLProcessor INHERIT OpenGLObject3dProcessor
   MESSAGE initFields_UniformTextureOpenGLProcessor METHOD jm1()
   MESSAGE jinit_UniformTextureOpenGLProcessor_2 METHOD jm2(l_shaderComposite, l_handleIndex)
   METHOD process_3(l_gl, l_unused, l_index)
ENDCLASS

CREATE CLASS UniformTextureOpenGLProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UniformTextureOpenGLProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UniformTextureOpenGLProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UniformTextureOpenGLProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS UniformTextureOpenGLProcessor
   UniformTextureOpenGLProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_shaderComposite, l_handleIndex) CLASS UniformTextureOpenGLProcessor
   ::OpenGLObject3dProcessor:jinit_OpenGLObject3dProcessor_0()
   ::initFields_UniformTextureOpenGLProcessor()
   RETURN Self

    
METHOD process_3(l_gl, l_unused, l_index) CLASS UniformTextureOpenGLProcessor
    RETURN NIL



