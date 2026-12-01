// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS NullControl INHERIT JObject
   METHOD initFields_NullControl()
   METHOD jifaces()
   METHOD jinit_NullControl_0()
ENDCLASS

CREATE CLASS NullControl_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NullControl_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullControl_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullControl_jstatics
   RETURN Self

METHOD initFields_NullControl() CLASS NullControl
   NullControl_jcls()
   RETURN Self

METHOD jifaces() CLASS NullControl
   RETURN " Control " + ::JObject:jifaces()

METHOD jinit_NullControl_0() CLASS NullControl
   ::JObject:jinit_JObject_0()
   ::initFields_NullControl()
   RETURN Self



