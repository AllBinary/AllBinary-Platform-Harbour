// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS EnableFacesShaderOpenGLProcessor INHERIT ObjectThreedOpenGLProcessor
   MESSAGE initFields_EnableFacesShaderOpenGLProcessor METHOD jm1()
   MESSAGE jinit_EnableFacesShaderOpenGLProcessor_0 METHOD jm2()
   METHOD process_2(l_gl, l_anyType)
ENDCLASS

CREATE CLASS EnableFacesShaderOpenGLProcessor_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION EnableFacesShaderOpenGLProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EnableFacesShaderOpenGLProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EnableFacesShaderOpenGLProcessor_jstatics
    ::f_instance := EnableFacesShaderOpenGLProcessor():jinit_EnableFacesShaderOpenGLProcessor_0()
   RETURN Self

METHOD jm1() CLASS EnableFacesShaderOpenGLProcessor
   EnableFacesShaderOpenGLProcessor_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS EnableFacesShaderOpenGLProcessor_jstatics
        RETURN EnableFacesShaderOpenGLProcessor_jcls():f_instance

    
METHOD jm2() CLASS EnableFacesShaderOpenGLProcessor
   ::ObjectThreedOpenGLProcessor:jinit_ObjectThreedOpenGLProcessor_0()
   ::initFields_EnableFacesShaderOpenGLProcessor()
   RETURN Self

    
METHOD process_2(l_gl, l_anyType) CLASS EnableFacesShaderOpenGLProcessor
    RETURN NIL



