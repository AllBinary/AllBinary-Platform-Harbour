// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS UniformLightPositionOpenGLProcessor INHERIT OpenGLObject3dProcessor
   MESSAGE initFields_UniformLightPositionO_7b90ee13c7 METHOD jm1()
   MESSAGE jinit_UniformLightPositionOpenGLProcessor_2 METHOD jm2(l_shaderComposite, l_handleIndex)
   METHOD process_2(l_gl, l_unused)
ENDCLASS

CREATE CLASS UniformLightPositionOpenGLProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UniformLightPositionOpenGLProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UniformLightPositionOpenGLProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UniformLightPositionOpenGLProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS UniformLightPositionOpenGLProcessor
   UniformLightPositionOpenGLProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_shaderComposite, l_handleIndex) CLASS UniformLightPositionOpenGLProcessor
   ::OpenGLObject3dProcessor:jinit_OpenGLObject3dProcessor_0()
   ::initFields_UniformLightPositionO_7b90ee13c7()
   RETURN Self

    
METHOD process_2(l_gl, l_unused) CLASS UniformLightPositionOpenGLProcessor
    RETURN NIL



