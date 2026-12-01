// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS SynchObject INHERIT JObject
   METHOD initFields_SynchObject()
   METHOD jinit_SynchObject_0()
ENDCLASS

CREATE CLASS SynchObject_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SynchObject_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SynchObject_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SynchObject_jstatics
   RETURN Self

METHOD initFields_SynchObject() CLASS SynchObject
   SynchObject_jcls()
   RETURN Self

METHOD jinit_SynchObject_0() CLASS SynchObject
   ::JObject:jinit_JObject_0()
   ::initFields_SynchObject()
   RETURN Self



