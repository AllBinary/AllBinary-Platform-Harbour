// Generated Code Do Not Modify
// package javax.microedition.khronos.egl
#include "hbclass.ch"

CREATE CLASS EGLConfig INHERIT JObject
   METHOD initFields_EGLConfig()
   METHOD jinit_EGLConfig_0()
ENDCLASS

CREATE CLASS EGLConfig_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EGLConfig_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EGLConfig_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EGLConfig_jstatics
   RETURN Self

METHOD initFields_EGLConfig() CLASS EGLConfig
   EGLConfig_jcls()
   RETURN Self

    
METHOD jinit_EGLConfig_0() CLASS EGLConfig
   ::JObject:jinit_JObject_0()
   ::initFields_EGLConfig()
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



