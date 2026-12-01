// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS SWTUtil INHERIT JObject
   METHOD initFields_SWTUtil()
   METHOD jinit_SWTUtil_0()
ENDCLASS

CREATE CLASS SWTUtil_jstatics
   VAR f_isSWT INIT .F.
   VAR f_SWT INIT e"SWT"
   METHOD jclinit()
ENDCLASS

FUNCTION SWTUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SWTUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SWTUtil_jstatics
   RETURN Self

METHOD initFields_SWTUtil() CLASS SWTUtil
   SWTUtil_jcls()
   RETURN Self

METHOD jinit_SWTUtil_0() CLASS SWTUtil
   ::JObject:jinit_JObject_0()
   ::initFields_SWTUtil()
   RETURN Self



