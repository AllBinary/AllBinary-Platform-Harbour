// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS UniformCameraPositionOpenGLProcessor INHERIT OpenGLObject3dProcessor
   MESSAGE initFields_UniformCameraPosition_f514f84a32 METHOD jm1()
   MESSAGE jinit_UniformCameraPositionOpenGLProcessor_2 METHOD jm2(l_shaderComposite, l_handleIndex)
   METHOD process_2(l_gl, l_anyType)
ENDCLASS

CREATE CLASS UniformCameraPositionOpenGLProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UniformCameraPositionOpenGLProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UniformCameraPositionOpenGLProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UniformCameraPositionOpenGLProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS UniformCameraPositionOpenGLProcessor
   UniformCameraPositionOpenGLProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_shaderComposite, l_handleIndex) CLASS UniformCameraPositionOpenGLProcessor
   ::OpenGLObject3dProcessor:jinit_OpenGLObject3dProcessor_0()
   ::initFields_UniformCameraPosition_f514f84a32()
   RETURN Self

    
METHOD process_2(l_gl, l_anyType) CLASS UniformCameraPositionOpenGLProcessor
    RETURN NIL



