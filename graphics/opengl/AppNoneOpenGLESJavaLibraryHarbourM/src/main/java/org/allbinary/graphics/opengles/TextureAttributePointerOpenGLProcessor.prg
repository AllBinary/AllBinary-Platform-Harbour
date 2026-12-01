// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS TextureAttributePointerOpenGLProcessor INHERIT ObjectThreedOpenGLProcessor
   MESSAGE initFields_TextureAttributePoint_6230e24db8 METHOD jm1()
   MESSAGE jinit_TextureAttributePointerOpe_ab755f4522 METHOD jm2()
   METHOD process_2(l_gl, l_anyType)
ENDCLASS

CREATE CLASS TextureAttributePointerOpenGLProcessor_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TextureAttributePointerOpenGLProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TextureAttributePointerOpenGLProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TextureAttributePointerOpenGLProcessor_jstatics
    ::f_instance := TextureAttributePointerOpenGLProcessor():jinit_TextureAttributePointerOpe_ab755f4522()
   RETURN Self

METHOD jm1() CLASS TextureAttributePointerOpenGLProcessor
   TextureAttributePointerOpenGLProcessor_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS TextureAttributePointerOpenGLProcessor_jstatics
        RETURN TextureAttributePointerOpenGLProcessor_jcls():f_instance

    
METHOD jm2() CLASS TextureAttributePointerOpenGLProcessor
   ::ObjectThreedOpenGLProcessor:jinit_ObjectThreedOpenGLProcessor_0()
   ::initFields_TextureAttributePoint_6230e24db8()
   RETURN Self

    
METHOD process_2(l_gl, l_anyType) CLASS TextureAttributePointerOpenGLProcessor
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



