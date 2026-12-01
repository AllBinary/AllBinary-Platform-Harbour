// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.vbo
#include "hbclass.ch"

CREATE CLASS VertexAttributePointerVBOOpenGLProcessor INHERIT ObjectThreedOpenGLProcessor
   MESSAGE initFields_VertexAttributePointe_4d699cd136 METHOD jm1()
   MESSAGE jinit_VertexAttributePointerVBOO_fdd90f56e0 METHOD jm2()
   METHOD process_2(l_gl, l_anyType)
ENDCLASS

CREATE CLASS VertexAttributePointerVBOOpenGLProcessor_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION VertexAttributePointerVBOOpenGLProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VertexAttributePointerVBOOpenGLProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VertexAttributePointerVBOOpenGLProcessor_jstatics
    ::f_instance := VertexAttributePointerVBOOpenGLProcessor():jinit_VertexAttributePointerVBOO_fdd90f56e0()
   RETURN Self

METHOD jm1() CLASS VertexAttributePointerVBOOpenGLProcessor
   VertexAttributePointerVBOOpenGLProcessor_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS VertexAttributePointerVBOOpenGLProcessor_jstatics
        RETURN VertexAttributePointerVBOOpenGLProcessor_jcls():f_instance

    
METHOD jm2() CLASS VertexAttributePointerVBOOpenGLProcessor
   ::ObjectThreedOpenGLProcessor:jinit_ObjectThreedOpenGLProcessor_0()
   ::initFields_VertexAttributePointe_4d699cd136()
   RETURN Self

    
METHOD process_2(l_gl, l_anyType) CLASS VertexAttributePointerVBOOpenGLProcessor
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



