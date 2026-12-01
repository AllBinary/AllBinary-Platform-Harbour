// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS WithNormalAttributePointerOpenGLProcessor INHERIT ObjectThreedOpenGLProcessor
   MESSAGE initFields_WithNormalAttributePo_c277f41dc4 METHOD jm1()
   MESSAGE jinit_WithNormalAttributePointer_2c543fc81c METHOD jm2()
   METHOD process_2(l_gl, l_aObject3d)
ENDCLASS

CREATE CLASS WithNormalAttributePointerOpenGLProcessor_jstatics
   VAR f_instance
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION WithNormalAttributePointerOpenGLProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WithNormalAttributePointerOpenGLProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WithNormalAttributePointerOpenGLProcessor_jstatics
    ::f_instance := WithNormalAttributePointerOpenGLProcessor():jinit_WithNormalAttributePointer_2c543fc81c()
   RETURN Self

METHOD jm1() CLASS WithNormalAttributePointerOpenGLProcessor
   WithNormalAttributePointerOpenGLProcessor_jcls()
   RETURN Self

    
METHOD jm1() CLASS WithNormalAttributePointerOpenGLProcessor_jstatics
        RETURN WithNormalAttributePointerOpenGLProcessor_jcls():f_instance

    
METHOD jm2() CLASS WithNormalAttributePointerOpenGLProcessor
   ::ObjectThreedOpenGLProcessor:jinit_ObjectThreedOpenGLProcessor_0()
   ::initFields_WithNormalAttributePo_c277f41dc4()
   RETURN Self

    
METHOD process_2(l_gl, l_aObject3d) CLASS WithNormalAttributePointerOpenGLProcessor
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



