// Generated Code Do Not Modify
// package org.allbinary.device
#include "hbclass.ch"

CREATE CLASS NullGL10 INHERIT JObject
   METHOD initFields_NullGL10()
   METHOD jifaces()
   METHOD jinit_NullGL10_0()
ENDCLASS

CREATE CLASS NullGL10_jstatics
   VAR f_NULL_GL10
   METHOD jclinit()
ENDCLASS

FUNCTION NullGL10_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullGL10_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullGL10_jstatics
    ::f_NULL_GL10 := NullGL10():jinit_NullGL10_0()
   RETURN Self

METHOD initFields_NullGL10() CLASS NullGL10
   NullGL10_jcls()
   RETURN Self

METHOD jifaces() CLASS NullGL10
   RETURN " GL10 " + ::JObject:jifaces()

METHOD jinit_NullGL10_0() CLASS NullGL10
   ::JObject:jinit_JObject_0()
   ::initFields_NullGL10()
   RETURN Self



