// Generated Code Do Not Modify
// package org.platform.graphics
#include "hbclass.ch"

CREATE CLASS OpenGLImageUtil INHERIT OpenGLImageUtilBase
   METHOD initFields_OpenGLImageUtil()
   METHOD jinit_OpenGLImageUtil_0()
ENDCLASS

CREATE CLASS OpenGLImageUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLImageUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLImageUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLImageUtil_jstatics
    ::f_instance := OpenGLImageUtil():jinit_OpenGLImageUtil_0()
   RETURN Self

METHOD initFields_OpenGLImageUtil() CLASS OpenGLImageUtil
   OpenGLImageUtil_jcls()
   RETURN Self

METHOD jinit_OpenGLImageUtil_0() CLASS OpenGLImageUtil
   ::OpenGLImageUtilBase:jinit_OpenGLImageUtilBase_0()
   ::initFields_OpenGLImageUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLImageUtil_jstatics
        RETURN OpenGLImageUtil_jcls():f_instance



