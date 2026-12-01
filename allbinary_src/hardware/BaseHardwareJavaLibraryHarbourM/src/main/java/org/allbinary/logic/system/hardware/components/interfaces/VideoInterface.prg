// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.interfaces
#include "hbclass.ch"

CREATE CLASS VideoInterface INHERIT JObject
   METHOD jinit_VideoInterface_0()
ENDCLASS

CREATE CLASS VideoInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VideoInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VideoInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VideoInterface_jstatics
   RETURN Self

METHOD jinit_VideoInterface_0() CLASS VideoInterface
   RETURN Self



