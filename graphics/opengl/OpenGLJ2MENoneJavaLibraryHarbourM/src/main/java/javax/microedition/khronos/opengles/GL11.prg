// Generated Code Do Not Modify
// package javax.microedition.khronos.opengles
#include "hbclass.ch"

CREATE CLASS GL11 INHERIT JObject
   METHOD jifaces()
   METHOD jinit_GL11_0()
ENDCLASS

CREATE CLASS GL11_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GL11_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GL11_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GL11_jstatics
   RETURN Self

METHOD jifaces() CLASS GL11
   RETURN " GL10 " + ::JObject:jifaces()

METHOD jinit_GL11_0() CLASS GL11
   RETURN Self



