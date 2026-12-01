// Generated Code Do Not Modify
// package org.allbinary.midlet
#include "hbclass.ch"

CREATE CLASS MidletIcon INHERIT JObject
   METHOD initFields_MidletIcon()
   METHOD jinit_MidletIcon_0()
ENDCLASS

CREATE CLASS MidletIcon_jstatics
   VAR f_RESOURCE INIT e"icon"
   METHOD jclinit()
ENDCLASS

FUNCTION MidletIcon_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MidletIcon_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MidletIcon_jstatics
   RETURN Self

METHOD initFields_MidletIcon() CLASS MidletIcon
   MidletIcon_jcls()
   RETURN Self

METHOD jinit_MidletIcon_0() CLASS MidletIcon
   ::JObject:jinit_JObject_0()
   ::initFields_MidletIcon()
   RETURN Self



