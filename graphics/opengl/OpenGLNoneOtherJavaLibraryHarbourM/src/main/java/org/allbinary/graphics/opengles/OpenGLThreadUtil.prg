// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLThreadUtil INHERIT JObject
   METHOD initFields_OpenGLThreadUtil()
   METHOD jinit_OpenGLThreadUtil_0()
   METHOD set_1(l_glSurfaceView)
   METHOD onPause_0()
   METHOD onResume_0()
ENDCLASS

CREATE CLASS OpenGLThreadUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLThreadUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLThreadUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLThreadUtil_jstatics
    ::f_instance := OpenGLThreadUtil():jinit_OpenGLThreadUtil_0()
   RETURN Self

METHOD initFields_OpenGLThreadUtil() CLASS OpenGLThreadUtil
   OpenGLThreadUtil_jcls()
   RETURN Self

METHOD jinit_OpenGLThreadUtil_0() CLASS OpenGLThreadUtil
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLThreadUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLThreadUtil_jstatics
        RETURN OpenGLThreadUtil_jcls():f_instance

    
METHOD set_1(l_glSurfaceView) CLASS OpenGLThreadUtil
    RETURN NIL

    
METHOD onPause_0() CLASS OpenGLThreadUtil
    RETURN NIL

    
METHOD onResume_0() CLASS OpenGLThreadUtil
    RETURN NIL



