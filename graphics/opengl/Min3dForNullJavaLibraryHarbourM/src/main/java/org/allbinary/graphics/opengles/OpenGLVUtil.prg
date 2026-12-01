// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLVUtil INHERIT OpenGLVUtilBase
   METHOD initFields_OpenGLVUtil()
   METHOD jinit_OpenGLVUtil_0()
ENDCLASS

CREATE CLASS OpenGLVUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLVUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLVUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLVUtil_jstatics
    ::f_instance := OpenGLVUtil():jinit_OpenGLVUtil_0()
   RETURN Self

METHOD initFields_OpenGLVUtil() CLASS OpenGLVUtil
   OpenGLVUtil_jcls()
   RETURN Self

METHOD jinit_OpenGLVUtil_0() CLASS OpenGLVUtil
   ::OpenGLVUtilBase:jinit_OpenGLVUtilBase_0()
   ::initFields_OpenGLVUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLVUtil_jstatics
        RETURN OpenGLVUtil_jcls():f_instance



