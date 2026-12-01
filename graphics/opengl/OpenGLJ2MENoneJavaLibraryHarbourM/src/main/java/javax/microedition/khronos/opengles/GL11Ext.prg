// Generated Code Do Not Modify
// package javax.microedition.khronos.opengles
#include "hbclass.ch"

CREATE CLASS GL11Ext INHERIT JObject
   METHOD jifaces()
   METHOD jinit_GL11Ext_0()
ENDCLASS

CREATE CLASS GL11Ext_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GL11Ext_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GL11Ext_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GL11Ext_jstatics
   RETURN Self

METHOD jifaces() CLASS GL11Ext
   RETURN " GL " + ::JObject:jifaces()

METHOD jinit_GL11Ext_0() CLASS GL11Ext
   RETURN Self



