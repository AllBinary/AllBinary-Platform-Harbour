// Generated Code Do Not Modify
// package javax.microedition.khronos.opengles
#include "hbclass.ch"

CREATE CLASS GL10 INHERIT JObject
   METHOD jifaces()
   METHOD jinit_GL10_0()
ENDCLASS

CREATE CLASS GL10_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GL10_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GL10_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GL10_jstatics
   RETURN Self

METHOD jifaces() CLASS GL10
   RETURN " GL " + ::JObject:jifaces()

METHOD jinit_GL10_0() CLASS GL10
   RETURN Self



