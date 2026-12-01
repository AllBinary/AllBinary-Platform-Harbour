// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLStrings INHERIT JObject
   VAR f_GL_ERROR_LABEL
   VAR f_SET
   METHOD initFields_OpenGLStrings()
   METHOD jinit_OpenGLStrings_0()
ENDCLASS

CREATE CLASS OpenGLStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLStrings_jstatics
    ::f_instance := OpenGLStrings():jinit_OpenGLStrings_0()
   RETURN Self

METHOD initFields_OpenGLStrings() CLASS OpenGLStrings
   OpenGLStrings_jcls()
    ::f_GL_ERROR_LABEL := e"GLError: "
    ::f_SET := e"set(GL10)"
   RETURN Self

METHOD jinit_OpenGLStrings_0() CLASS OpenGLStrings
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLStrings_jstatics
        RETURN OpenGLStrings_jcls():f_instance



