// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.vbo
#include "hbclass.ch"

CREATE CLASS ColorAttributePointerVBOOpenGLProcessor INHERIT ObjectThreedOpenGLProcessor
   MESSAGE initFields_ColorAttributePointer_aa81c5d5b3 METHOD jm1()
   MESSAGE jinit_ColorAttributePointerVBOOp_3daefcfe0b METHOD jm2()
   METHOD process_2(l_gl, l_anyType)
ENDCLASS

CREATE CLASS ColorAttributePointerVBOOpenGLProcessor_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ColorAttributePointerVBOOpenGLProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorAttributePointerVBOOpenGLProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorAttributePointerVBOOpenGLProcessor_jstatics
    ::f_instance := ColorAttributePointerVBOOpenGLProcessor():jinit_ColorAttributePointerVBOOp_3daefcfe0b()
   RETURN Self

METHOD jm1() CLASS ColorAttributePointerVBOOpenGLProcessor
   ColorAttributePointerVBOOpenGLProcessor_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS ColorAttributePointerVBOOpenGLProcessor_jstatics
        RETURN ColorAttributePointerVBOOpenGLProcessor_jcls():f_instance

    
METHOD jm2() CLASS ColorAttributePointerVBOOpenGLProcessor
   ::ObjectThreedOpenGLProcessor:jinit_ObjectThreedOpenGLProcessor_0()
   ::initFields_ColorAttributePointer_aa81c5d5b3()
   RETURN Self

    
METHOD process_2(l_gl, l_anyType) CLASS ColorAttributePointerVBOOpenGLProcessor
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



