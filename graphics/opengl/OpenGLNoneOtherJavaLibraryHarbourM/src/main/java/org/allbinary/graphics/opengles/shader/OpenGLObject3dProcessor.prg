// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS OpenGLObject3dProcessor INHERIT JObject
   VAR f_commonStrings
   METHOD initFields_OpenGLObject3dProcessor()
   METHOD jinit_OpenGLObject3dProcessor_0()
   METHOD process_2(l_gl, l_object3d)
   METHOD process_3(l_gl, l_object3d, l_index)
ENDCLASS

CREATE CLASS OpenGLObject3dProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLObject3dProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLObject3dProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLObject3dProcessor_jstatics
   RETURN Self

METHOD initFields_OpenGLObject3dProcessor() CLASS OpenGLObject3dProcessor
   OpenGLObject3dProcessor_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jinit_OpenGLObject3dProcessor_0() CLASS OpenGLObject3dProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLObject3dProcessor()
   RETURN Self

    
METHOD process_2(l_gl, l_object3d) CLASS OpenGLObject3dProcessor
    RETURN NIL

    
METHOD process_3(l_gl, l_object3d, l_index) CLASS OpenGLObject3dProcessor
    RETURN NIL



