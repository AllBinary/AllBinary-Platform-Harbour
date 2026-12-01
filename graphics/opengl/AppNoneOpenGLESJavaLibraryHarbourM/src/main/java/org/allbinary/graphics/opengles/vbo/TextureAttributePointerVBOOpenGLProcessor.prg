// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.vbo
#include "hbclass.ch"

CREATE CLASS TextureAttributePointerVBOOpenGLProcessor INHERIT ObjectThreedOpenGLProcessor
   MESSAGE initFields_TextureAttributePoint_b798263dab METHOD jm1()
   MESSAGE jinit_TextureAttributePointerVBO_5a30698a43 METHOD jm2()
   METHOD process_2(l_gl, l_anyType)
ENDCLASS

CREATE CLASS TextureAttributePointerVBOOpenGLProcessor_jstatics
   VAR f_instance
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION TextureAttributePointerVBOOpenGLProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TextureAttributePointerVBOOpenGLProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TextureAttributePointerVBOOpenGLProcessor_jstatics
    ::f_instance := TextureAttributePointerVBOOpenGLProcessor():jinit_TextureAttributePointerVBO_5a30698a43()
   RETURN Self

METHOD jm1() CLASS TextureAttributePointerVBOOpenGLProcessor
   TextureAttributePointerVBOOpenGLProcessor_jcls()
   RETURN Self

    
METHOD jm1() CLASS TextureAttributePointerVBOOpenGLProcessor_jstatics
        RETURN TextureAttributePointerVBOOpenGLProcessor_jcls():f_instance

    
METHOD jm2() CLASS TextureAttributePointerVBOOpenGLProcessor
   ::ObjectThreedOpenGLProcessor:jinit_ObjectThreedOpenGLProcessor_0()
   ::initFields_TextureAttributePoint_b798263dab()
   RETURN Self

    
METHOD process_2(l_gl, l_anyType) CLASS TextureAttributePointerVBOOpenGLProcessor
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



