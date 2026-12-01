// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLProcessor INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   METHOD initFields_OpenGLProcessor()
   METHOD jinit_OpenGLProcessor_0()
   METHOD process_1(l_gl)
ENDCLASS

CREATE CLASS OpenGLProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLProcessor_jstatics
   RETURN Self

METHOD initFields_OpenGLProcessor() CLASS OpenGLProcessor
   OpenGLProcessor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jinit_OpenGLProcessor_0() CLASS OpenGLProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLProcessor()
   RETURN Self

    
METHOD process_1(l_gl) CLASS OpenGLProcessor
    RETURN NIL



