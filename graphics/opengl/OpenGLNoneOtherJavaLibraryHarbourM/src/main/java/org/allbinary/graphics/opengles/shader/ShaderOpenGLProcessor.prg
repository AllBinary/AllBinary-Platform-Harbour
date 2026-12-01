// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS ShaderOpenGLProcessor INHERIT OpenGLProcessor
   METHOD initFields_ShaderOpenGLProcessor()
   METHOD jinit_ShaderOpenGLProcessor_0()
   METHOD process0_1(l_gl)
   METHOD process1_1(l_gl)
   METHOD process_1(l_gl)
   METHOD process2_1(l_gl)
   METHOD process3_1(l_gl)
ENDCLASS

CREATE CLASS ShaderOpenGLProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShaderOpenGLProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShaderOpenGLProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShaderOpenGLProcessor_jstatics
   RETURN Self

METHOD initFields_ShaderOpenGLProcessor() CLASS ShaderOpenGLProcessor
   ShaderOpenGLProcessor_jcls()
   RETURN Self

    
METHOD jinit_ShaderOpenGLProcessor_0() CLASS ShaderOpenGLProcessor
   ::OpenGLProcessor:jinit_OpenGLProcessor_0()
   ::initFields_ShaderOpenGLProcessor()
   RETURN Self

    
METHOD process0_1(l_gl) CLASS ShaderOpenGLProcessor
    RETURN NIL

    
METHOD process1_1(l_gl) CLASS ShaderOpenGLProcessor
    RETURN NIL

    
METHOD process_1(l_gl) CLASS ShaderOpenGLProcessor
    RETURN NIL

    
METHOD process2_1(l_gl) CLASS ShaderOpenGLProcessor
    RETURN NIL

    
METHOD process3_1(l_gl) CLASS ShaderOpenGLProcessor
    RETURN NIL



