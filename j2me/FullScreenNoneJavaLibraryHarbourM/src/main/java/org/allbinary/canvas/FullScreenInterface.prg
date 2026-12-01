// Generated Code Do Not Modify
// package org.allbinary.canvas
#include "hbclass.ch"

CREATE CLASS FullScreenInterface INHERIT JObject
   METHOD jinit_FullScreenInterface_0()
ENDCLASS

CREATE CLASS FullScreenInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FullScreenInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FullScreenInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FullScreenInterface_jstatics
   RETURN Self

METHOD jinit_FullScreenInterface_0() CLASS FullScreenInterface
   RETURN Self



