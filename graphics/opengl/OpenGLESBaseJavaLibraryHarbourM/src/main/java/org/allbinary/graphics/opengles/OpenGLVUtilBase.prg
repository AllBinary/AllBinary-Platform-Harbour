// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLVUtilBase INHERIT JObject
   METHOD initFields_OpenGLVUtilBase()
   METHOD jinit_OpenGLVUtilBase_0()
   METHOD glTexEnvix_4(l_gl, l_target, l_pname, l_param)
   METHOD glTexParameterix_4(l_gl, l_target, l_pname, l_param)
   METHOD glGenerateMipmap_4(l_gl, l_textureId, l_target, l_generateMipMap)
ENDCLASS

CREATE CLASS OpenGLVUtilBase_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLVUtilBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLVUtilBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLVUtilBase_jstatics
   RETURN Self

METHOD initFields_OpenGLVUtilBase() CLASS OpenGLVUtilBase
   OpenGLVUtilBase_jcls()
   RETURN Self

METHOD jinit_OpenGLVUtilBase_0() CLASS OpenGLVUtilBase
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLVUtilBase()
   RETURN Self

    
METHOD glTexEnvix_4(l_gl, l_target, l_pname, l_param) CLASS OpenGLVUtilBase
    RETURN NIL

    
METHOD glTexParameterix_4(l_gl, l_target, l_pname, l_param) CLASS OpenGLVUtilBase
    RETURN NIL

    
METHOD glGenerateMipmap_4(l_gl, l_textureId, l_target, l_generateMipMap) CLASS OpenGLVUtilBase
    RETURN NIL



