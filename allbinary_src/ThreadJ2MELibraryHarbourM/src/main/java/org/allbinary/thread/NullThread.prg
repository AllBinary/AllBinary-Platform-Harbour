// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS NullThread INHERIT JObject
   METHOD initFields_NullThread()
   METHOD jinit_NullThread_0()
ENDCLASS

CREATE CLASS NullThread_jstatics
   VAR f_NULL_THREAD
   METHOD jclinit()
ENDCLASS

FUNCTION NullThread_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullThread_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullThread_jstatics
    ::f_NULL_THREAD := JThread():jinit_JThread_0()
   RETURN Self

METHOD initFields_NullThread() CLASS NullThread
   NullThread_jcls()
   RETURN Self

METHOD jinit_NullThread_0() CLASS NullThread
   ::JObject:jinit_JObject_0()
   ::initFields_NullThread()
   RETURN Self



