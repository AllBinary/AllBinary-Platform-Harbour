// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS VertexAttributePointerOpenGLProcessor INHERIT ObjectThreedOpenGLProcessor
   MESSAGE initFields_VertexAttributePointe_1db3185e0d METHOD jm1()
   MESSAGE jinit_VertexAttributePointerOpen_af6f1d05a5 METHOD jm2()
   METHOD process_2(l_gl, l_anyType)
ENDCLASS

CREATE CLASS VertexAttributePointerOpenGLProcessor_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION VertexAttributePointerOpenGLProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VertexAttributePointerOpenGLProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VertexAttributePointerOpenGLProcessor_jstatics
    ::f_instance := VertexAttributePointerOpenGLProcessor():jinit_VertexAttributePointerOpen_af6f1d05a5()
   RETURN Self

METHOD jm1() CLASS VertexAttributePointerOpenGLProcessor
   VertexAttributePointerOpenGLProcessor_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS VertexAttributePointerOpenGLProcessor_jstatics
        RETURN VertexAttributePointerOpenGLProcessor_jcls():f_instance

    
METHOD jm2() CLASS VertexAttributePointerOpenGLProcessor
   ::ObjectThreedOpenGLProcessor:jinit_ObjectThreedOpenGLProcessor_0()
   ::initFields_VertexAttributePointe_1db3185e0d()
   RETURN Self

    
METHOD process_2(l_gl, l_anyType) CLASS VertexAttributePointerOpenGLProcessor
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



