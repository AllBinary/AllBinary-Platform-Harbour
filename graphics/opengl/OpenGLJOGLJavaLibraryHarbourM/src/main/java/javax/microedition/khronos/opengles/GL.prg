// Generated Code Do Not Modify
// package javax.microedition.khronos.opengles
#include "hbclass.ch"

CREATE CLASS GL INHERIT JObject
   METHOD jinit_GL_0()
ENDCLASS

CREATE CLASS GL_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GL_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GL_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GL_jstatics
   RETURN Self

METHOD jinit_GL_0() CLASS GL
   RETURN Self



