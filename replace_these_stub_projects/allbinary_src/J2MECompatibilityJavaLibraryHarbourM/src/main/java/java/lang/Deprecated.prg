// Generated Code Do Not Modify
// package java.lang
#include "hbclass.ch"

CREATE CLASS Deprecated INHERIT JObject
   METHOD initFields_Deprecated()
   METHOD jinit_Deprecated_0()
ENDCLASS

CREATE CLASS Deprecated_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Deprecated_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Deprecated_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Deprecated_jstatics
   RETURN Self

METHOD initFields_Deprecated() CLASS Deprecated
   Deprecated_jcls()
   RETURN Self

METHOD jinit_Deprecated_0() CLASS Deprecated
   ::JObject:jinit_JObject_0()
   ::initFields_Deprecated()
   RETURN Self



