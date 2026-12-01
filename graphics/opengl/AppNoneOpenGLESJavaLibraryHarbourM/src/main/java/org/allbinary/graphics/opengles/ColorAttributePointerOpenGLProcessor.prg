// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS ColorAttributePointerOpenGLProcessor INHERIT ObjectThreedOpenGLProcessor
   MESSAGE initFields_ColorAttributePointer_8ae580f2b0 METHOD jm1()
   MESSAGE jinit_ColorAttributePointerOpenGLProcessor_0 METHOD jm2()
   METHOD process_2(l_gl, l_anyType)
ENDCLASS

CREATE CLASS ColorAttributePointerOpenGLProcessor_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ColorAttributePointerOpenGLProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorAttributePointerOpenGLProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorAttributePointerOpenGLProcessor_jstatics
    ::f_instance := ColorAttributePointerOpenGLProcessor():jinit_ColorAttributePointerOpenGLProcessor_0()
   RETURN Self

METHOD jm1() CLASS ColorAttributePointerOpenGLProcessor
   ColorAttributePointerOpenGLProcessor_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS ColorAttributePointerOpenGLProcessor_jstatics
        RETURN ColorAttributePointerOpenGLProcessor_jcls():f_instance

    
METHOD jm2() CLASS ColorAttributePointerOpenGLProcessor
   ::ObjectThreedOpenGLProcessor:jinit_ObjectThreedOpenGLProcessor_0()
   ::initFields_ColorAttributePointer_8ae580f2b0()
   RETURN Self

    
METHOD process_2(l_gl, l_anyType) CLASS ColorAttributePointerOpenGLProcessor
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



