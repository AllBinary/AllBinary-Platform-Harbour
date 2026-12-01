// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLUtil INHERIT JObject
   METHOD initFields_OpenGLUtil()
   METHOD jinit_OpenGLUtil_0()
   METHOD addImage_1(l_image)
   METHOD clear_0()
   METHOD addRunnable_1(l_runnable)
ENDCLASS

CREATE CLASS OpenGLUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLUtil_jstatics
    ::f_instance := OpenGLUtil():jinit_OpenGLUtil_0()
   RETURN Self

METHOD initFields_OpenGLUtil() CLASS OpenGLUtil
   OpenGLUtil_jcls()
   RETURN Self

METHOD jinit_OpenGLUtil_0() CLASS OpenGLUtil
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLUtil_jstatics
        RETURN OpenGLUtil_jcls():f_instance

    
METHOD addImage_1(l_image) CLASS OpenGLUtil
        RETURN l_image

    
METHOD clear_0() CLASS OpenGLUtil
    RETURN NIL

    
METHOD addRunnable_1(l_runnable) CLASS OpenGLUtil
    RETURN NIL



