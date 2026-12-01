// Generated Code Do Not Modify
// package org.allbinary.logic.java
#include "hbclass.ch"

CREATE CLASS JNDIUtil INHERIT JObject
   METHOD initFields_JNDIUtil()
   METHOD jinit_JNDIUtil_0()
ENDCLASS

CREATE CLASS JNDIUtil_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION JNDIUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := JNDIUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS JNDIUtil_jstatics
   RETURN Self

METHOD initFields_JNDIUtil() CLASS JNDIUtil
   JNDIUtil_jcls()
   RETURN Self

METHOD jinit_JNDIUtil_0() CLASS JNDIUtil
   ::JObject:jinit_JObject_0()
   ::initFields_JNDIUtil()
   RETURN Self



